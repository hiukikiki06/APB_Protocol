//  Class: tc_apb_test
//
class tc_apb_test extends uvm_test;
    `uvm_component_utils(tc_apb_test)

    tb_apb_env env;

    function new(string name = "tc_apb_test", uvm_component parent);
        super.new(name, parent);
    endfunction: new

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = tb_apb_env::type_id::create("env", this);
    endfunction: build_phase
    
    task run_phase(uvm_phase phase);
        string seq_name;
        phase.raise_objection(this);
        if (!$value$plusargs("SEQ=%s", seq_name)) begin
            seq_name = "tc_01";
        end
        case (seq_name)
            "tc_all" : begin
                run_all();
            end
            "tc_01" : begin
                tc_01_reset_n tc_01;
                tc_01 = tc_01_reset_n::type_id::create("tc_01");
                `uvm_info("TC", "TC_01_rst_n starting.....", UVM_NONE)
                tc_01.start(env.seqr);
            end
            "tc_02" : begin
                tc_02_write_normal tc_02;
                tc_02 = tc_02_write_normal::type_id::create("tc_02");
                `uvm_info("TC", "TC_02_write_normal starting.....", UVM_NONE)
                tc_02.start(env.seqr);
            end
            "tc_03" : begin
                tc_03_read_normal tc_03;
                tc_03 = tc_03_read_normal::type_id::create("tc_03");
                `uvm_info("TC", "TC_03_read_normal starting.....", UVM_NONE)
                tc_03.start(env.seqr);
            end
            "tc_04" : begin
                tc_04_back_to_back seq;
                seq = tc_04_back_to_back::type_id::create("tc_04");
                seq.start(env.seqr);
            end
            "tc_05" : begin
                tc_05_boundary seq;
                seq = tc_05_boundary::type_id::create("tc_05");
                seq.start(env.seqr);
            end
            "tc_06" : begin
                tc_06_random_rw seq;
                seq = tc_06_random_rw::type_id::create("tc_06");
                seq.start(env.seqr);
            end
            "tc_07" : begin
                tc_07_reset_recovery seq;
                seq = tc_07_reset_recovery::type_id::create("tc_07");
                seq.start(env.seqr);
            end
            "tc_08" : begin
                tc_08_idle seq;
                seq = tc_08_idle::type_id::create("tc_08");
                seq.start(env.seqr);
            end
            default : `uvm_fatal("TEST", $sformatf("SEQ không hỗ trợ : %s", seq_name))
        endcase
        #1ns;
        phase.drop_objection(this);
    endtask: run_phase

    task run_all();
        tc_01_reset_n tc_01;
        tc_02_write_normal tc_02;
        tc_03_read_normal tc_03;
        tc_04_back_to_back tc_04;
        tc_05_boundary tc_05;
        tc_06_random_rw tc_06;
        tc_07_reset_recovery tc_07;
        tc_08_idle tc_08;
        tc_01 = tc_01_reset_n::type_id::create("tc_01");
        tc_02 = tc_02_write_normal::type_id::create("tc_02");
        tc_03 = tc_03_read_normal::type_id::create("tc_03");
        tc_04 = tc_04_back_to_back::type_id::create("tc_04");
        tc_05 = tc_05_boundary::type_id::create("tc_05");
        tc_06 = tc_06_random_rw::type_id::create("tc_06");
        tc_07 = tc_07_reset_recovery::type_id::create("tc_07");
        tc_08 = tc_08_idle::type_id::create("tc_08");
        `uvm_info("TC", "TC_01_rst_n starting.....", UVM_NONE)
        tc_01.start(env.seqr);
        `uvm_info("TC", "TC_02_write_normal starting.....", UVM_NONE)
        tc_02.start(env.seqr);
        `uvm_info("TC", "TC_03_read_normal starting.....", UVM_NONE)
        tc_03.start(env.seqr);
        tc_04.start(env.seqr);
        tc_05.start(env.seqr);
        tc_06.start(env.seqr);
        tc_07.start(env.seqr);
        tc_08.start(env.seqr);
    endtask
endclass: tc_apb_test
