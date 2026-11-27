//  Class: tc_01_reset_n
//
class tc_01_reset_n extends tb_apb_seq;
    `uvm_object_utils(tc_01_reset_n)

    //  Constructor: new
    function new(string name = "tc_01_reset_n");
        super.new(name);
    endfunction: new
    
    virtual task body();
        apb_write(8'hB4, 8'hA5);
        apb_reset_n();
        apb_write(8'hB6, 8'hA2);
    endtask
endclass: tc_01_reset_n
