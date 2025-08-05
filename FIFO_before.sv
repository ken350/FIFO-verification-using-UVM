////////////////////////////////////////////////////////////////////////////////
// Author: Kareem Waseem
// Course: Digital Verification using SV & UVM
//
// Description: FIFO Design 
// 
////////////////////////////////////////////////////////////////////////////////
import shared_package::*;
module FIFO(FIFO_IF.DUT vif);

reg [FIFO_WIDTH-1:0] mem [FIFO_DEPTH-1:0];

reg [max_fifo_addr-1:0] wr_ptr, rd_ptr;
reg [max_fifo_addr:0] count;

always @(posedge vif.clk or negedge vif.rst_n) begin
	if (!vif.rst_n) begin
		wr_ptr <= 0;
	end
	else if (vif.wr_en && count < FIFO_DEPTH) begin
		mem[wr_ptr] <= vif.data_in;
		vif.wr_ack <= 1;
		wr_ptr <= wr_ptr + 1;
	end
	else begin 
		vif.wr_ack <= 0; 
		if (vif.full & vif.wr_en)
			vif.overflow <= 1;
		else
			vif.overflow <= 0;
	end
end

always @(posedge vif.clk or negedge vif.rst_n) begin
	if (!vif.rst_n) begin
		rd_ptr <= 0;
	end
	else if (vif.rd_en && count != 0) begin
		vif.data_out <= mem[rd_ptr];
		rd_ptr <= rd_ptr + 1;
	end
end

always @(posedge vif.clk or negedge vif.rst_n) begin
	if (!vif.rst_n) begin
		count <= 0;
	end
	else begin
		if	( ({vif.wr_en, vif.rd_en} == 2'b10) && !vif.full) 
			count <= count + 1;
		else if ( ({vif.wr_en, vif.rd_en} == 2'b01) && !vif.empty)
			count <= count - 1;
	end
end

assign vif.full = (count == FIFO_DEPTH)? 1 : 0;
assign vif.empty = (count == 0)? 1 : 0;
assign vif.underflow = (vif.empty && vif.rd_en)? 1 : 0; 
assign vif.almostfull = (count == FIFO_DEPTH-2)? 1 : 0; 
assign vif.almostempty = (count == 1)? 1 : 0;

endmodule