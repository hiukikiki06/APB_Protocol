class tc_07_reset_recovery extends tb_apb_seq;
    `uvm_object_utils(tc_07_reset_recovery)

    function new(string name = "tc_07_reset_recovery");
        super.new(name);
    endfunction

    virtual task body();
        bit [ADDR_WIDTH-1:0] addr;
        bit [DATA_WIDTH-1:0] data;
        addr = 'h3C;
        data = 'hA7;
        apb_write(addr, data);
        apb_reset_n();
        apb_read(addr);
        apb_write('hC3, 'h5A);
        apb_read('hC3);
    endtask
endclass
