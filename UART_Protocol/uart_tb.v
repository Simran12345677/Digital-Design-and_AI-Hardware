`timescale 1ns/1ps

// 1. Interface: saare signals ek jagah
interface uart_if(input logic clk);
    logic       rst, wr_en, rdy_clr, rdy, busy;
    logic [7:0] data_in, data_out;
endinterface

// 2. Class: ek random byte
class packet;
    rand bit [7:0] data;
endclass

module uart_tb_easy;
    logic clk = 0;
    always #5 clk = ~clk;              // 100 MHz

    uart_if vif(clk);

    uart_top dut(.clk(clk), .rst(vif.rst), .data_in(vif.data_in),
                 .wr_en(vif.wr_en), .rdy_clr(vif.rdy_clr), .rdy(vif.rdy),
                 .busy(vif.busy), .data_out(vif.data_out));

    int pass_cnt = 0, fail_cnt = 0;

    // 3. Task: byte bhejo, receive karo, compare karo
    task send_and_check(input bit [7:0] d);
        @(negedge clk);
        vif.data_in = d;
        vif.wr_en   = 1;
        @(negedge clk);
        vif.wr_en   = 0;

        wait (!vif.busy);
        wait (vif.rdy);

        if (vif.data_out === d) pass_cnt++;
        else begin
            fail_cnt++;
            $display("FAIL: sent %h, got %h", d, vif.data_out);
        end

        @(negedge clk) vif.rdy_clr = 1;
        @(negedge clk) vif.rdy_clr = 0;
    endtask

    // 4. Test: pehle corner cases, phir random
    initial begin
        packet p = new();

        vif.wr_en = 0; vif.rdy_clr = 0; vif.data_in = 0;
        vif.rst = 1;
        repeat (2) @(negedge clk);
        vif.rst = 0;

        send_and_check(8'h00);
        send_and_check(8'hFF);
        send_and_check(8'h41);
        send_and_check(8'h55);

        repeat (20) begin
            if (!p.randomize()) $fatal(1, "randomize failed");
            send_and_check(p.data);
        end

        $display("==== %0d PASS, %0d FAIL ====", pass_cnt, fail_cnt);
        $finish;
    end
endmodule
