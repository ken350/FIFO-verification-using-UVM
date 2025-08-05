package o_to_o_seq_seq_pack;
    import uvm_pkg::*;
    import sequence_item_pack::*;
    `include "uvm_macros.svh"
    class o_v_o_seq extends uvm_sequence #(sequence_item);
        `uvm_object_utils(o_v_o_seq)
        sequence_item o_v_o;

        function new(string name = "wr_seq");
            super.new(name);
        endfunction

        task body;
            o_v_o = sequence_item :: type_id :: create("o_v_o");
            repeat(1000)begin
                start_item(o_v_o);
                o_v_o.wr_en = 0;
                o_v_o.rd_en = 0;
                o_v_o.data_in = $random;
                o_v_o.rst_n= $random;
                finish_item(o_v_o);
            end
        endtask
    endclass
endpackage