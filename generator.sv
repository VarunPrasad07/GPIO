class generator;

    mailbox #(transaction) mbx;

    function new(mailbox #(transaction) mbx);
        this.mbx = mbx;
    endfunction

    task run();

        transaction tr;

        repeat(20) begin

            tr = new();
 void'(tr.randomize());

            mbx.put(tr);

        end

    endtask

endclass