
`ifndef AXI_MONITOR_SVH
`define AXI_MONITOR_SVH

class axi_monitor extends uvm_monitor;

    `uvm_component_utils(axi_monitor)

    axi_config cfg;
    virtual axi_if vif;

    // Completed transactions sent to scoreboard
    // and functional coverage collector

    uvm_analysis_port #(axi_transaction) ap;

    // Independent transaction tracking queues

    axi_transaction aw_pending[$];
    axi_transaction b_pending[$];
    axi_transaction ar_pending[$];

    int unsigned w_index = 0;
    int unsigned r_index = 0;

    // Verification statistics

    int unsigned aw_count = 0;
    int unsigned ar_count = 0;
    int unsigned w_count = 0;
    int unsigned b_count = 0;
    int unsigned r_count = 0;

    int unsigned write_completed = 0;
    int unsigned read_completed = 0;

    int unsigned aw_stalls = 0;
    int unsigned ar_stalls = 0;
    int unsigned w_stalls = 0;
    int unsigned b_stalls = 0;
    int unsigned r_stalls = 0;

    int unsigned peak_pending = 0;
    int unsigned simultaneous_aw_ar = 0;

    int unsigned reset_count = 0;
    int unsigned flushed_count = 0;

    bit in_reset = 0;

    function new(
        string name,
        uvm_component parent
    );

        super.new(name,parent);

        ap = new("ap",this);

    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if (!uvm_config_db #(axi_config)::get(
            this,"","cfg",cfg))
            `uvm_fatal("MON_CFG",
                       "Monitor configuration missing")

        vif = cfg.vif;

        if (vif == null)
            `uvm_fatal("MON_VIF",
                       "Monitor virtual interface missing")

    endfunction

    // Capture accepted write address

    function void capture_aw();

        axi_transaction tr;

        tr = axi_transaction::type_id::create(
            "observed_write"
        );

        tr.is_write = 1;
        tr.port_id = cfg.port_id;

        tr.id = vif.awid;
        tr.addr = vif.awaddr;
        tr.len = vif.awlen;
        tr.size = vif.awsize;
        tr.burst = vif.awburst;

        tr.data = new[tr.num_beats()];
        tr.strb = new[tr.num_beats()];

        tr.start_time = $time;

        aw_pending.push_back(tr);

        aw_count++;

    endfunction

    // Capture accepted write data

    function void capture_w();

        axi_transaction tr;

        w_count++;

        if (aw_pending.size() == 0) begin

            `uvm_error("MON_W_ORPHAN",
                       "W beat without pending AW")

            return;

        end

        tr = aw_pending[0];

        if (w_index >= tr.num_beats()) begin

            `uvm_error("MON_W_OVERFLOW",
                       "Too many write beats")

            return;

        end

        tr.data[w_index] = vif.wdata;
        tr.strb[w_index] = vif.wstrb;

        if (cfg.enable_checks &&
            vif.wlast !==
            (w_index == tr.num_beats()-1))

            `uvm_error(
                "MON_WLAST",
                tr.convert2string()
            )

        w_index++;

        if (w_index == tr.num_beats()) begin

            tr = aw_pending.pop_front();

            b_pending.push_back(tr);

            w_index = 0;

        end

    endfunction

    // Capture write response

    function void capture_b();

        axi_transaction tr;

        b_count++;

        if (b_pending.size() == 0) begin

            `uvm_error("MON_B_ORPHAN",
                       "B response without completed W")

            return;

        end

        tr = b_pending.pop_front();

        tr.response_id = vif.bid;
        tr.resp = vif.bresp;

        tr.completed = 1;
        tr.end_time = $time;

        tr.latency_cycles =
            int'((tr.end_time-tr.start_time)/10);

        if (cfg.enable_checks) begin

            if (vif.bid !== tr.id)
                `uvm_error("MON_BID",
                           tr.convert2string())

            if (vif.bresp !==
                tr.expected_response())
                `uvm_error("MON_BRESP",
                           tr.convert2string())

        end

        write_completed++;

        // Publish observed transaction

        ap.write(tr);

    endfunction

    // Capture accepted read address

    function void capture_ar();

        axi_transaction tr;

        tr = axi_transaction::type_id::create(
            "observed_read"
        );

        tr.is_write = 0;
        tr.port_id = cfg.port_id;

        tr.id = vif.arid;
        tr.addr = vif.araddr;
        tr.len = vif.arlen;
        tr.size = vif.arsize;
        tr.burst = vif.arburst;

        tr.read_data = new[tr.num_beats()];
        tr.read_resp = new[tr.num_beats()];

        tr.start_time = $time;

        ar_pending.push_back(tr);

        ar_count++;

    endfunction

    // Capture read data and responses

    function void capture_r();

        axi_transaction tr;

        r_count++;

        if (ar_pending.size() == 0) begin

            `uvm_error("MON_R_ORPHAN",
                       "R beat without pending AR")

            return;

        end

        tr = ar_pending[0];

        if (r_index >= tr.num_beats()) begin

            `uvm_error("MON_R_OVERFLOW",
                       "Too many read beats")

            return;

        end

        tr.read_data[r_index] = vif.rdata;
        tr.read_resp[r_index] = vif.rresp;

        tr.response_id = vif.rid;
        tr.resp = vif.rresp;

        if (cfg.enable_checks) begin

            if (vif.rid !== tr.id)
                `uvm_error("MON_RID",
                           tr.convert2string())

            if (vif.rresp !==
                tr.expected_response())
                `uvm_error("MON_RRESP",
                           tr.convert2string())

            if (vif.rlast !==
                (r_index == tr.num_beats()-1))
                `uvm_error("MON_RLAST",
                           tr.convert2string())

        end

        r_index++;

        if (r_index == tr.num_beats()) begin

            tr = ar_pending.pop_front();

            tr.completed = 1;
            tr.end_time = $time;

            tr.latency_cycles =
                int'((tr.end_time-tr.start_time)/10);

            read_completed++;

            r_index = 0;

            ap.write(tr);

        end

    endfunction

    // Flush pending transactions during reset

    function void handle_reset();

        flushed_count += aw_pending.size();
        flushed_count += b_pending.size();
        flushed_count += ar_pending.size();

        aw_pending.delete();
        b_pending.delete();
        ar_pending.delete();

        w_index = 0;
        r_index = 0;

        reset_count++;

    endfunction

    // Independent bus sampling

    task run_phase(uvm_phase phase);

        int unsigned pending;

        forever begin

            @(posedge vif.clk);

            if (vif.rst_n !== 1'b1) begin

                if (!in_reset)
                    handle_reset();

                in_reset = 1;

                continue;

            end

            in_reset = 0;

            // Backpressure statistics

            if (vif.awvalid && !vif.awready)
                aw_stalls++;

            if (vif.arvalid && !vif.arready)
                ar_stalls++;

            if (vif.wvalid && !vif.wready)
                w_stalls++;

            if (vif.bvalid && !vif.bready)
                b_stalls++;

            if (vif.rvalid && !vif.rready)
                r_stalls++;

            if (vif.awvalid && vif.awready &&
                vif.arvalid && vif.arready)
                simultaneous_aw_ar++;

            // Sample address channels first

            if (vif.awvalid && vif.awready)
                capture_aw();

            if (vif.arvalid && vif.arready)
                capture_ar();

            // Sample data and response channels

            if (vif.wvalid && vif.wready)
                capture_w();

            if (vif.bvalid && vif.bready)
                capture_b();

            if (vif.rvalid && vif.rready)
                capture_r();

            // Outstanding transaction accounting

            pending = aw_pending.size() +
                      b_pending.size() +
                      ar_pending.size();

            if (pending > peak_pending)
                peak_pending = pending;

            if (cfg.enable_checks &&
                pending > cfg.max_outstanding)

                `uvm_error(
                    "MON_PENDING_LIMIT",
                    $sformatf(
                        "PORT=%0d PENDING=%0d LIMIT=%0d",
                        cfg.port_id,
                        pending,
                        cfg.max_outstanding
                    )
                )

        end

    endtask

    // Ensure all observed requests completed

    function void check_phase(uvm_phase phase);

        super.check_phase(phase);

        if (aw_pending.size() != 0 ||
            b_pending.size() != 0 ||
            ar_pending.size() != 0)

            `uvm_error(
                "MON_INCOMPLETE",
                $sformatf(
                    "PORT=%0d AW=%0d B=%0d AR=%0d",
                    cfg.port_id,
                    aw_pending.size(),
                    b_pending.size(),
                    ar_pending.size()
                )
            )

        if (aw_count + ar_count !=
            write_completed +
            read_completed +
            flushed_count)

            `uvm_error(
                "MON_ACCOUNTING",
                "Accepted/completed accounting mismatch"
            )

    endfunction

    // Final monitor statistics

    function void report_phase(uvm_phase phase);

        super.report_phase(phase);

        `uvm_info(
            "MONITOR_REPORT",
            $sformatf(
                "PORT=%0d AW=%0d W=%0d B=%0d AR=%0d R=%0d",
                cfg.port_id,
                aw_count,
                w_count,
                b_count,
                ar_count,
                r_count
            ),
            UVM_LOW
        )

        `uvm_info(
            "MONITOR_COMPLETION",
            $sformatf(
                "PORT=%0d WRITES=%0d READS=%0d PEAK_PENDING=%0d SIMULTANEOUS_AW_AR=%0d",
                cfg.port_id,
                write_completed,
                read_completed,
                peak_pending,
                simultaneous_aw_ar
            ),
            UVM_LOW
        )

        `uvm_info(
            "MONITOR_BACKPRESSURE",
            $sformatf(
                "PORT=%0d AW_STALLS=%0d W_STALLS=%0d B_STALLS=%0d AR_STALLS=%0d R_STALLS=%0d",
                cfg.port_id,
                aw_stalls,
                w_stalls,
                b_stalls,
                ar_stalls,
                r_stalls
            ),
            UVM_LOW
        )

        `uvm_info(
            "MONITOR_RESET",
            $sformatf(
                "PORT=%0d RESETS=%0d FLUSHED=%0d",
                cfg.port_id,
                reset_count,
                flushed_count
            ),
            UVM_LOW
        )

    endfunction

endclass

`endif
