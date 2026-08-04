class environment;

    generator gen;
    driver drv;
    monitor mon;
    scoreboard sb;

    mailbox #(transaction) gd;
    mailbox #(transaction) ms;

    function new(virtual gpio_if vif);

        gd = new();
        ms = new();

        gen = new(gd);
        drv = new(vif,gd);
        mon = new(vif,ms);
        sb  = new(ms);

    endfunction

    task run();

        fork

            gen.run();
            drv.run();
            mon.run();
            sb.run();

        join

    endtask

endclass