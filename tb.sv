`timescale 1ns/1ps

module tb;

    gpio_if vif();

    // DUT
    gpio8 dut (
        .clk(vif.clk),
        .rst(vif.rst),
        .wr_en(vif.wr_en),
        .addr(vif.addr),
        .wdata(vif.wdata),
        .gpio_in(vif.gpio_in),
        .gpio_out(vif.gpio_out),
        .gpio_oe(vif.gpio_oe),
        .rdata(vif.rdata)
    );

    environment env;

    // Clock Generation
    initial begin
        vif.clk = 0;
        forever #5 vif.clk = ~vif.clk;
    end

    // Waveform Dump
    initial begin
        $dumpfile("gpio8.vcd");
        $dumpvars(0, tb);
    end

    // Reset and Test
    initial begin
        vif.rst = 1;
        vif.wr_en = 0;
        vif.addr = 0;
        vif.wdata = 0;
        vif.gpio_in = 0;

        #20;
        vif.rst = 0;

        env = new(vif);
        fork
            env.run();
        join_none

        #500;
        $finish;
    end

endmodule