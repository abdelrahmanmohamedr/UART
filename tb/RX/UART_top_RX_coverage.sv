////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_RX_coverage
////////////////////////////////////////////////////////////////////////////////

package UART_top_RX_coverage_pkg;

    // Import UVM and related packages
    import uvm_pkg::*;
    import UART_top_RX_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // UART RX coverage class extending uvm_component
    class UART_top_RX_coverage_class extends uvm_component;

        // Factory registration
        `uvm_component_utils(UART_top_RX_coverage_class);

        // Sequence item and analysis port declarations
        UART_top_RX_sequence_item_class coverage_sequence_item;
        uvm_analysis_export #(UART_top_RX_sequence_item_class) coverage_analysis_export;
        uvm_tlm_analysis_fifo #(UART_top_RX_sequence_item_class) coverage_analysis_fifo;

        // Covergroups
        covergroup write;

            // Coverpoints for write operations
            write_enable:   coverpoint coverage_sequence_item.write_enable;
            full:   coverpoint coverage_sequence_item.full;
            empty:   coverpoint coverage_sequence_item.empty;
            rx_done:   coverpoint coverage_sequence_item.rx_done;

            // Cross coverage between write_enable and other signals
            write_enable_full:  cross write_enable , full;
            write_enable_empty:  cross write_enable , empty;
            write_enable_rx_done:  cross write_enable , rx_done;

        endgroup

        covergroup read;

            // Coverpoints for read operations
            read_enable:   coverpoint coverage_sequence_item.read_enable;
            full:   coverpoint coverage_sequence_item.full;
            empty:   coverpoint coverage_sequence_item.empty;
            rx_done:   coverpoint coverage_sequence_item.rx_done;

            // Cross coverage between read_enable and other signals
            read_enable_full:  cross read_enable , full;
            read_enable_empty:  cross read_enable , empty;
            read_enable_rx_done:  cross read_enable , rx_done;

        endgroup

        // Constructor
        function new(string name = "UART_top_RX_coverage_class" , uvm_component parent = null);
            super.new(name,parent);
            write = new();
            read = new();
        endfunction //new()

        // Build phase
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            // Create sequence item and analysis components
            coverage_sequence_item = UART_top_RX_sequence_item_class::type_id::create("coverage_sequence_item",this);
            coverage_analysis_export = new("coverage_analysis_export" , this);
            coverage_analysis_fifo = new("coverage_analysis_fifo" , this);
        endfunction //build_phase()

        // Connect phase
        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            // Connect analysis export to FIFO
            coverage_analysis_export.connect(coverage_analysis_fifo.analysis_export);
        endfunction //connect_phase()

        // Run phase
        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                // Get sequence item from FIFO and sample covergroups
                coverage_analysis_fifo.get(coverage_sequence_item);
                write.sample();
                read.sample();
            end
        endtask //run_phase()

    endclass //UART_top_RX_coverage_class

endpackage //UART_top_RX_coverage_pkg