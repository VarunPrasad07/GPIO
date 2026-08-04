interface gpio_if;

    logic clk;
    logic rst;

    logic wr_en;
    logic [1:0] addr;
    logic [7:0] wdata;

    logic [7:0] gpio_in;
    logic [7:0] gpio_out;
    logic [7:0] gpio_oe;

    logic [7:0] rdata;

endinterface