//  Class: tb_apb_seqr
//
class tb_apb_seqr extends uvm_sequencer #(tb_apb_trans);
    `uvm_component_utils(tb_apb_seqr)

    //  Constructor: new
    function new(string name = "tb_apb_seqr", uvm_component parent);
        super.new(name, parent);
    endfunction: new

    
endclass: tb_apb_seqr
