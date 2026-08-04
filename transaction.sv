class transaction;

    rand bit wr_en;
    rand bit [1:0] addr;
    rand bit [7:0] wdata;
    rand bit [7:0] gpio_in;

    bit [7:0] gpio_out;
    bit [7:0] gpio_oe;
    bit [7:0] rdata;

endclass