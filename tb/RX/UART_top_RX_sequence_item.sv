////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_RX_sequence_item
////////////////////////////////////////////////////////////////////////////////

package UART_top_RX_sequence_item_pkg;

    // Import UVM and related packages
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    // UART RX sequence item class extending uvm_sequence_item
    class UART_top_RX_sequence_item_class extends uvm_sequence_item;

        // Factory registration
        `uvm_object_utils(UART_top_RX_sequence_item_class);

        // FIFO width parameter
        parameter FIFO_WIDTH = 8;

        // Data and control signals
        logic [FIFO_WIDTH-1:0] data_out;         // Output data from RX
        logic [FIFO_WIDTH-1:0] rx_out;           // RX output
        rand logic reset;                        // Randomized reset signal
        logic reset_clk;                         // Reset clock
        rand logic tx_out;                       // Randomized TX output (for RX input)
        logic rx_done;                           // RX done signal
        logic write_enable;                      // Write enable
        rand logic read_enable;                  // Randomized read enable
        logic full;                              // FIFO full flag
        logic empty;                             // FIFO empty flag
        logic BCLK;                              // Baud clock

        // Reference signals for checking
        logic [FIFO_WIDTH-1:0] data_out_ref;     // Reference output data
        logic [FIFO_WIDTH-1:0] rx_out_ref;       // Reference RX output
        logic rx_done_ref;                       // Reference RX done
        logic full_ref;                          // Reference full flag
        logic empty_ref;                         // Reference empty flag

        // Static bit index for RX bit tracking
        static logic [3:0] bit_index = 0;

        // Constructor
        function new(string name = "UART_top_RX_sequence_item_class");
            super.new(name);
        endfunction //new()

        // Convert object to string for reporting/debug
        function string convert2string();
            return $sformatf("%s data_out = 0h%0h, reset = 0b%0b, read_enable = 0b%0b, rx_done = 0b%0b, rx_out = 0b%0b, full = 0b%0b, empty = 0b%0b, BCLK = 0b%0b"
            ,super.convert2string(),data_out, reset, read_enable, rx_done, rx_out, full, empty, BCLK);
        endfunction //convert2string function

        // Post-randomize: increment bit index for RX bit tracking
        function void post_randomize();
            bit_index = bit_index + 1;
            if (bit_index == 10) begin
                bit_index = 0;
            end
        endfunction

        // Main constraint: start/stop bits and enable distributions
        constraint c {
            (bit_index == 0) -> tx_out == 0;
            (bit_index == 9) -> tx_out == 1;
            reset dist {0:/90 , 1:/10};
            read_enable dist {0:/10 , 1:/90};
        }

        // Constraint: no read operation
        constraint no_read {
            (bit_index == 0) -> tx_out == 0;
            (bit_index == 9) -> tx_out == 1;
            reset dist {0:/90 , 1:/10};
            read_enable == 0;
        }
        
    endclass //UART_top_RX_sequence_item_class extends uvm_sequence_item

endpackage //UART_top_RX_sequence_item_pkg
