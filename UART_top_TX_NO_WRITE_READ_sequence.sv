////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_TX_NO_WRITE_READ_sequence
////////////////////////////////////////////////////////////////////////////////

package UART_top_TX_NO_WRITE_READ_sequence_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import UART_top_TX_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // UART TX no-write-read sequence class extending uvm_sequence
    class UART_top_TX_NO_WRITE_READ_sequence_class extends uvm_sequence #(UART_top_TX_sequence_item_class);

        // Factory registration
        `uvm_object_utils(UART_top_TX_NO_WRITE_READ_sequence_class);

        // Sequence item declaration
        UART_top_TX_sequence_item_class NO_WRITE_READ_sequence_sequence_item;

        // Constructor
        function new(string name = "UART_top_TX_NO_WRITE_READ_sequence_class");
            super.new(name);
        endfunction //new()

        // Body task
        task body;
            repeat (1200) begin
                NO_WRITE_READ_sequence_sequence_item = UART_top_TX_sequence_item_class::type_id::create("NO_WRITE_READ_sequence_sequence_item");

                start_item(NO_WRITE_READ_sequence_sequence_item);
                NO_WRITE_READ_sequence_sequence_item.constraint_mode(0);
                NO_WRITE_READ_sequence_sequence_item.no_write_read.constraint_mode(1);
                assert (NO_WRITE_READ_sequence_sequence_item.randomize()); 
                finish_item(NO_WRITE_READ_sequence_sequence_item);
            end
        endtask //body()

    endclass //UART_top_TX_NO_WRITE_READ_sequence_class

endpackage //UART_top_TX_NO_WRITE_READ_sequence_pkg