module top #(
    parameter int DATA_WIDTH = 8,
    parameter int ADDR_WIDTH = 8
) (
    // CPU interface
    input  logic                      PCLK,
    input  logic                      PRESET_N,
    input  logic                      transfer,
    input  logic                      read_write,        // read : 0 - write : 1
    input  logic [ADDR_WIDTH - 1 : 0] apb_write_addr,
    input  logic [DATA_WIDTH - 1 : 0] apb_write_data,
    input  logic [ADDR_WIDTH - 1 : 0] apb_read_addr,
    output logic [DATA_WIDTH - 1 : 0] apb_read_data_out,
    output logic                      PWRITE,
    output logic                      PSEL1,
    output logic                      PENABLE,
    output logic                      PREADY,
    output logic [ADDR_WIDTH - 1 : 0] PADDR,
    output logic [DATA_WIDTH - 1 : 0] PWDATA,
    output logic [DATA_WIDTH - 1 : 0] PRDATA
);

  // Internal wires: master <-> slave
  // APB Master
  apb_master #(
      .DATA_WIDTH(DATA_WIDTH),
      .ADDR_WIDTH(ADDR_WIDTH)
  ) u_apb_master (
      .PCLK             (PCLK),
      .PRESET_N         (PRESET_N),
      .transfer         (transfer),
      .read_write       (read_write),
      .apb_write_addr   (apb_write_addr),
      .apb_write_data   (apb_write_data),
      .apb_read_addr    (apb_read_addr),
      .PREADY           (PREADY),
      .PRDATA           (PRDATA),
      .PWRITE           (PWRITE),
      .PSEL1            (PSEL1),
      .PENABLE          (PENABLE),
      .PADDR            (PADDR),
      .PWDATA           (PWDATA),
      .apb_read_data_out(apb_read_data_out)
  );

  // APB Slave
  apb_slave #(
      .DATA_WIDTH(DATA_WIDTH),
      .ADDR_WIDTH(ADDR_WIDTH)
  ) u_apb_slave (
      .PCLK    (PCLK),
      .PRESET_N(PRESET_N),
      .PWRITE  (PWRITE),
      .PSEL1   (PSEL1),
      .PENABLE (PENABLE),
      .PADDR   (PADDR),
      .PWDATA  (PWDATA),
      .PREADY  (PREADY),
      .PRDATA  (PRDATA)
  );
endmodule

