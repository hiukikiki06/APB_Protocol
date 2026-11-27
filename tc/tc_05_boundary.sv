class tc_05_boundary extends tb_apb_seq;
    `uvm_object_utils(tc_05_boundary)

    function new(string name = "tc_05_boundary");
        super.new(name);
    endfunction

    virtual task body();
        bit [ADDR_WIDTH-1:0] low_addr, high_addr;
        bit [DATA_WIDTH-1:0] low_data, high_data;
        low_addr = '0;
        high_addr = '1;
        low_data = '0;
        high_data = '1;
        apb_write(low_addr, low_data);
        apb_write(high_addr, high_data);
        apb_read(low_addr);
        apb_read(high_addr);
    endtask
endclass
