////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_RX_enviroment_pkg
////////////////////////////////////////////////////////////////////////////////

package UART_top_RX_enviroment_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import UART_top_RX_agent_pkg::*;
    import UART_top_RX_scoreboard_pkg::*;
    import UART_top_RX_coverage_pkg::*;
    `include "uvm_macros.svh";

    // UART RX environment class extending uvm_env
    class UART_top_RX_enviroment_class extends uvm_env;

        // Factory registration
        `uvm_component_utils(UART_top_RX_enviroment_class);

        // Agent, scoreboard, and coverage declarations
        UART_top_RX_agent_class enviroment_agent;
        UART_top_RX_scoreboard_class enviroment_scoreboard;
        UART_top_RX_coverage_class enviroment_coverage;

        // Constructor
        function new(string name = "UART_top_RX_enviroment_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction //new()

        // Build phase
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            enviroment_agent = UART_top_RX_agent_class::type_id::create("enviroment_agent" , this);
            set_config_int("enviroment_agent", "is_active", UVM_ACTIVE); // Configure enviroment_agent as passive agent
            enviroment_scoreboard = UART_top_RX_scoreboard_class::type_id::create("enviroment_scoreboard" , this);
            enviroment_coverage = UART_top_RX_coverage_class::type_id::create("enviroment_coverage" , this);
        endfunction //build_phase()

        // Connect phase
        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            enviroment_agent.agent_analysis_port.connect(enviroment_scoreboard.scoreboard_analysis_export);
            enviroment_agent.agent_analysis_port.connect(enviroment_coverage.coverage_analysis_export);
        endfunction //connect_phase()

    endclass //UART_top_RX_enviroment_class

endpackage //UART_top_RX_enviroment_pkg