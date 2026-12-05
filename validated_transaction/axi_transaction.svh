`ifndef AXI_TRANSACTION_SVH
`define AXI_TRANSACTION_SVH

class axi_transaction extends uvm_sequence_item;

    // ==========================================
    // RANDOMIZED TRANSACTION METADATA
    // ==========================================

    rand bit is_write;

    rand bit [3:0] id;
    rand bit [31:0] addr;
    rand bit [7:0] len;
    rand bit [2:0] size;
    rand bit [1:0] burst;

    // Transaction payload

    rand bit [31:0] data[];

    bit [3:0] strb[];

    // ==========================================
    // RANDOMIZED TIMING CONTROLS
    // ==========================================

    rand int unsigned addr_delay;
    rand int unsigned data_delay;
    rand int unsigned resp_delay;

    // ==========================================
    // TRANSACTION CONFIGURATION
    // ==========================================

    int unsigned port_id = 0;

    bit legal_only = 1;

    // ==========================================
    // RESPONSE INFORMATION
    // ==========================================

    logic [1:0] resp;

    logic [31:0] read_data[];

    logic [1:0] read_resp[];

    logic [3:0] response_id;

    bit completed;

    // ==========================================
    // PERFORMANCE INSTRUMENTATION
    // ==========================================

    time start_time;
    time end_time;

    int unsigned latency_cycles;

    // ==========================================
    // UVM FACTORY REGISTRATION
    // ==========================================

    `uvm_object_utils(axi_transaction)

    // ==========================================
    // BURST LENGTH CONSTRAINT
    // ==========================================

    constraint c_length {

        len >= 0;
        len <= 15;

        data.size() == len + 1;

    }

    // ==========================================
    // LEGAL AXI TRANSACTION CONSTRAINTS
    // ==========================================

    constraint c_legal {

        if (legal_only == 1) {

            size == 3'd2;

            burst == 2'b01;

            addr[1:0] == 2'b00;

            addr <= 32'd32764;

            // Entire burst must fit in memory

            addr + ((len + 32'd1) * 32'd4)
                <= 32'd32768;

            // No crossing of 4 KB boundary

            (addr & 32'h00000FFF) +
                ((len + 32'd1) * 32'd4)
                <= 32'd4096;

        }

    }

    // ==========================================
    // TRAFFIC DISTRIBUTION
    // ==========================================

    constraint c_distribution {

        is_write dist {

            1 := 50,
            0 := 50

        };

        len dist {

            0      := 20,
            [1:3]  :/ 25,
            [4:7]  :/ 25,
            [8:14] :/ 20,
            15     := 10

        };

    }

    // ==========================================
    // CHANNEL DELAY CONSTRAINTS
    // ==========================================

    constraint c_timing {

        addr_delay >= 0;
        addr_delay <= 8;

        data_delay >= 0;
        data_delay <= 8;

        resp_delay >= 0;
        resp_delay <= 16;

    }

    // ==========================================
    // CONSTRUCTOR
    // ==========================================

    function new(
        string name = "axi_transaction"
    );

        super.new(name);

        completed = 0;

        resp = 0;
        response_id = 0;

        start_time = 0;
        end_time = 0;

        latency_cycles = 0;

    endfunction

    // ==========================================
    // NUMBER OF BURST BEATS
    // ==========================================

    function int unsigned num_beats();

        return int'(len) + 1;

    endfunction

    // ==========================================
    // MEMORY BANK DECODING
    // ==========================================

    function int unsigned bank_id();

        return int'(addr[4:2]);

    endfunction

    // ==========================================
    // MEMORY ROW DECODING
    // ==========================================

    function int unsigned row_id();

        return int'(addr[14:5]);

    endfunction

    // ==========================================
    // WEIGHTED BYTE STROBE GENERATION
    // ==========================================

    function bit [3:0] generate_strobe();

        int unsigned selector;

        selector = $urandom_range(99, 0);

        // 50% full byte writes

        if (selector < 50)
            return 4'hF;

        // 5% zero byte writes

        else if (selector < 55)
            return 4'h0;

        // 45% partial byte writes

        else
            return $urandom_range(14, 1);

    endfunction

    // ==========================================
    // EXPECTED RESPONSE PREDICTION
    // ==========================================

    function bit [1:0] expected_response();

        int unsigned burst_bytes;

        int unsigned page_offset;

        burst_bytes = num_beats() * 4;

        page_offset = addr & 32'h00000FFF;

        // Unsupported AXI transaction types

        if (size != 3'd2)
            return 2'b10;

        if (burst != 2'b01)
            return 2'b10;

        if (addr[1:0] != 2'b00)
            return 2'b10;

        if (len > 15)
            return 2'b10;

        // 4 KB boundary violation

        if ((page_offset + burst_bytes) > 4096)
            return 2'b10;

        // Memory address range violation

        if (addr >= 32768)
            return 2'b11;

        // Overflow-safe memory boundary check

        if (burst_bytes > (32'd32768 - addr))
            return 2'b11;

        // Successful legal transaction

        return 2'b00;

    endfunction

    // ==========================================
    // POST RANDOMIZATION
    // ==========================================

    function void post_randomize();

        int unsigned beats;

        beats = num_beats();

        // Allocate byte strobe storage

        strb = new[beats];

        // Allocate response storage

        read_data = new[beats];

        read_resp = new[beats];

        // Weighted strobe randomization

        for (int i = 0; i < beats; i++) begin

            strb[i] = generate_strobe();

            read_data[i] = 32'b0;

            read_resp[i] = 2'b00;

        end

        // Reset response metadata

        completed = 0;

        resp = 0;

        response_id = 0;

        start_time = 0;

        end_time = 0;

        latency_cycles = 0;

    endfunction

    // ==========================================
    // EXPLICIT UVM DEEP COPY
    // ==========================================

    virtual function void do_copy(
        uvm_object rhs
    );

        axi_transaction source;

        if (!$cast(source, rhs)) begin

            `uvm_fatal(
                "AXI_COPY",
                "Invalid transaction copy type"
            )

            return;

        end

        super.do_copy(rhs);

        // Copy transaction metadata

        is_write = source.is_write;

        id = source.id;

        addr = source.addr;

        len = source.len;

        size = source.size;

        burst = source.burst;

        // Copy timing controls

        addr_delay = source.addr_delay;

        data_delay = source.data_delay;

        resp_delay = source.resp_delay;

        // Copy configuration

        port_id = source.port_id;

        legal_only = source.legal_only;

        // Copy response metadata

        resp = source.resp;

        response_id = source.response_id;

        completed = source.completed;

        // Copy performance information

        start_time = source.start_time;

        end_time = source.end_time;

        latency_cycles = source.latency_cycles;

        // Deep copy write data

        data = new[source.data.size()];

        for (int i = 0;
             i < source.data.size();
             i++) begin

            data[i] = source.data[i];

        end

        // Deep copy byte strobes

        strb = new[source.strb.size()];

        for (int i = 0;
             i < source.strb.size();
             i++) begin

            strb[i] = source.strb[i];

        end

        // Deep copy read data

        read_data = new[source.read_data.size()];

        for (int i = 0;
             i < source.read_data.size();
             i++) begin

            read_data[i] = source.read_data[i];

        end

        // Deep copy read responses

        read_resp = new[source.read_resp.size()];

        for (int i = 0;
             i < source.read_resp.size();
             i++) begin

            read_resp[i] = source.read_resp[i];

        end

    endfunction

    // ==========================================
    // TRANSACTION DEBUG REPRESENTATION
    // ==========================================

    virtual function string convert2string();

        return $sformatf(

            "PORT=%0d OP=%s ID=%0h ADDR=%08h BEATS=%0d BANK=%0d ROW=%0d RESP=%0b LATENCY=%0d",

            port_id,

            is_write ? "WRITE" : "READ",

            id,

            addr,

            num_beats(),

            bank_id(),

            row_id(),

            resp,

            latency_cycles

        );

    endfunction

endclass

`endif