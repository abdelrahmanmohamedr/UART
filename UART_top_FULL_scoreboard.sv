////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_FULL_scoreboard_pkg
////////////////////////////////////////////////////////////////////////////////

package UART_top_FULL_scoreboard_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import UART_top_TX_sequence_item_pkg::*;
    import UART_top_RX_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // UART full scoreboard class extending uvm_scoreboard
    class UART_top_FULL_scoreboard_class extends uvm_scoreboard;

        // Factory registration
        `uvm_component_utils(UART_top_FULL_scoreboard_class);

        // Sequence item and analysis port declarations
        UART_top_TX_sequence_item_class scoreboard_TX_sequence_item;
        UART_top_RX_sequence_item_class scoreboard_RX_sequence_item;
        uvm_analysis_export #(UART_top_TX_sequence_item_class) TX_scoreboard_analysis_export;
        uvm_tlm_analysis_fifo #(UART_top_TX_sequence_item_class) TX_scoreboard_analysis_fifo;
        uvm_analysis_export #(UART_top_RX_sequence_item_class) RX_scoreboard_analysis_export;
        uvm_tlm_analysis_fifo #(UART_top_RX_sequence_item_class) RX_scoreboard_analysis_fifo;

        int correct_case = 0;
        int wrong_case = 0;

        // Constructor
        function new(string name = "UART_top_FULL_scoreboard_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction //new()

        // Build phase
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            TX_scoreboard_analysis_export = new("TX_scoreboard_analysis_export" , this);
            TX_scoreboard_analysis_fifo = new("TX_scoreboard_analysis_fifo" , this);
            RX_scoreboard_analysis_export = new("RX_scoreboard_analysis_export" , this);
            RX_scoreboard_analysis_fifo = new("RX_scoreboard_analysis_fifo" , this);
        endfunction //build_phase()

        // Connect phase
        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            TX_scoreboard_analysis_export.connect(TX_scoreboard_analysis_fifo.analysis_export);
            RX_scoreboard_analysis_export.connect(RX_scoreboard_analysis_fifo.analysis_export);
        endfunction //connect_phase()

        // Run phase
        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                `uvm_info("SB","==> Entered scoreboard run_phase", UVM_LOW);
                TX_scoreboard_analysis_fifo.get(scoreboard_TX_sequence_item);
                RX_scoreboard_analysis_fifo.get(scoreboard_RX_sequence_item);

                if ((scoreboard_TX_sequence_item.parallel_data_ref === scoreboard_TX_sequence_item.parallel_data) && (scoreboard_TX_sequence_item.tx_done_ref === scoreboard_TX_sequence_item.tx_done) && 
                (scoreboard_TX_sequence_item.tx_out_ref === scoreboard_TX_sequence_item.tx_out) && (scoreboard_TX_sequence_item.full_ref === scoreboard_TX_sequence_item.full) && (scoreboard_TX_sequence_item.empty_ref === scoreboard_TX_sequence_item.empty) && 
                (scoreboard_TX_sequence_item.tx_start_ref === scoreboard_TX_sequence_item.tx_start) && (scoreboard_RX_sequence_item.data_out_ref === scoreboard_RX_sequence_item.data_out) && (scoreboard_RX_sequence_item.rx_done_ref === scoreboard_RX_sequence_item.rx_done) && 
                (scoreboard_RX_sequence_item.rx_out_ref === scoreboard_RX_sequence_item.rx_out) && (scoreboard_RX_sequence_item.full_ref === scoreboard_RX_sequence_item.full) && (scoreboard_RX_sequence_item.empty_ref === scoreboard_RX_sequence_item.empty)) begin
                    correct_case++;
                    `uvm_info("run_phase",$sformatf("correct case = %0d , wrong case = %0d , time = %0d",correct_case,wrong_case,$time),UVM_MEDIUM);
                end else begin
                    wrong_case++;
                    `uvm_error("run_phase",$sformatf("correct case = %0d , wrong case = %0d , time = %0d , %0s , parallel_data_ref = %0b , tx_done_ref = %0b ,tx_out_ref = %0b ,full_ref = %0b ,empty_ref = %0b ,tx_start_ref = %0b",
                    correct_case,wrong_case,$time,scoreboard_TX_sequence_item.convert2string(),scoreboard_TX_sequence_item.parallel_data_ref,scoreboard_TX_sequence_item.tx_done_ref, scoreboard_TX_sequence_item.tx_out_ref
                    ,scoreboard_TX_sequence_item.full_ref, scoreboard_TX_sequence_item.empty_ref, scoreboard_TX_sequence_item.tx_start_ref));
                end
            end
            
        endtask //run_phase()

        // Report phase
        function void report_phase (uvm_phase phase);
            super.report_phase(phase);
            `uvm_info("report_phase",$sformatf("correct case = %0d , wrong case = %0d",correct_case,wrong_case),UVM_MEDIUM);
        endfunction 

    endclass //UART_top_FULL_scoreboard_class

endpackage //UART_top_FULL_scoreboard_pkg

////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_FULL_scoreboard
////////////////////////////////////////////////////////////////////////////////