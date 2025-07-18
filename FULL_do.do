vlib work
vlog -f FULL_src_files.list +cover +covercells
vsim -voptargs=+acc work.UART_top_FULL -classdebug -uvmcontrol=all -cover
add wave /UART_top_FULL/UART_interface/uart_clk
add wave /UART_top_FULL/UART_interface/uart_clk_RX
add wave /UART_top_FULL/UART_interface/BCLK
add wave /UART_top_FULL/UART_interface/BCLK_RX
add wave /UART_top_FULL/UART_interface/data_in
add wave /UART_top_FULL/UART_interface/reset
add wave /UART_top_FULL/UART_interface/reset_clk
add wave /UART_top_FULL/UART_interface/TX_write_enable
add wave /UART_top_FULL/UART_interface/RX_read_enable
add wave /UART_top_FULL/UART_interface/parallel_data
add wave /UART_top_FULL/UART_interface/tx_start
add wave /UART_top_FULL/UART_interface/tx_done
add wave /UART_top_FULL/UART_interface/tx_out
add wave /UART_top_FULL/UART_interface/TX_read_enable
add wave /UART_top_FULL/UART_interface/TX_full
add wave /UART_top_FULL/UART_interface/TX_empty
add wave /UART_top_FULL/UART_interface/data_out
add wave /UART_top_FULL/UART_interface/rx_done
add wave /UART_top_FULL/UART_interface/rx_out
add wave /UART_top_FULL/UART_interface/RX_write_enable
add wave /UART_top_FULL/UART_interface/RX_full
add wave /UART_top_FULL/UART_interface/RX_empty
add wave /UART_top_FULL/UART_interface/parallel_data_ref
add wave /UART_top_FULL/UART_interface/tx_start_ref
add wave /UART_top_FULL/UART_interface/tx_done_ref
add wave /UART_top_FULL/UART_interface/tx_out_ref
add wave /UART_top_FULL/UART_interface/TX_full_ref
add wave /UART_top_FULL/UART_interface/TX_empty_ref
add wave /UART_top_FULL/UART_interface/data_out_ref
add wave /UART_top_FULL/UART_interface/rx_done_ref
add wave /UART_top_FULL/UART_interface/rx_out_ref
add wave /UART_top_FULL/UART_interface/RX_full_ref
add wave /UART_top_FULL/UART_interface/RX_empty_ref
run -all
coverage save UART_FULL_TX.ucdb -onexit
