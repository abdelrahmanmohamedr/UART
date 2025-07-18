////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: baud_generator
////////////////////////////////////////////////////////////////////////////////

module baud_generator #(parameter UART_CLK_FREQ = 10000000)(
    input uart_clk,
    input reset_clk,
    output reg BCLK
);

parameter BAUD_RATE = 115200;


wire [15:0] baud_divisor;

assign baud_divisor = (UART_CLK_FREQ + (BAUD_RATE * 8))/(BAUD_RATE * 16);

reg [15:0] counter;

always @(posedge uart_clk) begin
    if (reset_clk) begin
        counter <= 0;
        BCLK <= 0;
    end else if (counter == baud_divisor-1) begin
        counter <= 0;
        BCLK    <= 1;      // one-cycle “tick”
  end else begin
    counter <= counter + 1;
    BCLK    <= 0;
  end
end
endmodule