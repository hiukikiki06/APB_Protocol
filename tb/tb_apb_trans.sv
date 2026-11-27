//  Class: tb_apb_trans
//
class tb_apb_trans extends uvm_sequence_item;
    `uvm_object_utils(tb_apb_trans)
    bit                       PRESET_N;
    bit                       transfer;
    bit                       read_write;         // read : 0 - write : 1
    randc bit [ADDR_WIDTH - 1 : 0]  apb_write_addr;
    randc bit [DATA_WIDTH - 1 : 0]  apb_write_data;
    randc bit [ADDR_WIDTH - 1 : 0]  apb_read_addr;
    bit [DATA_WIDTH - 1 : 0]  apb_read_data_out;
    //  Constructor: new
    function new(string name = "tb_apb_trans");
        super.new(name);
    endfunction: new
    
endclass: tb_apb_trans
