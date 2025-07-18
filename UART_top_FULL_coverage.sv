////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_FULL_coverage
////////////////////////////////////////////////////////////////////////////////

package UART_top_FULL_coverage_pkg;

    // Import UVM and related packages
    import uvm_pkg::*;
    import UART_top_TX_sequence_item_pkg::*;
    import UART_top_RX_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // UART full coverage class extending uvm_component
    class UART_top_FULL_coverage_class extends uvm_component;

        // Factory registration
        `uvm_component_utils(UART_top_FULL_coverage_class);

        // Sequence item and analysis port declarations
        UART_top_TX_sequence_item_class TX_coverage_sequence_item;
        UART_top_RX_sequence_item_class RX_coverage_sequence_item;
        uvm_analysis_export #(UART_top_TX_sequence_item_class) TX_coverage_analysis_export;
        uvm_tlm_analysis_fifo #(UART_top_TX_sequence_item_class) TX_coverage_analysis_fifo;
        uvm_analysis_export #(UART_top_RX_sequence_item_class) RX_coverage_analysis_export;
        uvm_tlm_analysis_fifo #(UART_top_RX_sequence_item_class) RX_coverage_analysis_fifo;

        // Covergroups for RX and TX

        // RX write covergroup
        covergroup write_RX;
            write_enable:   coverpoint RX_coverage_sequence_item.write_enable;
            full:   coverpoint RX_coverage_sequence_item.full;
            empty:   coverpoint RX_coverage_sequence_item.empty;
            rx_done:   coverpoint RX_coverage_sequence_item.rx_done;

            write_enable_full:  cross write_enable , full;
            write_enable_empty:  cross write_enable , empty;
            write_enable_rx_done:  cross write_enable , rx_done;
        endgroup

        // RX read covergroup
        covergroup read_RX;
            read_enable:   coverpoint RX_coverage_sequence_item.read_enable;
            full:   coverpoint RX_coverage_sequence_item.full;
            empty:   coverpoint RX_coverage_sequence_item.empty;
            rx_done:   coverpoint RX_coverage_sequence_item.rx_done;

            read_enable_full:  cross read_enable , full;
            read_enable_empty:  cross read_enable , empty;
            read_enable_rx_done:  cross read_enable , rx_done;
        endgroup

        // TX write covergroup
        covergroup write_TX;
            write_enable:   coverpoint TX_coverage_sequence_item.tx_write_enable;
            full:   coverpoint TX_coverage_sequence_item.full;
            empty:   coverpoint TX_coverage_sequence_item.empty;
            tx_start:   coverpoint TX_coverage_sequence_item.empty;
            tx_done:   coverpoint TX_coverage_sequence_item.tx_done;

            write_enable_full:  cross write_enable , full;
            write_enable_empty:  cross write_enable , empty;
            write_enable_tx_start:  cross write_enable , tx_start;
            write_enable_tx_done:  cross write_enable , tx_done;
        endgroup

        // TX read covergroup
        covergroup read_TX;
            read_enable:   coverpoint TX_coverage_sequence_item.tx_read_enable;
            full:   coverpoint TX_coverage_sequence_item.full;
            empty:   coverpoint TX_coverage_sequence_item.empty;
            tx_start:   coverpoint TX_coverage_sequence_item.empty;
            tx_done:   coverpoint TX_coverage_sequence_item.tx_done;

            read_enable_full:  cross read_enable , full;
            read_enable_empty:  cross read_enable , empty;
            read_enable_tx_start:  cross read_enable , tx_start;
        endgroup

        // Constructor
        function new(string name = "UART_top_FULL_coverage_class", uvm_component parent = null);
            super.new(name, parent);
            write_TX = new();
            write_RX = new();
            read_TX = new();
            read_RX = new();
        endfunction //new()

        // Build phase: create sequence items, analysis ports, and fifos
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            TX_coverage_sequence_item = UART_top_TX_sequence_item_class::type_id::create("TX_coverage_sequence_item", this);
            TX_coverage_analysis_export = new("TX_coverage_analysis_export", this);
            TX_coverage_analysis_fifo = new("TX_coverage_analysis_fifo", this);
            RX_coverage_sequence_item = UART_top_RX_sequence_item_class::type_id::create("RX_coverage_sequence_item", this);
            RX_coverage_analysis_export = new("RX_coverage_analysis_export", this);
            RX_coverage_analysis_fifo = new("RX_coverage_analysis_fifo", this);
        endfunction //build_phase()

        // Connect phase: connect analysis exports to fifos
        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            TX_coverage_analysis_export.connect(TX_coverage_analysis_fifo.analysis_export);
            RX_coverage_analysis_export.connect(RX_coverage_analysis_fifo.analysis_export);
        endfunction //connect_phase()

        // Run phase: sample covergroups on new sequence items
        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                TX_coverage_analysis_fifo.get(TX_coverage_sequence_item);
                RX_coverage_analysis_fifo.get(RX_coverage_sequence_item);
                write_TX.sample();
                write_RX.sample();
                read_TX.sample();
                read_RX.sample();
            end
        endtask //run_phase()

    endclass //UART_top_FULL_coverage_class

endpackage //UART_top_FULL_coverage_pkg