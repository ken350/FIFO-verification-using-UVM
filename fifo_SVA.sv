import shared_package::*;

module FIFO_SVA(FIFO_IF.DUT fifo_if);

    always_comb begin  
		if(!fifo_if.rst_n)begin
			L1: assert final (count == 0);
			C1:	cover final (count == 0);

			L2: assert final (rd_ptr == 0);
			C2:	cover final (rd_ptr == 0);

			L3: assert final (wr_ptr == 0);
			C3:	cover final (wr_ptr == 0);
		end
		else begin
			if(count == 0)begin
				empty_detector: assert (fifo_if.empty);
				cover_empty   : cover (fifo_if.empty);
			end

			if(count == FIFO_DEPTH)begin
				full_detector: assert (fifo_if.full);
				cover_full   : cover (fifo_if.full);
			end

			if(count == FIFO_DEPTH-1)begin
				almostfull_assertion: assert (fifo_if.almostfull);
				almostfull_cover    : cover  (fifo_if.almostfull);
			end

			if(count == 1)begin
				almostempty_assertion: assert (fifo_if.almostempty);
				almostempty_cover    : cover (fifo_if.almostempty);
			end

		end		
	end

	property acknowledgment;
		@(posedge fifo_if.clk) disable iff (!fifo_if.rst_n) (fifo_if.wr_en && !fifo_if.full) |=> fifo_if.wr_ack; 
	endproperty

	property overflow_detector;
		@(posedge fifo_if.clk) disable iff (!fifo_if.rst_n) (fifo_if.wr_en && fifo_if.full) |=> fifo_if.overflow;
	endproperty 
	
	property underflow_detector;
		@(posedge fifo_if.clk) disable iff (!fifo_if.rst_n) (fifo_if.rd_en && fifo_if.empty) |=> fifo_if.underflow;
	endproperty

	sequence seq1;
		(fifo_if.rd_en && !fifo_if.wr_en && !fifo_if.empty);
	endsequence

	sequence seq2;
		(!fifo_if.rd_en && fifo_if.wr_en && !fifo_if.full);
	endsequence

	sequence threshold_1;
		(fifo_if.rd_en && fifo_if.wr_en && fifo_if.full);
	endsequence

	sequence threshold_2;
		(fifo_if.rd_en && fifo_if.wr_en && fifo_if.empty);
	endsequence

	property pointer_wraparound_rd;
		@(posedge fifo_if.clk) disable iff (!fifo_if.rst_n) seq1 |=> (count == $past(count) - 1'b1);
	endproperty

	property pointer_wraparound_wr_c2;
		@(posedge fifo_if.clk) disable iff (!fifo_if.rst_n) seq2 |=> (wr_ptr == $past(wr_ptr) + 1'b1);
	endproperty

	property pointer_wraparound_rd_c2;
		@(posedge fifo_if.clk) disable iff (!fifo_if.rst_n) threshold_1 |=> (rd_ptr == $past(rd_ptr) + 1'b1);
	endproperty

	property pointer_wraparound_wr_c1;
		@(posedge fifo_if.clk) disable iff (!fifo_if.rst_n) threshold_2 |=> (count == $past(count) + 1'b1);
	endproperty

	assert property (acknowledgment);
	assert property (overflow_detector);
	assert property (underflow_detector);
	assert property (pointer_wraparound_rd);
	assert property (pointer_wraparound_rd_c2);
	assert property (pointer_wraparound_wr_c1);
	assert property (pointer_wraparound_wr_c2);

	cover property (acknowledgment);
	cover property (overflow_detector);
	cover property (underflow_detector);
	cover property (pointer_wraparound_rd);
	cover property (pointer_wraparound_rd_c2);
	cover property (pointer_wraparound_wr_c1);
	cover property (pointer_wraparound_wr_c2);

endmodule