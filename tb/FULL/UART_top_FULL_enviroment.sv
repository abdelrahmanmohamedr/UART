////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_FULL_enviroment
////////////////////////////////////////////////////////////////////////////////

package UART_top_FULL_enviroment_pkg;

// Import UVM and related packages
import uvm_pkg::*;
import UART_top_TX_agent_pkg::*;
import UART_top_RX_agent_pkg::*;
import UART_top_FULL_scoreboard_pkg::*;
import UART_top_FULL_coverage_pkg::*;
`include "uvm_macros.svh";

// UART FULL environment class extending uvm_env
class UART_top_FULL_enviroment_class extends uvm_env;

    // Factory registration
    `uvm_component_utils(UART_top_FULL_enviroment_class);

    // Agent, scoreboard, and coverage handles
    UART_top_TX_agent_class         enviroment_TX_agent;
    UART_top_RX_agent_class         enviroment_RX_agent;
    UART_top_FULL_scoreboard_class  enviroment_scoreboard;
    UART_top_FULL_coverage_class    enviroment_coverage;

    // Constructor
    function new(string name = "UART_top_FULL_enviroment_class", uvm_component parent = null);
        super.new(name, parent);
    endfunction //new()

    // Build phase: create agents, scoreboard, and coverage
    function void build_phase (uvm_phase phase);
        super.build_phase(phase);
        enviroment_TX_agent = UART_top_TX_agent_class::type_id::create("enviroment_TX_agent", this);
        enviroment_RX_agent = UART_top_RX_agent_class::type_id::create("enviroment_RX_agent", this);
        set_config_int("enviroment_RX_agent", "is_active", UVM_PASSIVE);
        enviroment_scoreboard = UART_top_FULL_scoreboard_class::type_id::create("enviroment_scoreboard", this);
        enviroment_coverage = UART_top_FULL_coverage_class::type_id::create("enviroment_coverage", this);
    endfunction //build_phase()

    // Connect phase: connect agent analysis ports to scoreboard and coverage
    function void connect_phase (uvm_phase phase);
        super.connect_phase(phase);
        enviroment_TX_agent.agent_analysis_port.connect(enviroment_scoreboard.TX_scoreboard_analysis_export);
        enviroment_TX_agent.agent_analysis_port.connect(enviroment_coverage.TX_coverage_analysis_export);
        enviroment_RX_agent.agent_analysis_port.connect(enviroment_scoreboard.RX_scoreboard_analysis_export);
        enviroment_RX_agent.agent_analysis_port.connect(enviroment_coverage.RX_coverage_analysis_export);
    endfunction //connect_phase()

endclass //UART_top_FULL_enviroment_class

endpackage //UART_top_FULL_enviroment_pkg