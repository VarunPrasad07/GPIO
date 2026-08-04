class scoreboard;

    mailbox #(transaction) mbx;

    bit [7:0] exp_dir;
    bit [7:0] exp_out;

    function new(mailbox #(transaction) mbx);
        this.mbx = mbx;
        exp_dir = 8'h00;
        exp_out = 8'h00;
    endfunction

    task run();

        transaction tr;

        forever begin

            mbx.get(tr);

            // Update expected model
            if (tr.wr_en) begin
             case (tr.addr)
    2'b00: exp_dir = tr.wdata;
    2'b01: exp_out = tr.wdata;
    default: ;   // No action
endcase
            end

            // Check OE
            if (tr.gpio_oe == exp_dir)
                $display("[PASS] GPIO_OE = %h", tr.gpio_oe);
            else
                $display("[FAIL] GPIO_OE Expected=%h Actual=%h",
                         exp_dir, tr.gpio_oe);

            // Check OUT
            if (tr.gpio_out == exp_out)
                $display("[PASS] GPIO_OUT = %h", tr.gpio_out);
            else
                $display("[FAIL] GPIO_OUT Expected=%h Actual=%h",
                         exp_out, tr.gpio_out);

        end

    endtask

endclass