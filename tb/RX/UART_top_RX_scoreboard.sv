////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_RX_scoreboard
////////////////////////////////////////////////////////////////////////////////

package UART_top_RX_scoreboard_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import UART_top_RX_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // UART RX scoreboard class extending uvm_scoreboard
    class UART_top_RX_scoreboard_class extends uvm_scoreboard;

        // Factory registration
        `uvm_component_utils(UART_top_RX_scoreboard_class);

        // Sequence item and analysis port declarations
        UART_top_RX_sequence_item_class scoreboard_sequence_item;
        uvm_analysis_export #(UART_top_RX_sequence_item_class) scoreboard_analysis_export;
        uvm_tlm_analysis_fifo #(UART_top_RX_sequence_item_class) scoreboard_analysis_fifo;

        int correct_case = 0;
        int wrong_case = 0;

        // Constructor
        function new(string name = "UART_top_RX_scoreboard_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction //new()

        // Build phase
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            scoreboard_analysis_export = new("scoreboard_analysis_export" , this);
            scoreboard_analysis_fifo = new("scoreboard_analysis_fifo" , this);
        endfunction //build_phase()

        // Connect phase
        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            scoreboard_analysis_export.connect(scoreboard_analysis_fifo.analysis_export);
        endfunction //connect_phase()

        // Run phase
        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                `uvm_info("SB","==> Entered scoreboard run_phase", UVM_LOW);
                scoreboard_analysis_fifo.get(scoreboard_sequence_item);

                if ((scoreboard_sequence_item.data_out_ref === scoreboard_sequence_item.data_out) && (scoreboard_sequence_item.rx_done_ref === scoreboard_sequence_item.rx_done) && 
                (scoreboard_sequence_item.rx_out_ref === scoreboard_sequence_item.rx_out) && (scoreboard_sequence_item.full_ref === scoreboard_sequence_item.full) && (scoreboard_sequence_item.empty_ref === scoreboard_sequence_item.empty)) begin
                    correct_case++;
                    `uvm_info("run_phase",$sformatf("correct case = %0d , wrong case = %0d , time = %0d",correct_case,wrong_case,$time),UVM_MEDIUM);
                end else begin
                    wrong_case++;
                    `uvm_error("run_phase",$sformatf("correct case = %0d , wrong case = %0d , time = %0d, data_out_ref = %0b , rx_done_ref = %0b ,rx_out_ref = %0b ,full_ref = %0b ,empty_ref = %0b, data_out = %0b , rx_done = %0b ,rx_out = %0b ,full = %0b ,empty = %0b",
                    correct_case,wrong_case,$time,scoreboard_sequence_item.data_out_ref,scoreboard_sequence_item.rx_done_ref, scoreboard_sequence_item.rx_out_ref
                    ,scoreboard_sequence_item.full_ref, scoreboard_sequence_item.empty_ref,scoreboard_sequence_item.data_out,scoreboard_sequence_item.rx_done, scoreboard_sequence_item.rx_out
                    ,scoreboard_sequence_item.full, scoreboard_sequence_item.empty));
                end
            end
            
        endtask //run_phase()

        // Report phase
        function void report_phase (uvm_phase phase);
            super.report_phase(phase);
            `uvm_info("report_phase",$sformatf("correct case = %0d , wrong case = %0d",correct_case,wrong_case),UVM_MEDIUM);
        endfunction 

    endclass //UART_top_RX_scoreboard_class

endpackage //UART_top_RX_scoreboard_pkg