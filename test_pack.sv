package test_pack;
    import uvm_pkg::*;
    import congfig_object_pack::*;
    import main_seq_pack::*;
    import rst_seqpuence_pack::*;
    import write_only_seq_pack::*;
    import read_only_seq_pack::*;
    import one_to_one_seq_seq_pack::*;
    import o_to_o_seq_seq_pack::*;
    import env_pack::*;
    `include "uvm_macros.svh"
    class test extends uvm_test;
        `uvm_component_utils(test)
        config_obj cfg;
        wr_seq wsi;
        rd_seq read_si;
        main_seq msi;
        one_to_one_seq one_si;
        o_v_o_seq zero_si;
        rst_sequence rsi;
        envi env;

        function new(string name = "test",uvm_component parent = null);
            super.new(name , parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            cfg = config_obj :: type_id :: create("cfg");
            msi = main_seq :: type_id :: create("msi");
            rsi = rst_sequence :: type_id :: create("rsi");
            read_si = rd_seq :: type_id :: create("read_si");
            one_si = one_to_one_seq :: type_id :: create("one_si");
            zero_si = o_v_o_seq :: type_id :: create("zero_si");
            wsi = wr_seq :: type_id :: create("wsi");
            env = envi :: type_id :: create("env",this);

            if(!uvm_config_db #(virtual FIFO_IF) :: get(this ,"","key_for_test",cfg.fifo_if))begin
                `uvm_fatal("build_phase","unable to get vif at test")
            end

            uvm_config_db#(config_obj) :: set(this ,"*" ,"key_for_agent",cfg);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);

            //assert_reset
            `uvm_info("run_phase","first seq started",UVM_LOW)
            rsi.start(env.agt.sqr);
            `uvm_info("run_phase","first seq ended",UVM_LOW)

            //write_only
            `uvm_info("run_phase","write seq started",UVM_LOW)
            wsi.start(env.agt.sqr);
            `uvm_info("run_phase","write seq ended",UVM_LOW)

            //coners
            `uvm_info("run_phase","corners seq started",UVM_LOW)
            one_si.start(env.agt.sqr);
            `uvm_info("run_phase","corners seq ended",UVM_LOW)

            //controllers disabled
            `uvm_info("run_phase","controllers disabled seq started",UVM_LOW)
            zero_si.start(env.agt.sqr);
            `uvm_info("run_phase","controllers disabled seq ended",UVM_LOW)

            //read_only
            `uvm_info("run_phase","read seq started",UVM_LOW)
            read_si.start(env.agt.sqr);
            `uvm_info("run_phase","read seq ended",UVM_LOW)

            //mixed
            `uvm_info("run_phase","main seq started",UVM_LOW)
            msi.start(env.agt.sqr);
            `uvm_info("run_phase","main seq ended",UVM_LOW)

            phase.drop_objection(this);
        endtask
    endclass
endpackage 

