//  Class: tb_apb_driver
//
class tb_apb_driver extends uvm_driver #(tb_apb_trans);
    `uvm_component_utils(tb_apb_driver)
    virtual tb_apb_intf #(DATA_WIDTH, ADDR_WIDTH) vif;
    //  Constructor: new
    function new(string name = "tb_apb_driver", uvm_component parent);
        super.new(name, parent);
    endfunction: new

    function void build_phase(
        uvm_phase phase
    );
        super.build_phase(phase);
        if (!uvm_config_db#(
            virtual tb_apb_intf #(DATA_WIDTH, ADDR_WIDTH)
        )::get(
            this, 
            "", 
            "vif", 
            vif)
        ) begin
            `uvm_fatal("DRV", "Cannot get virtual interface")
        end
    endfunction

    task run_phase(uvm_phase phase);
        tb_apb_trans tr;
        forever begin
            seq_item_port.get_next_item(tr);
            @(negedge vif.PCLK);
            vif.PRESET_N        = tr.PRESET_N;
            vif.transfer        = tr.transfer;
            vif.read_write      = tr.read_write;         // read : 0 - write : 1
            vif.apb_write_addr  = tr.apb_write_addr;
            vif.apb_write_data  = tr.apb_write_data;
            vif.apb_read_addr   = tr.apb_read_addr;
            @(posedge vif.PCLK);
            if (tr.PRESET_N && tr.transfer) begin
                // IDLE -> SETUP -> ACCESS, then drop the request before the
                // access-completion edge so the master returns to IDLE.
                @(posedge vif.PCLK);
                @(negedge vif.PCLK);
                vif.transfer = 0;
                @(posedge vif.PCLK);
            end
            else begin
                vif.transfer = 0;
            end
            `uvm_info("DRV", "Send transaction to interface done", UVM_NONE)
            seq_item_port.item_done();
        end
    endtask: run_phase
    
endclass: tb_apb_driver

