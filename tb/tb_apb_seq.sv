//  Class: tb_apb_seq
//
class tb_apb_seq extends uvm_sequence #(tb_apb_trans);
    `uvm_object_utils(tb_apb_seq)

    //  Constructor: new
    function new(string name = "tb_apb_seq");
        super.new(name);
    endfunction: new

    //  Group: funcion 
    task send_item(
        bit                       PRESET_N,
        bit                       transfer,
        bit                       read_write,         // read : 0 - write : 1
        bit [ADDR_WIDTH - 1 : 0]  apb_write_addr,
        bit [DATA_WIDTH - 1 : 0]  apb_write_data,
        bit [ADDR_WIDTH - 1 : 0]  apb_read_addr
    );
        tb_apb_trans tr;
        tr = tb_apb_trans::type_id::create("tr");
        start_item(tr);
        tr.PRESET_N         = PRESET_N;
        tr.transfer         = transfer;
        tr.read_write       = read_write;
        tr.apb_write_addr   = apb_write_addr;
        tr.apb_write_data   = apb_write_data;
        tr.apb_read_addr    = apb_read_addr;
        finish_item(tr);
    endtask
    
    task apb_reset_n();
        send_item(0, 0, 0, '0, '0, '0);
    endtask

    task apb_read( bit [ADDR_WIDTH - 1 : 0]  apb_read_addr);
        send_item(1, 1, 0, '0, '0, apb_read_addr);
    endtask

    task apb_write( 
        bit [ADDR_WIDTH - 1 : 0]  apb_write_addr,
        bit [DATA_WIDTH - 1 : 0]  apb_write_data
    );
       send_item(1, 1, 1, apb_write_addr, apb_write_data, '0); 
    endtask
endclass: tb_apb_seq