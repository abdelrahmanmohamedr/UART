////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_TX_monitor
////////////////////////////////////////////////////////////////////////////////

package UART_top_TX_monitor_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import UART_top_TX_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // UART TX monitor class extending uvm_monitor
    class UART_top_TX_monitor_class extends uvm_monitor;

        // Factory registration
        `uvm_component_utils(UART_top_TX_monitor_class);

        // Virtual interface for monitoring DUT signals
        virtual UART_interface monitor_interface;
        // Sequence item to capture monitored values
        UART_top_TX_sequence_item_class monitor_sequence_item;

        // Analysis port to send sequence items to subscribers
        uvm_analysis_port #(UART_top_TX_sequence_item_class) monitor_analysis_port;

        // Constructor
        function new(string name = "UART_top_TX_monitor_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction //new()

        // Build phase: create analysis port
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            monitor_analysis_port = new("monitor_analysis_port" , this);
        endfunction

        // Run phase: sample interface signals and send sequence items
        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                monitor_sequence_item = UART_top_TX_sequence_item_class::type_id::create("monitor_sequence_item");
                @(negedge monitor_interface.BCLK);
                // Capture interface signals into sequence item
                monitor_sequence_item.data_in = monitor_interface.data_in;
                monitor_sequence_item.parallel_data = monitor_interface.parallel_data;
                monitor_sequence_item.reset = monitor_interface.reset;
                monitor_sequence_item.reset_clk = monitor_interface.reset_clk;
                monitor_sequence_item.tx_start = monitor_interface.tx_start;
                monitor_sequence_item.tx_done = monitor_interface.tx_done;
                monitor_sequence_item.tx_out = monitor_interface.tx_out; 
                monitor_sequence_item.tx_write_enable = monitor_interface.TX_write_enable;
                monitor_sequence_item.tx_read_enable = monitor_interface.TX_read_enable;
                monitor_sequence_item.full = monitor_interface.TX_full;
                monitor_sequence_item.empty = monitor_interface.TX_empty;
                monitor_sequence_item.BCLK = monitor_interface.BCLK;
                monitor_sequence_item.parallel_data_ref = monitor_interface.parallel_data_ref;
                monitor_sequence_item.tx_start_ref = monitor_interface.tx_start_ref;
                monitor_sequence_item.tx_done_ref = monitor_interface.tx_done_ref;
                monitor_sequence_item.tx_out_ref = monitor_interface.tx_out_ref; 
                monitor_sequence_item.full_ref = monitor_interface.TX_full_ref;
                monitor_sequence_item.empty_ref = monitor_interface.TX_empty_ref;
                // Write sequence item to analysis port
                monitor_analysis_port.write(monitor_sequence_item);
                // Print sequence item for debug
                `uvm_info("run_phase",monitor_sequence_item.convert2string(),UVM_MEDIUM);
            end
        endtask //run_phase  
        
    endclass //UART_top_TX_monitor_class extends uvm_monitor

endpackage //UART_top_TX_monitor_pkg