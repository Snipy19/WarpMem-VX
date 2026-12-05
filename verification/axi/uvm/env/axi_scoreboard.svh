
`ifndef AXI_SCOREBOARD_SVH
`define AXI_SCOREBOARD_SVH

class axi_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(axi_scoreboard)

    uvm_analysis_imp #(
        axi_transaction,
        axi_scoreboard
    ) analysis_export;

    // Independent byte-addressable reference model

    logic [7:0] reference_mem[int unsigned];

    // Verification statistics

    longint unsigned total_transactions = 0;
    longint unsigned write_transactions = 0;
    longint unsigned read_transactions = 0;

    longint unsigned write_beats = 0;
    longint unsigned read_beats = 0;

    longint unsigned checked_bytes = 0;
    longint unsigned updated_bytes = 0;

    longint unsigned data_mismatches = 0;
    longint unsigned response_mismatches = 0;
    longint unsigned id_mismatches = 0;

    longint unsigned uninitialized_bytes = 0;
    longint unsigned error_transactions = 0;

    longint unsigned zero_strobe_beats = 0;
    longint unsigned partial_strobe_beats = 0;
    longint unsigned full_strobe_beats = 0;

    longint unsigned port_transactions[4];

    function new(
        string name,
        uvm_component parent
    );

        super.new(name,parent);

        analysis_export =
            new("analysis_export",this);

    endfunction

    // Independent specification-based
    // response prediction

    function bit [1:0] predict_response(
        axi_transaction tr
    );

        longint unsigned first_byte;
        longint unsigned last_byte;
        int unsigned bytes_per_burst;

        first_byte = tr.addr;

        bytes_per_burst =
            (int'(tr.len)+1)*4;

        last_byte =
            first_byte + bytes_per_burst - 1;

        // Unsupported transfer configuration

        if (tr.size != 3'd2 ||
            tr.burst != 2'b01 ||
            tr.len > 15 ||
            (first_byte % 4) != 0)

            return 2'b10;

        // 4 KB boundary violation

        if ((first_byte / 4096) !=
            (last_byte / 4096))

            return 2'b10;

        // Address decode error

        if (first_byte >= 32768 ||
            last_byte >= 32768)

            return 2'b11;

        return 2'b00;

    endfunction

    // Apply successful writes to reference model

    function void process_write(
        axi_transaction tr
    );

        int unsigned byte_addr;

        write_transactions++;

        if (tr.data.size() != tr.num_beats() ||
            tr.strb.size() != tr.num_beats()) begin

            `uvm_error(
                "SCB_WRITE_SIZE",
                "Incorrect write array size"
            )

            return;

        end

        for (int i=0;i<tr.num_beats();i++) begin

            write_beats++;

            case (tr.strb[i])

                4'h0: zero_strobe_beats++;

                4'hF: full_strobe_beats++;

                default: partial_strobe_beats++;

            endcase

            for (int b=0;b<4;b++) begin

                byte_addr =
                    tr.addr + i*4 + b;

                if (tr.strb[i][b]) begin

                    reference_mem[byte_addr] =
                        tr.data[i][8*b+:8];

                    updated_bytes++;

                end

            end

        end

    endfunction

    // Compare observed reads against reference model

    function void process_read(
        axi_transaction tr
    );

        int unsigned byte_addr;

        logic [7:0] expected_byte;
        logic [7:0] actual_byte;

        read_transactions++;

        if (tr.read_data.size() !=
            tr.num_beats()) begin

            `uvm_error(
                "SCB_READ_SIZE",
                "Incorrect read array size"
            )

            return;

        end

        for (int i=0;i<tr.num_beats();i++) begin

            read_beats++;

            for (int b=0;b<4;b++) begin

                byte_addr =
                    tr.addr + i*4 + b;

                actual_byte =
                    tr.read_data[i][8*b+:8];

                if (!reference_mem.exists(
                    byte_addr)) begin

                    uninitialized_bytes++;

                    `uvm_error(
                        "SCB_UNINITIALIZED",
                        $sformatf(
                            "PORT=%0d ADDR=%08h",
                            tr.port_id,
                            byte_addr
                        )
                    )

                end else begin

                    expected_byte =
                        reference_mem[byte_addr];

                    checked_bytes++;

                    // Four-state comparison detects X/Z

                    if (actual_byte !==
                        expected_byte) begin

                        data_mismatches++;

                        `uvm_error(
                            "SCB_DATA_MISMATCH",
                            $sformatf(
                                "PORT=%0d ID=%0h ADDR=%08h EXPECTED=%02h ACTUAL=%02h",
                                tr.port_id,
                                tr.id,
                                byte_addr,
                                expected_byte,
                                actual_byte
                            )
                        )

                    end

                end

            end

        end

    endfunction

    // Check all read response beats

    function void check_read_responses(
        axi_transaction tr,
        bit [1:0] expected_resp
    );

        if (tr.read_resp.size() !=
            tr.num_beats()) begin

            response_mismatches++;

            `uvm_error(
                "SCB_RESP_SIZE",
                "Incorrect response array size"
            )

            return;

        end

        foreach (tr.read_resp[i]) begin

            if (tr.read_resp[i] !==
                expected_resp) begin

                response_mismatches++;

                `uvm_error(
                    "SCB_RRESP",
                    $sformatf(
                        "PORT=%0d BEAT=%0d EXPECTED=%0b ACTUAL=%0b",
                        tr.port_id,
                        i,
                        expected_resp,
                        tr.read_resp[i]
                    )
                )

            end

        end

    endfunction

    // Error reads must return zero data
    // according to the V4 DUT specification

    function void check_error_read(
        axi_transaction tr
    );

        foreach (tr.read_data[i]) begin

            if (tr.read_data[i] !==
                32'h00000000) begin

                data_mismatches++;

                `uvm_error(
                    "SCB_ERROR_DATA",
                    $sformatf(
                        "PORT=%0d BEAT=%0d DATA=%08h",
                        tr.port_id,
                        i,
                        tr.read_data[i]
                    )
                )

            end

        end

    endfunction

    // Receive independently observed transactions

    function void write(
        axi_transaction tr
    );

        bit [1:0] expected_resp;

        total_transactions++;

        if (tr.port_id < 4)
            port_transactions[tr.port_id]++;

        expected_resp =
            predict_response(tr);

        if (tr.response_id !== tr.id) begin

            id_mismatches++;

            `uvm_error(
                "SCB_ID",
                tr.convert2string()
            )

        end

        if (tr.resp !== expected_resp) begin

            response_mismatches++;

            `uvm_error(
                "SCB_RESPONSE",
                $sformatf(
                    "PORT=%0d ADDR=%08h EXPECTED=%0b ACTUAL=%0b",
                    tr.port_id,
                    tr.addr,
                    expected_resp,
                    tr.resp
                )
            )

        end

        if (!tr.is_write)
            check_read_responses(
                tr,
                expected_resp
            );

        // Invalid requests must not update memory

        if (expected_resp != 2'b00) begin

            error_transactions++;

            if (!tr.is_write)
                check_error_read(tr);

            return;

        end

        if (tr.is_write)
            process_write(tr);
        else
            process_read(tr);

    endfunction

    // Final verification checks

    function void check_phase(
        uvm_phase phase
    );

        super.check_phase(phase);

        if (total_transactions == 0)

            `uvm_error(
                "SCB_EMPTY",
                "No transactions observed"
            )

        if (checked_bytes == 0)

            `uvm_error(
                "SCB_NO_DATA",
                "No memory data comparisons performed"
            )

        if (data_mismatches != 0 ||
            response_mismatches != 0 ||
            id_mismatches != 0 ||
            uninitialized_bytes != 0)

            `uvm_error(
                "SCB_FAILED",
                "Reference model checks failed"
            )

    endfunction

    // Verification sign-off statistics

    function void report_phase(
        uvm_phase phase
    );

        super.report_phase(phase);

        `uvm_info(
            "SCB_TOTAL",
            $sformatf(
                "TOTAL_TRANSACTIONS=%0d",
                total_transactions
            ),
            UVM_NONE
        )

        `uvm_info(
            "SCB_TRAFFIC",
            $sformatf(
                "LEGAL_WRITES=%0d LEGAL_READS=%0d ERROR_TRANSACTIONS=%0d",
                write_transactions,
                read_transactions,
                error_transactions
            ),
            UVM_NONE
        )

        `uvm_info(
            "SCB_BEATS",
            $sformatf(
                "WRITE_BEATS=%0d READ_BEATS=%0d CHECKED_BYTES=%0d UPDATED_BYTES=%0d",
                write_beats,
                read_beats,
                checked_bytes,
                updated_bytes
            ),
            UVM_NONE
        )

        `uvm_info(
            "SCB_STROBES",
            $sformatf(
                "ZERO=%0d PARTIAL=%0d FULL=%0d",
                zero_strobe_beats,
                partial_strobe_beats,
                full_strobe_beats
            ),
            UVM_NONE
        )

        `uvm_info(
            "SCB_ERRORS",
            $sformatf(
                "DATA=%0d RESPONSE=%0d ID=%0d UNINITIALIZED=%0d",
                data_mismatches,
                response_mismatches,
                id_mismatches,
                uninitialized_bytes
            ),
            UVM_NONE
        )

        foreach (port_transactions[p])

            `uvm_info(
                "SCB_PORT",
                $sformatf(
                    "PORT=%0d TRANSACTIONS=%0d",
                    p,
                    port_transactions[p]
                ),
                UVM_NONE
            )

        if (total_transactions > 0 &&
            checked_bytes > 0 &&
            data_mismatches == 0 &&
            response_mismatches == 0 &&
            id_mismatches == 0 &&
            uninitialized_bytes == 0)

            `uvm_info(
                "SCB_RESULT",
                "SCOREBOARD_PASS",
                UVM_NONE
            )

        else

            `uvm_error(
                "SCB_RESULT",
                "SCOREBOARD_FAIL"
            )

    endfunction

endclass

`endif
