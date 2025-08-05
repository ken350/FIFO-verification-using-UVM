package main_seq_pack;
    import uvm_pkg::*;
    import sequence_item_pack::*;
    `include "uvm_macros.svh"
    class main_seq extends uvm_sequence #(sequence_item);
        `uvm_object_utils(main_seq)
        sequence_item msi;

        function new(string name ="main_seq");
            super.new(name);
        endfunction

        task body;
            msi = sequence_item :: type_id :: create("msi");
            repeat(5000)begin
                start_item(msi);
                assert(msi.randomize());
                finish_item(msi);
            end
        endtask
    endclass
endpackage
