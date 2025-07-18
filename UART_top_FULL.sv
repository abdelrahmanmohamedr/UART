////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_FULL
////////////////////////////////////////////////////////////////////////////////

import uvm_pkg::*;
import UART_top_FULL_test_pkg::*;
`include "uvm_macros.svh";

module UART_top_FULL ();

bit clk;
bit clk_RX;

initial begin
    clk <= 0;

    forever begin
        #50;
        clk <= !clk;
    end
end

initial begin
    clk_RX <= 0;

    forever begin
        #50;
        clk_RX <= !clk_RX;
    end
end

UART_interface UART_interface (clk,clk_RX);

UART_top_FULL_design UART_top_FULL_design (UART_interface);

UART_top_FULL_golden_reference UART_top_FULL_golden_reference (UART_interface);

bind UART_top_FULL_design UART_top_TX_assertions UART_top_TX_assertions (UART_interface);

bind UART_top_FULL_design UART_top_RX_assertions UART_top_RX_assertions (UART_interface);


initial begin
    uvm_config_db #(virtual UART_interface)::set(null,"*","int",UART_interface);
    run_test("UART_top_FULL_test_class");
end


endmodule
