package write_only_seq_pack;
    import uvm_pkg::*;
    import sequence_item_pack::*;
    `include "uvm_macros.svh"
    class wr_seq extends uvm_sequence #(sequence_item);
        `uvm_object_utils(wr_seq)
        sequence_item wsi;

        function new(string name = "wr_seq");
            super.new(name);
        endfunction

        task body;
            wsi = sequence_item :: type_id :: create("wsi");
            repeat(50000)begin
                start_item(wsi);
                wsi.wr_en = 1;
                wsi.rd_en = 0;
                wsi.data_in = $random;
                wsi.rst_n= $random;
                finish_item(wsi);
            end
        endtask
    endclass
endpackage
