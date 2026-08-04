class monitor;

    virtual gpio_if vif;
    mailbox #(transaction) mbx;

    function new(virtual gpio_if vif,
                 mailbox #(transaction) mbx);

        this.vif = vif;
        this.mbx = mbx;

    endfunction

    task run();

        transaction tr;

        forever begin

            @(posedge vif.clk);

            tr = new();

            tr.addr     = vif.addr;
            tr.wdata    = vif.wdata;
            tr.gpio_in  = vif.gpio_in;

            tr.gpio_out = vif.gpio_out;
            tr.gpio_oe  = vif.gpio_oe;
            tr.rdata    = vif.rdata;

            mbx.put(tr);

        end

    endtask

endclass