//  Class: tb_apb_monitor
//
class tb_apb_monitor extends uvm_monitor;
    `uvm_component_utils(tb_apb_monitor)
    virtual tb_apb_intf #(DATA_WIDTH, ADDR_WIDTH) vif;
    uvm_analysis_port #(tb_apb_trans) ap;
    function new(string name = "tb_apb_monitor", uvm_component parent);
        super.new(name, parent);
        ap = new("ap", this);
    endfunction: new

    function void build_phase(uvm_phase phase);
        /*  note: Do not call super.build_phase() from any class that is extended from an UVM base class!  */
        /*  For more information see UVM Cookbook v1800.2 p.503  */
        super.build_phase(phase);
        if (!uvm_config_db#(
            virtual tb_apb_intf #(DATA_WIDTH, ADDR_WIDTH)
        )::get(
            this, 
            "", 
            "vif", 
            vif)
        ) begin
            `uvm_fatal("MON", "Cannot get virtual interface")
        end

    endfunction: build_phase

    task run_phase(
        uvm_phase phase
    );
        tb_apb_trans tr;
        bit reset_seen = 0;
        forever begin
            @(posedge vif.PCLK);
            if (!vif.PRESET_N) begin
                if (!reset_seen) begin
                    tr = tb_apb_trans::type_id::create("reset_tr");
                    tr.PRESET_N = 0;
                    tr.transfer = 0;
                    ap.write(tr);
                    reset_seen = 1;
                end
            end
            else begin
                reset_seen = 0;
            end

            if (vif.PRESET_N && vif.PSEL1 && vif.PENABLE && vif.PREADY) begin
                tr = tb_apb_trans::type_id::create("tr");
                tr.PRESET_N          = 1;
                tr.transfer          = 1;
                tr.read_write        = vif.PWRITE;
                tr.apb_write_addr    = vif.PADDR;
                tr.apb_write_data    = vif.PWDATA;
                tr.apb_read_addr     = vif.PADDR;
                #1ns; // sample registered read data after the access edge
                tr.apb_read_data_out = vif.apb_read_data_out;
                ap.write(tr);
            end
        end
    endtask
endclass: tb_apb_monitor
