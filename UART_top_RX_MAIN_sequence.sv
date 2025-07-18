////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_RX_MAIN_sequence
////////////////////////////////////////////////////////////////////////////////

package UART_top_RX_MAIN_sequence_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import UART_top_RX_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // UART RX main sequence class extending uvm_sequence
    class UART_top_RX_MAIN_sequence_class extends uvm_sequence #(UART_top_RX_sequence_item_class);

        // Factory registration
        `uvm_object_utils(UART_top_RX_MAIN_sequence_class);

        // Sequence item declaration
        UART_top_RX_sequence_item_class MAIN_sequence_sequence_item;

        // Constructor
        function new(string name = "UART_top_RX_MAIN_sequence_class");
            super.new(name);
        endfunction //new()

        // Body task
        task body;
            repeat(1000) begin
                MAIN_sequence_sequence_item = UART_top_RX_sequence_item_class::type_id::create("MAIN_sequence_sequence_item");

                start_item(MAIN_sequence_sequence_item);
                MAIN_sequence_sequence_item.no_read.constraint_mode(0);
                assert (MAIN_sequence_sequence_item.randomize()); 
                finish_item(MAIN_sequence_sequence_item);
            end
             
        endtask //body()

    endclass //UART_top_RX_MAIN_sequence_class extends uvm_sequence

endpackage //UART_top_RX_MAIN_sequence_pkg