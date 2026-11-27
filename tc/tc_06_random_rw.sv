class tc_06_random_rw extends tb_apb_seq;
    `uvm_object_utils(tc_06_random_rw)

    function new(string name = "tc_06_random_rw");
        super.new(name);
    endfunction

    virtual task body();
        tb_apb_trans tr;
        tr = tb_apb_trans::type_id::create("tr");
        repeat (64) begin
            if (!tr.randomize())
                `uvm_fatal("RAND", "Failed to randomize APB transaction")
            apb_write(tr.apb_write_addr, tr.apb_write_data);
            apb_read(tr.apb_write_addr);
        end
    endtask
endclass
