import shared_package::*;
import uvm_pkg::*;
`include "uvm_macros.svh"
import test_pack::*;

module top();
    
    bit clk;
    initial begin
        clk=0;
        forever begin
            #5 clk = !clk;
        end
    end

    FIFO_IF fifo_if(clk);
    FIFO DUT(fifo_if);
    bind FIFO FIFO_SVA assertions(fifo_if);

    initial begin
    uvm_config_db #(virtual FIFO_IF):: set(null, "uvm_test_top", "key_for_test" , fifo_if);
    run_test("test");
    end
endmodule
