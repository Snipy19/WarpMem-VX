`timescale 1ns/1ps

module axi_assertions #(
    parameter PORT_ID = 0
)(
    axi_if axi
);

    // ==========================================
    // ASSERTION FAILURE COUNTER
    // ==========================================

    integer assertion_failures = 0;

    // ==========================================
    // 1. AW CHANNEL STABILITY
    // ==========================================

    property p_aw_stable;
        @(posedge axi.clk)
        disable iff (!axi.rst_n)
        (axi.awvalid && !axi.awready)
        |=>
        (axi.awvalid &&
         $stable(axi.awid) &&
         $stable(axi.awaddr) &&
         $stable(axi.awlen) &&
         $stable(axi.awsize) &&
         $stable(axi.awburst));
    endproperty

    a_aw_stable: assert property (p_aw_stable)
    else begin
        assertion_failures++;
        $error("SVA_FAIL PORT=%0d AW_STABILITY", PORT_ID);
    end

    // ==========================================
    // 2. W CHANNEL STABILITY
    // ==========================================

    property p_w_stable;
        @(posedge axi.clk)
        disable iff (!axi.rst_n)
        (axi.wvalid && !axi.wready)
        |=>
        (axi.wvalid &&
         $stable(axi.wdata) &&
         $stable(axi.wstrb) &&
         $stable(axi.wlast));
    endproperty

    a_w_stable: assert property (p_w_stable)
    else begin
        assertion_failures++;
        $error("SVA_FAIL PORT=%0d W_STABILITY", PORT_ID);
    end

    // ==========================================
    // 3. B CHANNEL STABILITY
    // ==========================================

    property p_b_stable;
        @(posedge axi.clk)
        disable iff (!axi.rst_n)
        (axi.bvalid && !axi.bready)
        |=>
        (axi.bvalid &&
         $stable(axi.bid) &&
         $stable(axi.bresp));
    endproperty

    a_b_stable: assert property (p_b_stable)
    else begin
        assertion_failures++;
        $error("SVA_FAIL PORT=%0d B_STABILITY", PORT_ID);
    end

    // ==========================================
    // 4. AR CHANNEL STABILITY
    // ==========================================

    property p_ar_stable;
        @(posedge axi.clk)
        disable iff (!axi.rst_n)
        (axi.arvalid && !axi.arready)
        |=>
        (axi.arvalid &&
         $stable(axi.arid) &&
         $stable(axi.araddr) &&
         $stable(axi.arlen) &&
         $stable(axi.arsize) &&
         $stable(axi.arburst));
    endproperty

    a_ar_stable: assert property (p_ar_stable)
    else begin
        assertion_failures++;
        $error("SVA_FAIL PORT=%0d AR_STABILITY", PORT_ID);
    end

    // ==========================================
    // 5. R CHANNEL STABILITY
    // ==========================================

    property p_r_stable;
        @(posedge axi.clk)
        disable iff (!axi.rst_n)
        (axi.rvalid && !axi.rready)
        |=>
        (axi.rvalid &&
         $stable(axi.rid) &&
         $stable(axi.rdata) &&
         $stable(axi.rresp) &&
         $stable(axi.rlast));
    endproperty

    a_r_stable: assert property (p_r_stable)
    else begin
        assertion_failures++;
        $error("SVA_FAIL PORT=%0d R_STABILITY", PORT_ID);
    end

    // ==========================================
    // 6. HANDSHAKE X/Z DETECTION
    // ==========================================

    property p_handshake_known;
        @(posedge axi.clk)
        disable iff (!axi.rst_n)
        (!$isunknown(axi.awvalid) &&
         !$isunknown(axi.awready) &&
         !$isunknown(axi.wvalid)  &&
         !$isunknown(axi.wready)  &&
         !$isunknown(axi.bvalid)  &&
         !$isunknown(axi.bready)  &&
         !$isunknown(axi.arvalid) &&
         !$isunknown(axi.arready) &&
         !$isunknown(axi.rvalid)  &&
         !$isunknown(axi.rready));
    endproperty

    a_handshake_known:
        assert property (p_handshake_known)
    else begin
        assertion_failures++;
        $error("SVA_FAIL PORT=%0d UNKNOWN_HANDSHAKE", PORT_ID);
    end

    // ==========================================
    // 7. WRITE RESPONSE X/Z DETECTION
    // ==========================================

    property p_b_known;
        @(posedge axi.clk)
        disable iff (!axi.rst_n)
        axi.bvalid
        |->
        (!$isunknown(axi.bid) &&
         !$isunknown(axi.bresp));
    endproperty

    a_b_known: assert property (p_b_known)
    else begin
        assertion_failures++;
        $error("SVA_FAIL PORT=%0d UNKNOWN_B", PORT_ID);
    end

    // ==========================================
    // 8. READ RESPONSE X/Z DETECTION
    // ==========================================

    property p_r_known;
        @(posedge axi.clk)
        disable iff (!axi.rst_n)
        axi.rvalid
        |->
        (!$isunknown(axi.rid) &&
         !$isunknown(axi.rdata) &&
         !$isunknown(axi.rresp) &&
         !$isunknown(axi.rlast));
    endproperty

    a_r_known: assert property (p_r_known)
    else begin
        assertion_failures++;
        $error("SVA_FAIL PORT=%0d UNKNOWN_R", PORT_ID);
    end

    // ==========================================
    // 9. WRITE RESPONSE VALIDATION
    // ==========================================

    property p_b_response;
        @(posedge axi.clk)
        disable iff (!axi.rst_n)
        axi.bvalid
        |->
        ((axi.bresp == 2'b00) ||
         (axi.bresp == 2'b10) ||
         (axi.bresp == 2'b11));
    endproperty

    a_b_response: assert property (p_b_response)
    else begin
        assertion_failures++;
        $error("SVA_FAIL PORT=%0d INVALID_BRESP", PORT_ID);
    end

    // ==========================================
    // 10. READ RESPONSE VALIDATION
    // ==========================================

    property p_r_response;
        @(posedge axi.clk)
        disable iff (!axi.rst_n)
        axi.rvalid
        |->
        ((axi.rresp == 2'b00) ||
         (axi.rresp == 2'b10) ||
         (axi.rresp == 2'b11));
    endproperty

    a_r_response: assert property (p_r_response)
    else begin
        assertion_failures++;
        $error("SVA_FAIL PORT=%0d INVALID_RRESP", PORT_ID);
    end

    // ==========================================
    // SCENARIO COVERAGE COUNTERS
    // ==========================================

    integer aw_stall_hits = 0;
    integer w_stall_hits = 0;
    integer b_stall_hits = 0;
    integer ar_stall_hits = 0;
    integer r_stall_hits = 0;

    integer simultaneous_hits = 0;

    // ==========================================
    // HANDSHAKE COUNTERS
    // ==========================================

    integer aw_handshakes = 0;
    integer w_handshakes = 0;
    integer b_handshakes = 0;
    integer ar_handshakes = 0;
    integer r_handshakes = 0;

    // ==========================================
    // PROCEDURAL SCENARIO MONITORING
    // ==========================================

    always @(posedge axi.clk) begin

        if (axi.rst_n === 1'b1) begin

            // AW channel

            if (axi.awvalid && !axi.awready)
                aw_stall_hits++;

            if (axi.awvalid && axi.awready)
                aw_handshakes++;

            // W channel

            if (axi.wvalid && !axi.wready)
                w_stall_hits++;

            if (axi.wvalid && axi.wready)
                w_handshakes++;

            // B channel

            if (axi.bvalid && !axi.bready)
                b_stall_hits++;

            if (axi.bvalid && axi.bready)
                b_handshakes++;

            // AR channel

            if (axi.arvalid && !axi.arready)
                ar_stall_hits++;

            if (axi.arvalid && axi.arready)
                ar_handshakes++;

            // R channel

            if (axi.rvalid && !axi.rready)
                r_stall_hits++;

            if (axi.rvalid && axi.rready)
                r_handshakes++;

            // Simultaneous read/write acceptance

            if (axi.awvalid && axi.awready &&
                axi.arvalid && axi.arready)
                simultaneous_hits++;

        end

    end

    // ==========================================
    // FINAL VERIFICATION REPORT
    // ==========================================

    final begin

        $display("----------------------------------------");

        $display(
            "SVA_REPORT PORT=%0d",
            PORT_ID
        );

        $display(
            "SVA_SCENARIOS PORT=%0d AW=%0d W=%0d B=%0d AR=%0d R=%0d SIMULTANEOUS=%0d",
            PORT_ID,
            aw_stall_hits,
            w_stall_hits,
            b_stall_hits,
            ar_stall_hits,
            r_stall_hits,
            simultaneous_hits
        );

        $display(
            "SVA_HANDSHAKES PORT=%0d AW=%0d W=%0d B=%0d AR=%0d R=%0d",
            PORT_ID,
            aw_handshakes,
            w_handshakes,
            b_handshakes,
            ar_handshakes,
            r_handshakes
        );

        $display(
            "SVA_RESULT PORT=%0d ASSERTIONS=10 FAILURES=%0d",
            PORT_ID,
            assertion_failures
        );

        $display("----------------------------------------");

    end

endmodule
