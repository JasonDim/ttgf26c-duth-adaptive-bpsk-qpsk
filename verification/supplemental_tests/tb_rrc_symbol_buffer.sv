`timescale 1ns/1ps
// Updated unit test for the two-entry rrc_symbol_buffer introduced in commit 4dcae5b
// ("Fix RRC stream gaps, buffering and mode alignment"). The previous version of this
// test targeted the original single-entry buffer (commit 1c89a0b).
// Specification (from src/rrc_symbol_buffer.sv):
//  - entry 0 = head (presented to the scheduler, scheduler_valid = v0), entry 1 = skid
//  - input_ready = (v0 + v1 + mapper_valid) < 2   (counts the in-flight mapper symbol)
//  - a symbol is accepted when !full or the head is popped in the same cycle
//  - a symbol arriving while full without a pop sets the sticky overflow flag and is dropped
//  - a pop moves the skid entry into the head
module tb_rrc_symbol_buffer;
    logic clk = 0, rst_n = 0;
    logic mapper_valid = 0, mapper_i = 0, mapper_q = 0, mapper_mode = 0;
    logic scheduler_ready = 0;
    wire scheduler_valid, scheduler_i, scheduler_q, scheduler_mode, input_ready, overflow;
    always #10 clk = ~clk;
    rrc_symbol_buffer dut (.clk, .rst_n, .mapper_valid, .mapper_i, .mapper_q, .mapper_mode,
        .scheduler_ready, .scheduler_valid, .scheduler_i, .scheduler_q, .scheduler_mode,
        .input_ready, .overflow);

    task automatic push(input logic i, q, m); @(negedge clk); mapper_valid = 1; mapper_i = i; mapper_q = q; mapper_mode = m; endtask
    task automatic idle(); @(negedge clk); mapper_valid = 0; scheduler_ready = 0; endtask
    task automatic step(); @(posedge clk); #1; endtask
    task automatic expect_head(input logic v, i, q, m, input string msg);
        if (scheduler_valid !== v || (v && (scheduler_i !== i || scheduler_q !== q || scheduler_mode !== m)))
            $fatal(1, "%s: head v=%b i=%b q=%b m=%b", msg, scheduler_valid, scheduler_i, scheduler_q, scheduler_mode);
    endtask
    task automatic do_reset(); rst_n = 0; mapper_valid = 0; scheduler_ready = 0; repeat (2) @(negedge clk); rst_n = 1; #1; endtask

    initial begin
        do_reset();
        if (input_ready !== 1 || overflow !== 0 || scheduler_valid !== 0) $fatal(1, "reset state");
        $display("RESET STATE TEST PASSED");

        // 1) store one symbol (scheduler busy)
        push(1, 0, 1);
        if (input_ready !== 1) $fatal(1, "empty buffer + in-flight symbol must still be ready (0+0+1<2)");
        step(); expect_head(1, 1, 0, 1, "store");
        $display("SYMBOL STORAGE TEST PASSED");

        // 2) hold: head kept while scheduler busy; one free entry -> ready
        idle(); repeat (3) step(); expect_head(1, 1, 0, 1, "hold");
        if (input_ready !== 1) $fatal(1, "one entry free -> must be ready");
        $display("SYMBOL HOLD TEST PASSED");

        // 3) in-flight accounting: head occupied + mapper_valid -> not ready (conservative)
        push(0, 1, 0); #1;
        if (input_ready !== 0) $fatal(1, "v0 + in-flight = 2 -> must not be ready");
        step(); expect_head(1, 1, 0, 1, "second symbol must go to skid, head unchanged");
        if (overflow !== 0) $fatal(1, "no overflow with two entries");
        idle(); #1; if (input_ready !== 0) $fatal(1, "full (v0 & v1) -> not ready");
        $display("SKID ENTRY TEST PASSED");

        // 4) third symbol while full and no pop -> sticky overflow, contents unchanged
        push(1, 1, 1); step();
        if (overflow !== 1) $fatal(1, "overflow not detected");
        expect_head(1, 1, 0, 1, "head overwritten on overflow");
        idle(); step(); if (overflow !== 1) $fatal(1, "overflow must be sticky");
        $display("OVERFLOW DETECTION TEST PASSED");

        // 5) pops: skid moves to head (dropped symbol never appears), then empty
        @(negedge clk); scheduler_ready = 1; step(); expect_head(1, 0, 1, 0, "pop 1 -> skid symbol");
        step(); expect_head(0, 0, 0, 0, "pop 2 -> empty");
        idle(); #1; if (input_ready !== 1) $fatal(1, "empty -> ready");
        if (overflow !== 1) $fatal(1, "overflow sticky until reset");
        $display("SYMBOL HANDSHAKE TEST PASSED");

        // 6) push + pop in the same cycle while full: accepted, no overflow, order preserved
        do_reset();
        push(1, 0, 0); step(); push(0, 1, 1); step();            // A in head, B in skid
        @(negedge clk); mapper_valid = 1; mapper_i = 1; mapper_q = 1; mapper_mode = 0; scheduler_ready = 1;  // C + pop A
        step(); if (overflow !== 0) $fatal(1, "push+pop while full must not overflow");
        expect_head(1, 0, 1, 1, "after pop A head = B");
        @(negedge clk); mapper_valid = 0; step(); expect_head(1, 1, 1, 0, "after pop B head = C");
        step(); expect_head(0, 0, 0, 0, "after pop C empty");
        $display("SIMULTANEOUS PUSH/POP TEST PASSED");

        // 7) streaming with an always-ready scheduler: every symbol passes, never overflows
        do_reset(); scheduler_ready = 1;
        for (int k = 0; k < 16; k++) begin
            @(negedge clk); mapper_valid = 1; mapper_i = k[0]; mapper_q = k[1]; mapper_mode = k[2];
            step(); expect_head(1, k[0], k[1], k[2], "stream");
        end
        idle(); if (overflow !== 0) $fatal(1, "streaming overflow");
        $display("STREAMING TEST PASSED");
        $display("ALL RRC SYMBOL BUFFER TESTS PASSED");
        $finish;
    end
endmodule
