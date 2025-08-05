package scoreboard_pack;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import shared_package::*;
    import sequence_item_pack::*;
    class scorebaord extends uvm_scoreboard;
        `uvm_component_utils(scorebaord)
        uvm_analysis_export #(sequence_item) sb_export;
        uvm_tlm_analysis_fifo #(sequence_item) sb_fifo;
        sequence_item si;
        logic [FIFO_WIDTH-1:0] data_out_ref;  
        logic [FIFO_WIDTH-1:0] queue_gm[$];
        int counter_gm;

        function new(string name ="scorebaord" , uvm_component parent = null);
            super.new(name , parent);
        endfunction 

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            sb_export = new("sb_export",this);
            sb_fifo = new("sb_fifo",this);
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            sb_export.connect(sb_fifo.analysis_export);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                sb_fifo.get(si);

                if(!si.rst_n)
                    checking_reset(si);
                else 
                    check_data(si);
            end
        endtask

        task check_data(sequence_item si);

            reference_model(si);
            //checking
            if(si.data_out !== data_out_ref)begin
                `uvm_error("run_phase",$sformatf("at %0t: data_out is %0d but expected is %0d ",$time ,si.data_out ,data_out_ref));
                error_count++;
            end
            else begin
                correct_count++;
            end
            
        endtask

        //functoins for flags
        function bit full_gm;
            if(counter_gm == FIFO_DEPTH)
                return 1;
        endfunction

        function bit empty_gm;
            if(counter_gm == 0)
                return 1;            
        endfunction


        task reference_model(sequence_item si);
            begin
                if(!si.rst_n)begin
                    reset_and_delete;
                    //checking_reset;
                end
                else if (si.wr_en && counter_gm < FIFO_DEPTH) begin
		            queue_gm.push_back(si.data_in);
                end

                if(!si.rst_n)begin
                    reset_and_delete;
                    //checking_reset;
                end
                else if(si.rd_en && counter_gm != 0) begin
		            data_out_ref = queue_gm.pop_front;
                end

                if(!si.rst_n)begin
                    reset_and_delete;
                    //checking_reset;
                end
                else if	(({si.wr_en, si.rd_en} == 2'b10) && !(full_gm)) 
			        counter_gm = counter_gm + 1;
		        else if ( ({si.wr_en, si.rd_en} == 2'b01) && !(empty_gm))
			        counter_gm = counter_gm - 1;
		        else if ( ({si.wr_en, si.rd_en} == 2'b11) && empty_gm)
			        counter_gm = counter_gm + 1;
		        else if ( ({si.wr_en, si.rd_en} == 2'b11) && full_gm)
			        counter_gm = counter_gm - 1;                        
            end
        endtask

    
        task reset_and_delete;
            counter_gm = 0;
            data_out_ref = 0;
            queue_gm.delete(); // no more writing
        endtask

        task checking_reset(sequence_item si);
           reference_model(si);

            if(data_out_ref !== 0) begin
                `uvm_error("run_phase",$sformatf("at %0t: data out is %0d but expected is %0d",$time ,si.data_out ,data_out_ref));
                error_count++;
            end
            else begin        
                correct_count++;
            end
        endtask

        function void report_phase(uvm_phase phase);
            super.report_phase(phase);
            `uvm_info("report_phase",$sformatf("total successfull transaction : %0d",correct_count),UVM_MEDIUM);
            `uvm_info("report_phase",$sformatf("total failed transaction : %0d",error_count),UVM_MEDIUM);

            if(error_count == 0)
            `uvm_info("report_phase","fifo_project is ready :) ",UVM_MEDIUM);
        endfunction

    endclass 
endpackage