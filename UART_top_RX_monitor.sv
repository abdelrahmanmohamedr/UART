////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_RX_monitor
////////////////////////////////////////////////////////////////////////////////

package UART_top_RX_monitor_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import UART_top_RX_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // UART RX monitor class extending uvm_monitor
    class UART_top_RX_monitor_class extends uvm_monitor;

        // Factory registration
        `uvm_component_utils(UART_top_RX_monitor_class);

        // Interface and sequence item declarations
        virtual UART_interface monitor_interface;
        UART_top_RX_sequence_item_class monitor_sequence_item;

        // Analysis port declaration
        uvm_analysis_port #(UART_top_RX_sequence_item_class) monitor_analysis_port;

        // Constructor
        function new(string name = "UART_top_RX_monitor_class", uvm_component parent = null);
            super.new(name, parent);
        endfunction // new()

        // Build phase: create analysis port
        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            monitor_analysis_port = new("monitor_analysis_port", this);
        endfunction // build_phase()

        // Run phase: monitor interface signals
        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                monitor_sequence_item = UART_top_RX_sequence_item_class::type_id::create("monitor_sequence_item");
                @(negedge monitor_interface.BCLK_RX);
                monitor_sequence_item.data_out = monitor_interface.data_out;
                monitor_sequence_item.reset = monitor_interface.reset;
                monitor_sequence_item.reset_clk = monitor_interface.reset_clk;
                monitor_sequence_item.rx_done = monitor_interface.rx_done;
                monitor_sequence_item.rx_out = monitor_interface.rx_out; 
                monitor_sequence_item.write_enable = monitor_interface.RX_write_enable;
                monitor_sequence_item.read_enable = monitor_interface.RX_read_enable;
                monitor_sequence_item.full = monitor_interface.RX_full;
                monitor_sequence_item.empty = monitor_interface.RX_empty;
                monitor_sequence_item.BCLK = monitor_interface.BCLK_RX;
                monitor_sequence_item.data_out_ref = monitor_interface.data_out_ref;
                monitor_sequence_item.rx_done_ref = monitor_interface.rx_done_ref;
                monitor_sequence_item.rx_out_ref = monitor_interface.rx_out_ref; 
                monitor_sequence_item.full_ref = monitor_interface.RX_full_ref;
                monitor_sequence_item.empty_ref = monitor_interface.RX_empty_ref;
                monitor_analysis_port.write(monitor_sequence_item);
                `uvm_info("run_phase",monitor_sequence_item.convert2string(),UVM_MEDIUM);
            end
        endtask // run_phase()
        
    endclass // UART_top_RX_monitor_class

endpackage // UART_top_RX_monitor_pkg