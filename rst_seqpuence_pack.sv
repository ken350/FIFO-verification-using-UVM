package rst_seqpuence_pack;
    import uvm_pkg::*;
    import sequence_item_pack::*;
    `include "uvm_macros.svh"
    class rst_sequence extends uvm_sequence #(sequence_item);
        `uvm_object_utils(rst_sequence)
        sequence_item si_rst;

        function new(string name ="rst_sequence");
            super.new(name);
        endfunction

        task body;
            si_rst = sequence_item :: type_id :: create("si_rst");

            start_item(si_rst);
            si_rst.rst_n = 0;
            finish_item(si_rst);

            start_item(si_rst);
            si_rst.rst_n = 1;
            finish_item(si_rst);

            start_item(si_rst);
            si_rst.rst_n = 0;
            finish_item(si_rst);

            start_item(si_rst);
            si_rst.rst_n = 1;
            finish_item(si_rst);
        endtask
    endclass
endpackage