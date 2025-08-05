package congfig_object_pack;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    class config_obj extends uvm_object;
        `uvm_object_utils(config_obj)
        virtual FIFO_IF fifo_if;

        function  new(string name = "config_obj");
            super.new(name);        
        endfunction
    endclass
endpackage