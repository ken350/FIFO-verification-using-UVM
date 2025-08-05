package driver_pack;
    import shared_package::*;
    import congfig_object_pack::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import sequence_item_pack::*;
    class driver extends uvm_driver #(sequence_item);
        `uvm_component_utils(driver)
        sequence_item si;
        virtual FIFO_IF fifo_if;


        function new(string name = "driver",uvm_component parent = null);
            super.new(name , parent);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                si = sequence_item :: type_id :: create("si");
                seq_item_port.get_next_item(si);

                fifo_if.data_in = si.data_in;
                fifo_if.wr_en = si.wr_en;
                fifo_if.rst_n = si.rst_n;
                fifo_if.rd_en = si.rd_en;
                ->mon;

                @(negedge fifo_if.clk);
                seq_item_port.item_done();
                `uvm_info("run_phase",si.convert2string,UVM_HIGH)
            end
        endtask
    endclass
endpackage

