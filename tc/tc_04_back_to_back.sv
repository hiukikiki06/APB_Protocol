class tc_04_back_to_back extends tb_apb_seq;
    `uvm_object_utils(tc_04_back_to_back)

    function new(string name = "tc_04_back_to_back");
        super.new(name);
    endfunction

    virtual task body();
        int unsigned i;
        bit [ADDR_WIDTH-1:0] addr;
        bit [DATA_WIDTH-1:0] data;
        for (i = 0; i < 16; i++) begin
            addr = i;
            data = (i * 13) ^ 'h5A;
            apb_write(addr, data);
            apb_read(addr);
        end
    endtask
endclass
