import shared_package::*;

interface FIFO_IF(clk);

    input clk;
    logic rst_n;

    logic [FIFO_WIDTH-1:0] data_in;
    logic wr_en; 
    logic rd_en;
    logic [FIFO_WIDTH-1:0] data_out;  
    logic wr_ack; 
    logic overflow;
    logic full; 
    logic empty; 
    logic almostfull; 
    logic almostempty; 
    logic underflow;

    modport DUT (
    input data_in, clk, rst_n, wr_en, rd_en, 
    output data_out, wr_ack, overflow, full, empty, almostempty, almostfull, underflow
    );

endinterface