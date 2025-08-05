package coverage_collector;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import shared_package::*;
    import sequence_item_pack::*;

    class coverage_collector extends uvm_component;
        `uvm_component_utils(coverage_collector)
        uvm_analysis_export #(sequence_item) cv_exp;
        uvm_tlm_analysis_fifo #(sequence_item) cv_fifo;
        sequence_item si;

////////////////////////////////////////////////////////////////////////////////////////////////////////////
                                        //covergroup
///////////////////////////////////////////////////////////////////////////////////////////////////////////
        covergroup cv_gr;
            write_en_cv: coverpoint si.wr_en;
            read_en_cv : coverpoint si.rd_en;

            //outputs_coverpoints
            wr_ack_lab      : coverpoint si.wr_ack;
            overflow_lab    : coverpoint si.overflow;
            full_lab        : coverpoint si.full; 
            empty_lab       : coverpoint si.empty; 
            almostfull_lab  : coverpoint si.almostfull; 
            almostempty_lab : coverpoint si.almostempty; 
            underflow_lab   : coverpoint si.underflow; 


            //crossing coverage and final purpose
            wr_ack_flag:
            cross write_en_cv ,read_en_cv , wr_ack_lab iff (si.rst_n) {
                ignore_bins ack_writing_is_off_c1 = binsof(write_en_cv) intersect{0} && binsof(read_en_cv) intersect{0} && binsof(wr_ack_lab) intersect {1};
                ignore_bins ack_writing_is_off_c2 = binsof(write_en_cv) intersect{0} && binsof(read_en_cv) intersect{1} && binsof(wr_ack_lab) intersect {1};
            }

            overflow_flag:
            cross write_en_cv,read_en_cv , overflow_lab iff(si.rst_n) {
                ignore_bins overflow_never_reading = binsof(write_en_cv) intersect{0} && binsof(read_en_cv) intersect{1} && binsof(overflow_lab) intersect{1};
                ignore_bins o_o_no_op_no_falgs = binsof(write_en_cv) intersect{0} && binsof(read_en_cv) intersect{0} && binsof(overflow_lab) intersect{1};
            }

            full_flag:
            cross write_en_cv,read_en_cv , full_lab iff(si.rst_n) {
                ignore_bins corners_up_border_1 = binsof(write_en_cv) intersect{0} && binsof(read_en_cv) intersect{1} && binsof(full_lab) intersect{1};
                ignore_bins corners_up_border_2 = binsof(write_en_cv) intersect{1} && binsof(read_en_cv) intersect{1} && binsof(full_lab) intersect{1};
            }

            empty_flag:
            cross write_en_cv,read_en_cv , empty_lab iff(si.rst_n) {
                ignore_bins corners_down_borders_1 = binsof(write_en_cv) intersect{1} && binsof(read_en_cv) intersect{1} && binsof(empty_lab) intersect{1};
                ignore_bins corners_down_borders_2 = binsof(write_en_cv) intersect{1} && binsof(read_en_cv) intersect{0} && binsof(empty_lab) intersect{1};
            }

            almostfull_flag:
            cross write_en_cv,read_en_cv  , almostfull_lab iff(si.rst_n);

            almostempty_flag:
            cross write_en_cv ,read_en_cv , almostempty_lab iff(si.rst_n);
       

            underflow_flag:
            cross write_en_cv,read_en_cv  , underflow_lab iff(si.rst_n) {
                ignore_bins underflow_never_write = binsof(write_en_cv) intersect{1} && binsof(read_en_cv) intersect{0} && binsof(underflow_lab) intersect{1};
                ignore_bins o_o_no_op_no_falgs = binsof(write_en_cv) intersect{0} && binsof(read_en_cv) intersect{0} && binsof(underflow_lab) intersect{1};
            }

        endgroup

        function new(string name ="coverage_collector",uvm_component parent = null);
            super.new(name , parent);  
            cv_gr = new();    
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            cv_exp = new("cv_exp" , this);
            cv_fifo = new("cv_fifo" , this);
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            cv_exp.connect(cv_fifo.analysis_export);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                cv_fifo.get(si);
                cv_gr.sample();
            end
        endtask
    endclass
endpackage
        