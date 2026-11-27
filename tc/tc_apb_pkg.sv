package tc_apb_pkg;
    import uvm_pkg::*;
    import tb_apb_pkg::*;
    `include "uvm_macros.svh"

    `include "tc_01_reset_n.sv"
    `include "tc_02_write_normal.sv"
    `include "tc_03_read_normal.sv"
    `include "tc_04_back_to_back.sv"
    `include "tc_05_boundary.sv"
    `include "tc_06_random_rw.sv"
    `include "tc_07_reset_recovery.sv"
    `include "tc_08_idle.sv"
    `include "tc_apb_test.sv"
endpackage : tc_apb_pkg
