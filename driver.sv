class driver;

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

            mbx.get(tr);

            @(posedge vif.clk);

            vif.wr_en   <= tr.wr_en;
            vif.addr    <= tr.addr;
            vif.wdata   <= tr.wdata;
            vif.gpio_in <= tr.gpio_in;

        end

    endtask

endclass