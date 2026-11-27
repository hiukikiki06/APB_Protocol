package tb_apb_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    parameter int DATA_WIDTH = 8;
    parameter int ADDR_WIDTH = 8;
    parameter int DEPTH = 8;

    `include "tb_apb_trans.sv"
    `include "tb_apb_seq.sv"
    `include "tb_apb_seqr.sv"
    `include "tb_apb_driver.sv"
    `include "tb_apb_monitor.sv"
    `include "tb_apb_sco.sv"
    `include "tb_apb_env.sv"
endpackage : tb_apb_pkg
