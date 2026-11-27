//  Class: tb_apb_sco
//
class tb_apb_sco extends uvm_scoreboard;
    `uvm_component_utils(tb_apb_sco)

    // Analysis imp port - nhan transaction tu monitor
    uvm_analysis_imp #(
        tb_apb_trans, 
        tb_apb_sco
    ) ae;

    // Reference model
    bit [DATA_WIDTH - 1 : 0] ref_mem [int];

    // Counters
    int num_writes;
    int num_reads;
    int num_reset_n;
    int num_matches;
    int num_mismatches;

    //  Constructor: new
    function new(string name = "tb_apb_sco", uvm_component parent);
        super.new(name, parent);
        ae = new("ae", this);
    endfunction: new

    //  Write function 
    function void write(
        tb_apb_trans tr
    );
        // PRESET_N or !trans
        `uvm_info("SCO", "SCO has gotten transaction", UVM_NONE)
        if (!tr.PRESET_N) begin
            `uvm_info("SCO", "Reset observed", UVM_MEDIUM)
            num_reset_n++;
        end
        else if (!tr.transfer) begin
            // Idle cycles are not bus transactions.
        end
        else begin
            // Write
            if (tr.read_write) begin
                ref_mem[tr.apb_write_addr] = tr.apb_write_data;
                num_writes ++;
                `uvm_info("SCO", $sformatf("Write Transfer waddr= 0x%h w_data = 0x%h", tr.apb_write_addr, tr.apb_write_data), UVM_NONE)
            end
            // Read
            else begin
                bit [DATA_WIDTH - 1 : 0] expected_rdata;
                num_reads++;
                if (ref_mem.exists(tr.apb_read_addr)) begin
                    expected_rdata = ref_mem[tr.apb_read_addr];
                    if (expected_rdata == tr.apb_read_data_out) begin
                        `uvm_info("SCO", $sformatf("READ PASS raddr = 0x%h r_data = 0x%h",tr.apb_read_addr, tr.apb_read_data_out), UVM_NONE)
                        num_matches++;
                    end
                    else begin
                        `uvm_error("SCO", $sformatf("READ FAIL raddr = 0x%h r_data/expected_rdata = 0x%h/0x%h", tr.apb_read_addr, tr.apb_read_data_out, expected_rdata))
                        num_mismatches++;
                    end
                end
                else begin
                    // địa chỉ chưa được ghi giá trị không xác định
                    `uvm_error("SCO", $sformatf("READ FAIL from uninitialize address raddr = 0x%h r_data = 0x%h", tr.apb_read_addr, tr.apb_read_data_out))
                    num_mismatches++;  
                end
            end
        end
    endfunction

    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info("SCO", "================================", UVM_NONE)
        `uvm_info("SCO", "     APB SCOREBOARD SUMMARY     ", UVM_NONE)
        `uvm_info("SCO", "================================", UVM_NONE)
        `uvm_info("SCO", $sformatf("TOTAL RESET_N TRANSFER      : %d", num_reset_n), UVM_NONE)
        `uvm_info("SCO", $sformatf("TOTAL WRITE TRANSFER        : %d", num_writes), UVM_NONE)
        `uvm_info("SCO", $sformatf("TOTAL READ TRANSFER         : %d", num_reads), UVM_NONE)
        `uvm_info("SCO", $sformatf("TOTAL READ MATCHES          : %d", num_matches), UVM_NONE)
        `uvm_info("SCO", $sformatf("TOTAL READ MISMATCHES       : %d", num_mismatches), UVM_NONE)
        `uvm_info("SCO", "================================", UVM_NONE)
        if (num_mismatches == 0 && num_matches == num_reads) begin
            `uvm_info("SCO", "=========TEST PASS=========", UVM_NONE)
        end
        else begin
            `uvm_error("SCO", $sformatf("TEST FAIL: reads=%0d matches=%0d mismatches=%0d", num_reads, num_matches, num_mismatches))
        end
    endfunction: report_phase
    
endclass: tb_apb_sco

