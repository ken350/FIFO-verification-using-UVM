package read_only_seq_pack;
    import uvm_pkg::*;
    import sequence_item_pack::*;
    `include "uvm_macros.svh"
    class rd_seq extends uvm_sequence #(sequence_item);
        `uvm_object_utils(rd_seq)
        sequence_item rsi;

        function new(string name = "rd_seq");
            super.new(name);
        endfunction

        task body;
            rsi = sequence_item :: type_id :: create("rsi");
            repeat(1000)begin
                start_item(rsi);
                rsi.wr_en = 0;
                rsi.rd_en = 1;
                rsi.data_in = $random;
                rsi.rst_n= $random;
                finish_item(rsi);
            end
        endtask
    endclass
endpackage