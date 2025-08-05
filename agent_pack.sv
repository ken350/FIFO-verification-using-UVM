package agent_pack;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import sequence_item_pack::*;
    import driver_pack::*;
    import monitor_pack::*;
    import sequencer_pack::*;
    import congfig_object_pack::*;

    class agent extends uvm_agent;
        `uvm_component_utils(agent)
        sequencer sqr;
        driver dr;
        monitor mon;
        config_obj cfg;
        uvm_analysis_port #(sequence_item) agnt_p;
        
        function new(string name ="agent",uvm_component parent=null);
            super.new(name , parent);        
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);

            if(! uvm_config_db #(config_obj):: get(this ,"","key_for_agent",cfg))begin
                `uvm_fatal("build_phase","unalbe to get the vif at agetn")
            end

            dr = driver :: type_id :: create("dr",this);
            sqr = sequencer :: type_id :: create("sqr",this);
            mon = monitor :: type_id :: create("mon",this);
            agnt_p = new("angt_p",this);
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            dr.fifo_if  = cfg.fifo_if;
            mon.fifo_if = cfg.fifo_if;
            dr.seq_item_port.connect(sqr.seq_item_export);
            mon.mon_p.connect(agnt_p);
        endfunction
    endclass
endpackage
