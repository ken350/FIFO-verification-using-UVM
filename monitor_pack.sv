package monitor_pack;
    import shared_package::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import sequence_item_pack::*;
    class monitor extends uvm_monitor;
        `uvm_component_utils(monitor)
        virtual FIFO_IF fifo_if;
        sequence_item si;
        uvm_analysis_port #(sequence_item) mon_p;
        

        function new(string name ="monitor",uvm_component parent = null);
            super.new(name , parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            mon_p =new("mon_p",this);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                si = sequence_item :: type_id :: create("si");
                @(mon);
                @(negedge fifo_if.clk);

                si.clk = fifo_if.clk;
                si.rst_n = fifo_if.rst_n;
                si.data_in = fifo_if.data_in;
                si.wr_en = fifo_if.wr_en;
                si.rd_en = fifo_if.rd_en;

                si.full = fifo_if.full;
                si.empty = fifo_if.empty;
                si.almostfull = fifo_if.almostfull;
                si.almostempty = fifo_if.almostempty;
                si.data_out = fifo_if.data_out;
                si.overflow = fifo_if.overflow;
                si.underflow = fifo_if.underflow;
                si.wr_ack = fifo_if.wr_ack;
                
                mon_p.write(si);
                `uvm_info("run_phase",si.convert2string,UVM_HIGH)
            end
        endtask
    endclass
endpackage