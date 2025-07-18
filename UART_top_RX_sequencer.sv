////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_RX_sequencer
////////////////////////////////////////////////////////////////////////////////

package UART_top_RX_sequencer_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import UART_top_RX_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // UART RX sequencer class extending uvm_sequencer
    class UART_top_RX_sequencer_class extends uvm_sequencer #(UART_top_RX_sequence_item_class);

        // Factory registration
        `uvm_component_utils(UART_top_RX_sequencer_class);

        // Constructor
        function new(string name = "UART_top_RX_sequencer_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction //new()

    endclass //UART_top_RX_sequencer_class

endpackage //UART_top_RX_sequencer_pkg