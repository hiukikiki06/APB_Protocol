//  Class: tc_03_read_normal
//
class tc_03_read_normal extends tb_apb_seq;
    `uvm_object_utils(tc_03_read_normal)

    //  Constructor: new
    function new(string name = "tc_03_read_normal");
        super.new(name);
    endfunction: new

    virtual task body();
        int unsigned addr;
        bit [DATA_WIDTH-1:0] data;
        // Initialize every location before checking reads; the slave RAM has
        // no reset value and intentionally retains contents through reset.
        for (addr = 0; addr < (1 << ADDR_WIDTH); addr++) begin
            data = (addr ^ (addr >> 1) ^ 'hA5);
            apb_write(addr[ADDR_WIDTH-1:0], data);
        end
        for (addr = 0; addr < (1 << ADDR_WIDTH); addr++) begin
            apb_read(addr[ADDR_WIDTH-1:0]);
        end
    endtask
endclass: tc_03_read_normal


