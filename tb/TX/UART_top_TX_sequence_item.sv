////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_TX_sequence_item
////////////////////////////////////////////////////////////////////////////////

package UART_top_TX_sequence_item_pkg;

    // Import UVM and related packages
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    // UART TX sequence item class extending uvm_sequence_item
    class UART_top_TX_sequence_item_class extends uvm_sequence_item;

        // Factory registration
        `uvm_object_utils(UART_top_TX_sequence_item_class);

        // FIFO width parameter
        parameter FIFO_WIDTH = 8;

        // Data and control signals
        rand logic [FIFO_WIDTH-1:0] data_in;           // Randomized input data
        logic [FIFO_WIDTH-1:0] parallel_data;          // Parallel data output
        rand logic reset;                              // Randomized reset signal
        logic reset_clk;                               // Reset clock
        rand logic tx_write_enable;                    // Randomized TX write enable
        logic rx_write_enable;                         // RX write enable
        logic tx_start;                                // TX start signal
        logic tx_done;                                 // TX done signal
        logic tx_out;                                  // TX output
        logic tx_read_enable;                          // TX read enable
        rand logic rx_read_enable;                     // Randomized RX read enable
        logic full;                                    // FIFO full flag
        logic empty;                                   // FIFO empty flag
        logic BCLK;                                    // Baud clock
        logic uart_clk;                                // UART clock 

        // Reference signals for scoreboard or checking
        logic [FIFO_WIDTH-1:0] parallel_data_ref;      // Reference parallel data
        logic tx_start_ref;                            // Reference TX start
        logic tx_done_ref;                             // Reference TX done
        logic tx_out_ref;                              // Reference TX output
        logic full_ref;                                // Reference full flag
        logic empty_ref;                               // Reference empty flag

        // Constructor
        function new(string name = "UART_top_TX_sequence_item_class");
            super.new(name);
        endfunction //new()

        // Convert object to string for reporting/debug
        function string convert2string();
            return $sformatf("%s data_in = 0h%0h, reset = 0b%0b, parallel_data = 0h%0h, tx_write_enable = 0b%0b, tx_start = 0b%0b, tx_done = 0b%0b, tx_out = 0b%0b, full = 0b%0b, empty = 0b%0b, BCLK = 0b%0b, uart_clk = 0b%0b"
            ,super.convert2string(),data_in, reset, parallel_data, tx_write_enable, tx_start, tx_done, tx_out, full, empty, BCLK, uart_clk);
        endfunction //convert2string function

        // Main constraint: reset is mostly 0, write/read enables mostly 1
        constraint c {
            reset dist {0:/90 , 1:/10};
            tx_write_enable dist {0:/10 , 1:/90};
            rx_read_enable dist {0:/10 , 1:/90};
        }

        // Constraint: no write operation
        constraint no_write {
            reset dist {0:/90 , 1:/10};
            tx_write_enable == 0;
        }

        // Constraint: no read operation
        constraint no_read {
            reset dist {0:/90 , 1:/10};
            rx_read_enable == 0;
        }

        // Constraint: no write and no read operation
        constraint no_write_read {
            reset dist {0:/90 , 1:/10};
            tx_write_enable == 0;
            rx_read_enable == 0;
        }
        
    endclass //UART_top_TX_sequence_item_class extends uvm_sequence_item

endpackage //UART_top_TX_sequence_item_pkg
