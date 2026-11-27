class tc_08_idle extends tb_apb_seq;
    `uvm_object_utils(tc_08_idle)

    function new(string name = "tc_08_idle");
        super.new(name);
    endfunction

    virtual task body();
        apb_write('h21, 'hD6);
        send_item(1, 0, 0, '0, '0, '0);
        apb_read('h21);
        send_item(1, 0, 0, '0, '0, '0);
    endtask
endclass
