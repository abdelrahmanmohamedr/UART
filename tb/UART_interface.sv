////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_interface
////////////////////////////////////////////////////////////////////////////////
    
interface UART_interface (uart_clk, uart_clk_RX);

parameter FIFO_WIDTH = 8;

    input uart_clk; 
    input uart_clk_RX; 

    logic [FIFO_WIDTH-1:0] data_out;
    logic [FIFO_WIDTH-1:0] data_in;
    logic [FIFO_WIDTH-1:0] parallel_data;
    logic [FIFO_WIDTH-1:0] rx_out;
    logic reset;
    logic reset_clk;
    logic tx_start;
    logic tx_done;
    logic tx_out; 
    logic rx_done;
    logic TX_write_enable;
    logic TX_read_enable;
    logic TX_full;
    logic TX_empty;
    logic RX_write_enable;
    logic RX_read_enable;
    logic RX_full;
    logic RX_empty;
    logic BCLK;
    logic BCLK_RX;


//golden_reference_signals
    logic [FIFO_WIDTH-1:0] data_out_ref;
    logic [FIFO_WIDTH-1:0] parallel_data_ref;
    logic [FIFO_WIDTH-1:0] rx_out_ref;
    logic tx_start_ref;
    logic tx_done_ref;
    logic tx_out_ref; 
    logic rx_done_ref;
    logic TX_full_ref;
    logic TX_empty_ref;
    logic RX_full_ref;
    logic RX_empty_ref;

    assign TX_read_enable = tx_done;
    assign RX_write_enable = rx_done;


endinterface //UART_interface