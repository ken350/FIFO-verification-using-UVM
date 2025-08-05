package env_pack;
    import uvm_pkg::*;
    import agent_pack::*;
    import coverage_collector::*;
    import scoreboard_pack::*;
    `include "uvm_macros.svh"
    class envi extends uvm_env;
        `uvm_component_utils(envi)
        agent agt;
        coverage_collector cvgr;
        scorebaord sb;


        function new(string name ="envi" , uvm_component parent);
            super.new(name , parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            agt = agent :: type_id :: create("agt",this);
            cvgr = coverage_collector :: type_id :: create("cvgr",this);
            sb = scorebaord :: type_id :: create("sb",this);
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            agt.agnt_p.connect(sb.sb_export);
            agt.agnt_p.connect(cvgr.cv_exp);
        endfunction
    endclass
endpackage








