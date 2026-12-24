////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_RX_design
////////////////////////////////////////////////////////////////////////////////

module UART_top_RX_design (UART_interface UART_interface);
    
    baud_generator baud_generator (
        .uart_clk(UART_interface.uart_clk_RX),
        .reset_clk(UART_interface.reset_clk),
        .BCLK(UART_interface.BCLK_RX)
    );

    UART_RX UART_RX (
            .BCLK(UART_interface.BCLK_RX), 
            .serial_data(UART_interface.tx_out),
            .reset(UART_interface.reset),
            .rx_done(UART_interface.rx_done),
            .rx_out(UART_interface.rx_out)
    );

    FIFO FIFO (
        .clk_wr(UART_interface.BCLK_RX),
        .clk_read(UART_interface.uart_clk_RX),
        .reset(UART_interface.reset),
        .data_in(UART_interface.rx_out),
        .write_enable(UART_interface.rx_done),
        .read_enable(UART_interface.RX_read_enable),
        .data_out(UART_interface.data_out),
        .full(UART_interface.RX_full),
        .empty(UART_interface.RX_empty) 
    );

endmodule