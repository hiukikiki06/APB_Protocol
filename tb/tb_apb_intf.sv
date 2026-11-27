interface tb_apb_intf
#(parameter int DATA_WIDTH = 8, parameter int ADDR_WIDTH = 8) 
(input logic PCLK);
    logic                       PRESET_N;
    logic                       transfer;
    logic                       read_write;         // read : 0 - write : 1
    logic [ADDR_WIDTH - 1 : 0]  apb_write_addr;
    logic [DATA_WIDTH - 1 : 0]  apb_write_data;
    logic [ADDR_WIDTH - 1 : 0]  apb_read_addr;
    logic [DATA_WIDTH - 1 : 0]  apb_read_data_out;
    logic                       PWRITE;
    logic                       PSEL1;
    logic                       PENABLE;
    logic                       PREADY;
    logic [ADDR_WIDTH - 1 : 0]  PADDR;
    logic [DATA_WIDTH - 1 : 0]  PWDATA;
    logic [DATA_WIDTH - 1 : 0]  PRDATA;
endinterface // 
