
`ifndef AXI_DRIVER_SVH
`define AXI_DRIVER_SVH

class axi_driver extends uvm_driver #(axi_transaction);

    `uvm_component_utils(axi_driver)

    axi_config cfg;

    virtual axi_if vif;

    // Independent channel mailboxes

    mailbox #(axi_transaction) aw_queue;
    mailbox #(axi_transaction) w_queue;
    mailbox #(axi_transaction) b_queue;

    mailbox #(axi_transaction) ar_queue;
    mailbox #(axi_transaction) r_queue;

    // Outstanding transaction credits

    semaphore credits;

    int unsigned issued_count = 0;
    int unsigned completed_count = 0;

    int unsigned outstanding = 0;
    int unsigned peak_outstanding = 0;

    semaphore stats_lock;

    function new(
        string name,
        uvm_component parent
    );

        super.new(name,parent);

        aw_queue = new();
        w_queue  = new();
        b_queue  = new();

        ar_queue = new();
        r_queue  = new();

        stats_lock = new(1);

    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if (!uvm_config_db #(axi_config)::get(
            this,"","cfg",cfg))
            `uvm_fatal("DRV_CFG",
                       "AXI driver configuration missing")

        vif = cfg.vif;

        if (vif == null)
            `uvm_fatal("DRV_VIF",
                       "Virtual AXI interface missing")

        if (cfg.max_outstanding == 0)
            `uvm_fatal("DRV_CREDIT",
                       "Outstanding limit cannot be zero")

        credits = new(cfg.max_outstanding);

    endfunction

    // Initialize all driven AXI signals

    task initialize_bus();

        vif.awvalid = 0;
        vif.awid    = 0;
        vif.awaddr  = 0;
        vif.awlen   = 0;
        vif.awsize  = 2;
        vif.awburst = 1;

        vif.wvalid = 0;
        vif.wdata  = 0;
        vif.wstrb  = 0;
        vif.wlast  = 0;

        vif.bready = 0;

        vif.arvalid = 0;
        vif.arid    = 0;
        vif.araddr  = 0;
        vif.arlen   = 0;
        vif.arsize  = 2;
        vif.arburst = 1;

        vif.rready = 0;

    endtask

    // Transaction completion accounting

    task complete_transaction(
        axi_transaction tr
    );

        tr.end_time = $time;

        tr.latency_cycles =
            int'((tr.end_time -
                  tr.start_time)/10);

        tr.completed = 1;

        stats_lock.get(1);

        completed_count++;

        if (outstanding == 0)
            `uvm_fatal("DRV_COUNT",
                       "Outstanding counter underflow")

        outstanding--;

        stats_lock.put(1);

        credits.put(1);

        `uvm_info(
            "AXI_COMPLETE",
            tr.convert2string(),
            UVM_HIGH
        )

        // Return response to originating sequence
        seq_item_port.put_response(tr);

    endtask

    // Fetch sequence items and dispatch
    // without waiting for burst completion

    task dispatch_worker();

        axi_transaction req;
        axi_transaction tr;

        forever begin

            credits.get(1);

            seq_item_port.get_next_item(req);

            if (!$cast(tr,req.clone()))
                `uvm_fatal("DRV_CLONE",
                           "Transaction clone failed")

            tr.set_id_info(req);

            tr.port_id = cfg.port_id;

            tr.start_time = $time;

            stats_lock.get(1);

            issued_count++;
            outstanding++;

            if (outstanding > peak_outstanding)
                peak_outstanding = outstanding;

            stats_lock.put(1);

            if (tr.is_write)
                aw_queue.put(tr);
            else
                ar_queue.put(tr);

            seq_item_port.item_done();

        end

    endtask

    // AW channel worker

    task aw_worker();

        axi_transaction tr;

        int unsigned timeout;

        forever begin

            aw_queue.get(tr);

            repeat (tr.addr_delay)
                @(negedge vif.clk);

            @(negedge vif.clk);

            vif.awid    = tr.id;
            vif.awaddr  = tr.addr;
            vif.awlen   = tr.len;
            vif.awsize  = tr.size;
            vif.awburst = tr.burst;

            vif.awvalid = 1;

            timeout = 0;

            do begin

                @(posedge vif.clk);

                timeout++;

                if (timeout > cfg.timeout_cycles)
                    `uvm_fatal("AW_TIMEOUT",
                               tr.convert2string())

            end while (!vif.awready);

            @(negedge vif.clk);

            vif.awvalid = 0;

            // AXI4 W data follows accepted AW order
            w_queue.put(tr);

        end

    endtask

    // W channel worker

    task w_worker();

        axi_transaction tr;

        int unsigned timeout;

        forever begin

            w_queue.get(tr);

            for (int i=0;i<tr.num_beats();i++) begin

                repeat (tr.data_delay)
                    @(negedge vif.clk);

                @(negedge vif.clk);

                vif.wdata = tr.data[i];
                vif.wstrb = tr.strb[i];

                vif.wlast =
                    (i == tr.num_beats()-1);

                vif.wvalid = 1;

                timeout = 0;

                do begin

                    @(posedge vif.clk);

                    timeout++;

                    if (timeout > cfg.timeout_cycles)
                        `uvm_fatal("W_TIMEOUT",
                                   tr.convert2string())

                end while (!vif.wready);

                @(negedge vif.clk);

                vif.wvalid = 0;
                vif.wlast  = 0;

            end

            b_queue.put(tr);

        end

    endtask

    // B channel worker

    task b_worker();

        axi_transaction tr;

        int unsigned timeout;

        forever begin

            b_queue.get(tr);

            if (cfg.enable_backpressure)
                repeat (tr.resp_delay)
                    @(negedge vif.clk);

            @(negedge vif.clk);

            vif.bready = 1;

            timeout = 0;

            do begin

                @(posedge vif.clk);

                timeout++;

                if (timeout > cfg.timeout_cycles)
                    `uvm_fatal("B_TIMEOUT",
                               tr.convert2string())

            end while (!vif.bvalid);

            tr.resp = vif.bresp;
            tr.response_id = vif.bid;

            if (cfg.enable_checks) begin

                if (vif.bid !== tr.id)
                    `uvm_error("B_ID",
                               tr.convert2string())

                if (vif.bresp !==
                    tr.expected_response())
                    `uvm_error("B_RESP",
                               tr.convert2string())

            end

            @(negedge vif.clk);

            vif.bready = 0;

            complete_transaction(tr);

        end

    endtask

    // AR channel worker

    task ar_worker();

        axi_transaction tr;

        int unsigned timeout;

        forever begin

            ar_queue.get(tr);

            repeat (tr.addr_delay)
                @(negedge vif.clk);

            @(negedge vif.clk);

            vif.arid    = tr.id;
            vif.araddr  = tr.addr;
            vif.arlen   = tr.len;
            vif.arsize  = tr.size;
            vif.arburst = tr.burst;

            vif.arvalid = 1;

            timeout = 0;

            do begin

                @(posedge vif.clk);

                timeout++;

                if (timeout > cfg.timeout_cycles)
                    `uvm_fatal("AR_TIMEOUT",
                               tr.convert2string())

            end while (!vif.arready);

            @(negedge vif.clk);

            vif.arvalid = 0;

            r_queue.put(tr);

        end

    endtask

    // R channel worker

    task r_worker();

        axi_transaction tr;

        int unsigned timeout;

        forever begin

            r_queue.get(tr);

            tr.read_data =
                new[tr.num_beats()];

            tr.read_resp =
                new[tr.num_beats()];

            for (int i=0;i<tr.num_beats();i++) begin

                if (cfg.enable_backpressure)
                    repeat (tr.resp_delay)
                        @(negedge vif.clk);

                @(negedge vif.clk);

                vif.rready = 1;

                timeout = 0;

                do begin

                    @(posedge vif.clk);

                    timeout++;

                    if (timeout > cfg.timeout_cycles)
                        `uvm_fatal("R_TIMEOUT",
                                   tr.convert2string())

                end while (!vif.rvalid);

                tr.read_data[i] = vif.rdata;
                tr.read_resp[i] = vif.rresp;

                tr.response_id = vif.rid;
                tr.resp = vif.rresp;

                if (cfg.enable_checks) begin

                    if (vif.rid !== tr.id)
                        `uvm_error("R_ID",
                                   tr.convert2string())

                    if (vif.rresp !==
                        tr.expected_response())
                        `uvm_error("R_RESP",
                                   tr.convert2string())

                    if (vif.rlast !==
                        (i == tr.num_beats()-1))
                        `uvm_error("R_LAST",
                                   tr.convert2string())

                end

                @(negedge vif.clk);

                vif.rready = 0;

            end

            complete_transaction(tr);

        end

    endtask

    // Concurrent execution

    task run_phase(uvm_phase phase);

        initialize_bus();

        wait (vif.rst_n == 1);

        fork

            dispatch_worker();

            aw_worker();
            w_worker();
            b_worker();

            ar_worker();
            r_worker();

        join

    endtask

    // End-of-test checks

    function void check_phase(uvm_phase phase);

        super.check_phase(phase);

        if (issued_count != completed_count ||
            outstanding != 0)
            `uvm_error(
                "DRV_PENDING",
                $sformatf(
                    "Port=%0d issued=%0d completed=%0d outstanding=%0d",
                    cfg.port_id,
                    issued_count,
                    completed_count,
                    outstanding
                )
            )

    endfunction

    // Driver performance report

    function void report_phase(uvm_phase phase);

        super.report_phase(phase);

        `uvm_info(
            "DRIVER_REPORT",
            $sformatf(
                "PORT=%0d ISSUED=%0d COMPLETED=%0d PEAK_OUTSTANDING=%0d",
                cfg.port_id,
                issued_count,
                completed_count,
                peak_outstanding
            ),
            UVM_LOW
        )

    endfunction

endclass

`endif
