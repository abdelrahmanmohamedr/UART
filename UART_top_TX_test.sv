////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_TX_test
////////////////////////////////////////////////////////////////////////////////

package UART_top_TX_test_pkg;

    // Import UVM and related packages
    import uvm_pkg::*;
    import UART_top_TX_enviroment_pkg::*;
    import UART_top_TX_NO_WRITE_sequence_pkg::*;
    import UART_top_TX_MAIN_sequence_pkg::*;
    `include "uvm_macros.svh";

    // UART TX test class extending uvm_test
    class UART_top_TX_test_class extends uvm_test;

        // Factory registration
        `uvm_component_utils(UART_top_TX_test_class);

        // Environment and sequence declarations
        UART_top_TX_enviroment_class test_enviroment;
        UART_top_TX_NO_WRITE_sequence_class test_NO_WRITE_sequence;
        UART_top_TX_MAIN_sequence_class test_MAIN_sequence;

        // Constructor
        function new(string name = "UART_top_TX_test_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction //new()

        // Build phase
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            test_enviroment = UART_top_TX_enviroment_class::type_id::create("test_enviroment" ,this);
            test_NO_WRITE_sequence = UART_top_TX_NO_WRITE_sequence_class::type_id::create("test_NO_WRITE_sequence");
            test_MAIN_sequence = UART_top_TX_MAIN_sequence_class::type_id::create("test_MAIN_sequence");
        endfunction //build_phase()

        // Run phase
        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);
            test_MAIN_sequence.start(test_enviroment.enviroment_agent.agent_sequencer);
            `uvm_info("run_phase","finish first test",UVM_MEDIUM);
            test_NO_WRITE_sequence.start(test_enviroment.enviroment_agent.agent_sequencer);
            `uvm_info("run_phase","finish second test",UVM_MEDIUM);
            test_MAIN_sequence.start(test_enviroment.enviroment_agent.agent_sequencer);
            `uvm_info("run_phase","finish third test",UVM_MEDIUM);
            phase.drop_objection(this);
        endtask //run_phase()

    endclass //UART_top_TX_test_class

endpackage
