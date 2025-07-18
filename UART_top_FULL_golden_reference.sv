////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_FULL_golden_reference
////////////////////////////////////////////////////////////////////////////////

module UART_top_FULL_golden_reference (UART_interface UART_interface);

assign UART_interface.tx_start_ref = ~UART_interface.TX_empty_ref;

    UART__TX__golden_reference #(16) UART__TX__golden_reference (
        .i_Clock(UART_interface.BCLK), 
        .i_Tx_Byte(UART_interface.parallel_data_ref),
        .reset(UART_interface.reset),
        .i_Tx_DV(UART_interface.tx_start_ref),
        .o_Tx_Done(UART_interface.tx_done_ref),
        .o_Tx_Serial(UART_interface.tx_out_ref)
    );

    FIFO_golden_reference FIFO_golden_reference_TX (
        .clk_wr(UART_interface.uart_clk),
        .clk_read(UART_interface.BCLK),
        .rst(UART_interface.reset),
        .data_in(UART_interface.data_in),
        .wr_en(UART_interface.TX_write_enable),
        .rd_en(UART_interface.tx_done_ref),
        .data_out(UART_interface.parallel_data_ref),
        .full(UART_interface.TX_full_ref),
        .empty(UART_interface.TX_empty_ref) 
    );

    UART__RX__golden_reference #(16) UART__RX__golden_reference (
        .i_Clock(UART_interface.BCLK_RX), 
        .i_Rx_Serial(UART_interface.tx_out),
        .reset(UART_interface.reset),
        .o_RX_Done(UART_interface.rx_done_ref),
        .o_Rx_Byte(UART_interface.rx_out_ref)
    );

    FIFO_golden_reference FIFO_golden_reference_RX (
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