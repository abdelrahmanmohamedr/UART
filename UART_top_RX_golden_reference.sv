////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_RX_driver
////////////////////////////////////////////////////////////////////////////////

module UART_top_RX_golden_reference (UART_interface UART_interface);

    UART__RX__golden_reference #(16) UART__RX__golden_reference (
        .i_Clock(UART_interface.BCLK_RX), 
        .i_Rx_Serial(UART_interface.tx_out),
        .reset(UART_interface.reset),
        .o_RX_Done(UART_interface.rx_done_ref),
        .o_Rx_Byte(UART_interface.rx_out_ref)
    );

    FIFO_golden_reference FIFO_golden_reference (
        .clk_wr(UART_interface.BCLK_RX),
        .clk_read(UART_interface.uart_clk_RX),
        .rst(UART_interface.reset),
        .data_in(UART_interface.rx_out_ref),
        .wr_en(UART_interface.rx_done_ref),
        .rd_en(UART_interface.RX_read_enable),
        .data_out(UART_interface.data_out_ref),
        .full(UART_interface.RX_full_ref),
        .empty(UART_interface.RX_empty_ref) 
    );

endmodule