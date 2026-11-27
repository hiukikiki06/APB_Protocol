module apb_master
#(
    parameter int DATA_WIDTH = 8,
    parameter int ADDR_WIDTH = 8
)
(
    // input
    input logic                       PCLK,               // cpu to master
    input logic                       PRESET_N,           // cpu to master
    input logic                       transfer,           // cpu to master
    input logic                       read_write,         // cpu to master - read : 0 - write : 1
    input logic [ADDR_WIDTH - 1 : 0]  apb_write_addr,     // cpu to master
    input logic [DATA_WIDTH - 1 : 0]  apb_write_data,     // cpu to master
    input logic [ADDR_WIDTH - 1 : 0]  apb_read_addr,      // cpu to master
    input logic                       PREADY,             // slave to master
    input logic [DATA_WIDTH - 1 : 0]  PRDATA,             // slave to master

    // output
    output logic                      PWRITE,             // master to slave - read : 0 - write : 1
    output logic                      PSEL1,              // master to slave
    output logic                      PENABLE,            // master to slave
    output logic [ADDR_WIDTH - 1 : 0] PADDR,              // master to slave
    output logic [DATA_WIDTH - 1 : 0] PWDATA,            // master to slave
    output logic [DATA_WIDTH - 1 : 0] apb_read_data_out   // master to cpu
);
    // state
    localparam [1:0] IDLE   = 2'b00;
    localparam [1:0] SET_UP = 2'b01;
    localparam [1:0] ACCESS = 2'b10;
    
    logic [1:0] current_state, next_state;

    // thanh ghi trang thai
    always_ff @(posedge PCLK or negedge PRESET_N) begin
        if (!PRESET_N) begin
            current_state <= IDLE;
        end
        else begin
            current_state <= next_state;
        end
    end

    // mach tao trang thai ke tiep
    always_comb begin
        // Default: giu nguyen trang thai hien tai
        next_state = current_state;

        case (current_state)
            IDLE: begin
                if (transfer)
                    next_state = SET_UP;
            end

            SET_UP: begin
                next_state = ACCESS;
            end

            ACCESS: begin
                if (!PREADY) begin
                    next_state = ACCESS;       // wait state
                end
                else if (PREADY && transfer) begin
                    next_state = SET_UP;       // back-to-back transfer
                end
                else begin
                    next_state = IDLE;         // PREADY && !transfer
                end
            end

            default: begin
                next_state = IDLE;
            end
        endcase
    end

    // output logic
    always_comb begin
        PWRITE  = 1'b0;      
        PSEL1   = 1'b0;  
        PENABLE = 1'b0;
        PADDR   = '0;
        PWDATA  = '0;
        
        case (current_state)
            IDLE: begin
                
            end
            SET_UP: begin
                PWRITE = read_write;
                PSEL1 = 1;
                PENABLE = 0;
                // write_transfer
                if (PWRITE) begin
                    PWDATA = apb_write_data;
                    PADDR  = apb_write_addr;
                end
                // read_transfer
                else begin
                    PADDR = apb_read_addr;
                end
            end
            ACCESS: begin
                PWRITE  = read_write;
                PSEL1   = 1;
                PENABLE = 1;
                // read_transfer
                if (!PWRITE) begin
                    PADDR = apb_read_addr;
                end
                // write_transfer
                else begin
                    PWDATA = apb_write_data;
                    PADDR  = apb_write_addr;
                end
            end
        endcase
    end

    // READ DATA REGISTER
    always_ff @( posedge PCLK or negedge PRESET_N) begin 
        if (!PRESET_N) begin
            apb_read_data_out <= 0;
        end
        else if (current_state == ACCESS && PREADY) begin
            if (!read_write)
                apb_read_data_out <= PRDATA;
        end
    end
endmodule


