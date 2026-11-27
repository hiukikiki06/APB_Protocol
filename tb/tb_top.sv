`timescale 1ns/1ps

module tb_top;
    import uvm_pkg::*;
    import tb_apb_pkg::*;
    import tc_apb_pkg::*;
    parameter int DATA_WIDTH = 8;
    parameter int ADDR_WIDTH = 8;
    bit PCLK; 
    tb_apb_intf #(DATA_WIDTH, ADDR_WIDTH) vif (PCLK);
    // DUT
    top #(
        .DATA_WIDTH (DATA_WIDTH),
        .ADDR_WIDTH (ADDR_WIDTH)
    ) dut (
        .PCLK              (vif.PCLK),
        .PRESET_N          (vif.PRESET_N),
        .transfer          (vif.transfer),
        .read_write        (vif.read_write),
        .apb_write_addr    (vif.apb_write_addr),
        .apb_write_data    (vif.apb_write_data),
        .apb_read_addr     (vif.apb_read_addr),
        .apb_read_data_out (vif.apb_read_data_out),
        .PWRITE            (vif.PWRITE),
        .PSEL1             (vif.PSEL1),
        .PENABLE           (vif.PENABLE),
        .PREADY            (vif.PREADY),
        .PADDR             (vif.PADDR),
        .PWDATA            (vif.PWDATA),
        .PRDATA            (vif.PRDATA)
    );
     
    initial PCLK = 0;
    always #5 PCLK = ~PCLK;

    initial begin
        vif.PRESET_N        = 0;
        vif.transfer        = 0;
        vif.read_write      = 0;
        vif.apb_write_addr  = '0;
        vif.apb_write_data  = '0;
        vif.apb_read_addr   = '0;
        uvm_config_db#(
            virtual tb_apb_intf #(DATA_WIDTH, ADDR_WIDTH)
            )::set(
                null, 
                "*", 
                "vif", 
                vif
        );
        run_test("tc_apb_test");
    end
    
endmodule

