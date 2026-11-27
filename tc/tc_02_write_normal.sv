//  Class: tc_02_write_normal
//
class tc_02_write_normal extends tb_apb_seq;
    `uvm_object_utils(tc_02_write_normal)
    function new(string name = "tc_02_write_normal");
        super.new(name);
    endfunction: new

    virtual task body();
        tb_apb_trans tr;
        tr = tb_apb_trans::type_id::create("tr");
        repeat(2**ADDR_WIDTH) begin
            if (!tr.randomize())
                `uvm_fatal("RAND", "Failed to randomize APB write")
            apb_write(tr.apb_write_addr, tr.apb_write_data);
        end     
    endtask
endclass: tc_02_write_normal

