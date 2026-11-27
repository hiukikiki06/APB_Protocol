//  Class: tb_apb_env
//
class tb_apb_env extends uvm_env;
    `uvm_component_utils(tb_apb_env)

    tb_apb_seqr seqr;
    tb_apb_driver drv;
    tb_apb_monitor mon;
    tb_apb_sco sco;


    //  Constructor: new
    function new(string name = "tb_apb_env", uvm_component parent);
        super.new(name, parent);
    endfunction: new

    function void build_phase(
        uvm_phase phase
    );
        super.build_phase(phase);
        seqr = tb_apb_seqr::type_id::create("seqr", this);
        drv = tb_apb_driver::type_id::create("drv", this);
        mon = tb_apb_monitor::type_id::create("mon", this);
        sco = tb_apb_sco::type_id::create("sco", this);
    endfunction
    
    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        // seq -> drv
        drv.seq_item_port.connect(seqr.seq_item_export);
        // mon -> sco
        mon.ap.connect(sco.ae);
    endfunction : connect_phase
endclass: tb_apb_env
