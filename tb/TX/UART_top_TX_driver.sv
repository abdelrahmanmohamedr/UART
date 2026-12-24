////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_TX_driver
////////////////////////////////////////////////////////////////////////////////

package UART_top_TX_driver_pkg;
    
    // Import UVM and related packages
    import uvm_pkg::*;
    import UART_top_TX_sequence_item_pkg::*;
    `include "uvm_macros.svh";

    // UART TX driver class extending uvm_driver
    class UART_top_TX_driver_class extends uvm_driver #(UART_top_TX_sequence_item_class);

        // Factory registration
        `uvm_component_utils(UART_top_TX_driver_class);

        // Sequence item and interface declarations
        UART_top_TX_sequence_item_class driver_sequence_item;
        virtual UART_interface driver_interface;

        // Constructor
        function new (string name = "uvm_driver_class" , uvm_component parent = null);
            super.new(name,parent);
        endfunction

        // Build phase
        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
        endfunction //build_phase

        // Run phase: drive interface signals
        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            driver_interface.reset_clk = 1;
            @(negedge driver_interface.uart_clk);
            driver_interface.reset_clk = 0;
            driver_interface.reset = 1;
            @(negedge driver_interface.BCLK);

            forever begin
                driver_sequence_item = UART_top_TX_sequence_item_class::type_id::create("driver_sequence_item");
                seq_item_port.get_next_item(driver_sequence_item);
                driver_interface.data_in = driver_sequence_item.data_in;
                driver_interface.TX_write_enable = driver_sequence_item.tx_write_enable;
                driver_interface.RX_read_enable = driver_sequence_item.rx_read_enable;
                driver_interface.reset = driver_sequence_item.reset;
                        repeat (160)
                            @(negedge driver_interface.BCLK);
                seq_item_port.item_done();
                `uvm_info("run_phase",driver_sequence_item.convert2string(),UVM_MEDIUM);
                #0;
            end
        endtask //run_phase
    
    endclass //UART_top_TX_driver_class
    
endpackage //UART_top_TX_driver_pkg