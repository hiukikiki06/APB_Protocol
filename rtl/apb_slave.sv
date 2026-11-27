module apb_slave #(
    parameter int DATA_WIDTH = 8,
    parameter int ADDR_WIDTH = 8
) (
    // input
    input  logic                      PCLK,      // from cpu 
    input  logic                      PRESET_N,  // from cpu 
    input  logic                      PWRITE,    // master to slave - read : 0 - write : 1
    input  logic                      PSEL1,     // master to slave
    input  logic                      PENABLE,   // master to slave
    input  logic [ADDR_WIDTH - 1 : 0] PADDR,     // master to slave
    input  logic [DATA_WIDTH - 1 : 0] PWDATA,    // master to slave
    // output 
    output logic                      PREADY,    // slave to master
    output logic [DATA_WIDTH - 1 : 0] PRDATA     // slave to master
);
  logic [DATA_WIDTH - 1 : 0] mem[0 : (2**ADDR_WIDTH) - 1];
  // PREADY logic
  assign PREADY = (!PRESET_N) ? 1'b0 : (PENABLE && PSEL1);

  // read logic
  assign PRDATA = mem[PADDR];

  // write logic
  always_ff @(posedge PCLK) begin
    if (PSEL1 && PENABLE && PWRITE) begin
      mem[PADDR] <= PWDATA;
    end
  end
endmodule
