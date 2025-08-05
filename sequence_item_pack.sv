package sequence_item_pack;
    import uvm_pkg::*;
    import shared_package::*;
    `include "uvm_macros.svh"
    class sequence_item extends uvm_sequence_item;
        `uvm_object_utils(sequence_item)

        bit clk;
        rand bit [FIFO_WIDTH-1:0] data_in;
        rand bit wr_en; 
        rand bit rd_en;
        rand bit rst_n;
        bit [FIFO_WIDTH-1:0] data_out;  
        bit wr_ack; 
        bit overflow;
        bit full; 
        bit empty; 
        bit almostfull; 
        bit almostempty; 
        bit underflow;
        int RD_EN_ON_DIST;
        int WR_EN_ON_DIST;

        function new(string name ="sequence_item" ,int RD_EN_ON_DIST_c = 30 , int WR_EN_ON_DIST_c = 70);
            super.new(name);
            RD_EN_ON_DIST = RD_EN_ON_DIST_c;
            WR_EN_ON_DIST = WR_EN_ON_DIST_c;
        endfunction

        function string convert2string;
            return $sformatf("output=%0d | full=%0d | empty=%0d ",data_out ,full ,empty);
        endfunction

        //constrains 
        constraint assert_reset{
            rst_n dist {0:/2 , 1:/98};
        }

        constraint read_op{
            rd_en dist {1:/RD_EN_ON_DIST , 0:/(100-RD_EN_ON_DIST)};
        }

        constraint write_op{
            wr_en dist {1:/WR_EN_ON_DIST , 0:/(100-WR_EN_ON_DIST)};
        }
    endclass
endpackage

