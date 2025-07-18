////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_FULL_design
////////////////////////////////////////////////////////////////////////////////

module UART_top_FULL_design (UART_interface UART_interface);

assign UART_interface.tx_start = ~UART_interface.TX_empty;
    
    baud_generator baud_generator (
        .uart_clk(UART_interface.uart_clk),
        .reset_clk(UART_interface.reset_clk),
        .BCLK(UART_interface.BCLK)
    );

    baud_generator baud_generator_RX (
        .uart_clk(UART_interface.uart_clk_RX),
        .reset_clk(UART_interface.reset_clk),
        .BCLK(UART_interface.BCLK_RX)
    );

    UART_TX UART_TX (
            .BCLK(UART_interface.BCLK), 
            .parallel_data(UART_interface.parallel_data),
            .reset(UART_interface.reset),
            .tx_start(UART_interface.tx_start),
            .tx_done(UART_interface.tx_done),
            .tx_out(UART_interface.tx_out)
    );

    UART_RX UART_RX (
            .BCLK(UART_interface.BCLK_RX), 
            .serial_data(UART_interface.tx_out),
            .reset(UART_interface.reset),
            .rx_done(UART_interface.rx_done),
            .rx_out(UART_interface.rx_out)
    );

    FIFO FIFO_TX (
        .clk_wr(UART_interface.uart_clk),
        .clk_read(UART_interface.BCLK),
        .reset(UART_interface.reset),
        .data_in(UART_interface.data_in),
        .write_enable(UART_interface.TX_write_enable),
        .read_enable(UART_interface.tx_done),
        .data_out(UART_interface.parallel_data),
        .full(UART_interface.TX_full),
        .empty(UART_interface.TX_empty) 
    );

    FIFO FIFO_RX (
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