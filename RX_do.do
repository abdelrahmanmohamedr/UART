vlib work
vlog -f RX_src_files.list +cover +covercells
vsim -voptargs=+acc work.UART_top_RX -classdebug -uvmcontrol=all -cover
add wave /UART_top_RX/UART_interface/uart_clk_RX
add wave /UART_top_RX/UART_interface/BCLK_RX
add wave /UART_top_RX/UART_interface/data_out
add wave /UART_top_RX/UART_interface/reset
add wave /UART_top_RX/UART_interface/reset_clk
add wave /UART_top_RX/UART_interface/rx_done
add wave /UART_top_RX/UART_interface/rx_out
add wave /UART_top_RX/UART_interface/tx_out
add wave /UART_top_RX/UART_interface/RX_write_enable
add wave /UART_top_RX/UART_interface/RX_read_enable
add wave /UART_top_RX/UART_interface/RX_full
add wave /UART_top_RX/UART_interface/RX_empty
add wave /UART_top_RX/UART_interface/data_out_ref
add wave /UART_top_RX/UART_interface/rx_done_ref
add wave /UART_top_RX/UART_interface/rx_out_ref
add wave /UART_top_RX/UART_interface/RX_full_ref
add wave /UART_top_RX/UART_interface/RX_empty_ref
run -all
coverage save UART_top_RX.ucdb -onexit
