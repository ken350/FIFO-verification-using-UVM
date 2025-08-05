package one_to_one_seq_seq_pack;
    import uvm_pkg::*;
    import sequence_item_pack::*;
    `include "uvm_macros.svh"
    class one_to_one_seq extends uvm_sequence #(sequence_item);
        `uvm_object_utils(one_to_one_seq)
        sequence_item one_v_1_seq;

        function new(string name = "wr_seq");
            super.new(name);
        endfunction

        task body;
            one_v_1_seq = sequence_item :: type_id :: create("one_v_1_seq");
            repeat(1000)begin
                start_item(one_v_1_seq);
                one_v_1_seq.wr_en = 1;
                one_v_1_seq.rd_en = 1;
                one_v_1_seq.data_in = 5;
                one_v_1_seq.rst_n= 1;
                finish_item(one_v_1_seq);
            end
        endtask
    endclass
endpackage
