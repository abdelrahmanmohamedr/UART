////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_TX_coverage
////////////////////////////////////////////////////////////////////////////////

package UART_top_TX_coverage_pkg;

    // Import UVM and related packages
    import uvm_pkg::*;
    import UART_top_TX_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // UART TX coverage class extending uvm_component
    class UART_top_TX_coverage_class extends uvm_component;

        // Factory registration
        `uvm_component_utils(UART_top_TX_coverage_class);

        // Sequence item and analysis port declarations
        UART_top_TX_sequence_item_class coverage_sequence_item;
        uvm_analysis_export #(UART_top_TX_sequence_item_class) coverage_analysis_export;
        uvm_tlm_analysis_fifo #(UART_top_TX_sequence_item_class) coverage_analysis_fifo;

        // Covergroups
        covergroup write;

            write_enable:   coverpoint coverage_sequence_item.tx_write_enable;
            full:   coverpoint coverage_sequence_item.full;
            empty:   coverpoint coverage_sequence_item.empty;
            tx_start:   coverpoint coverage_sequence_item.empty;
            tx_done:   coverpoint coverage_sequence_item.tx_done;

            write_enable_full:  cross write_enable , full;
            write_enable_empty:  cross write_enable , empty;
            write_enable_tx_start:  cross write_enable , tx_start;
            write_enable_tx_done:  cross write_enable , tx_done;

        endgroup

        covergroup read;

            read_enable:   coverpoint coverage_sequence_item.tx_read_enable;
            full:   coverpoint coverage_sequence_item.full;
            empty:   coverpoint coverage_sequence_item.empty;
            tx_start:   coverpoint coverage_sequence_item.empty;
            tx_done:   coverpoint coverage_sequence_item.tx_done;

            read_enable_full:  cross read_enable , full;
            read_enable_empty:  cross read_enable , empty;
            read_enable_tx_start:  cross read_enable , tx_start;

        endgroup

        // Constructor
        function new(string name = "UART_top_TX_coverage_class" , uvm_component parent = null);
            super.new(name,parent);
            write = new();
            read = new();
        endfunction //new()

        // Build phase
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            coverage_sequence_item = UART_top_TX_sequence_item_class::type_id::create("coverage_sequence_item",this);
            coverage_analysis_export = new("coverage_analysis_export" , this);
            coverage_analysis_fifo = new("coverage_analysis_fifo" , this);
        endfunction //build_phase()

        // Connect phase
        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            coverage_analysis_export.connect(coverage_analysis_fifo.analysis_export);
        endfunction //connect_phase()

        // Run phase
        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                coverage_analysis_fifo.get(coverage_sequence_item);
                write.sample();
                read.sample();
            end
        endtask //run_phase()

    endclass //UART_top_TX_coverage_class

endpackage //UART_top_TX_coverage_pkg