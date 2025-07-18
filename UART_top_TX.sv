////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_TX
////////////////////////////////////////////////////////////////////////////////

import uvm_pkg::*;
import UART_top_TX_test_pkg::*;
`include "uvm_macros.svh";

module UART_top_TX ();

bit clk;

initial begin
    clk <= 0;

    forever begin
        #50;
        clk <= !clk;
    end
end

UART_interface UART_interface (clk);

UART_top_TX_design UART_top_TX_design (UART_interface);

UART_top_TX_golden_reference UART_top_TX_golden_reference (UART_interface);

bind UART_top_TX_design UART_top_TX_assertions UART_top_TX_assertions (UART_interface);

initial begin
    uvm_config_db #(virtual UART_interface)::set(null,"*","int",UART_interface);
    run_test("UART_top_TX_test_class");
end


endmodule