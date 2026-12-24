////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_RX
////////////////////////////////////////////////////////////////////////////////

module UART_RX (
    input BCLK, 
    input serial_data,
    input reset,
    output reg rx_done,
    output reg [7:0] rx_out
    //output reg parity_fail
);
    parameter IDLE = 2'b00;
    parameter START = 2'b01;
    parameter DATA = 2'b10;
    parameter STOP = 2'b11;

    reg [1:0] current_state;
    reg [1:0] next_state;

    reg [3:0] bit_counter; // 4 bits for 8 data bits + parity
    reg [3:0] bit_counter_next; // 4 bits for 8 data bits + parity
    //reg [3:0] sum_of_ones; // For parity bit calculation

    reg half_cycle_next; // Track half cycles for BCLK
    wire rx_start;

    integer counter; // Counter for the BCLK cycles
    integer counter_next; // Counter for the BCLK cycles

    always @(posedge BCLK or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 0;
            bit_counter <= 0;
            //sum_of_ones <= 0; // Reset parity calculation
        end else begin
            current_state <= next_state;
            counter <= counter_next;
            bit_counter <= bit_counter_next;
        end
    end

    always @(*) begin
        case (current_state)
            IDLE: begin
                rx_done <= 0;
                counter_next <= 0;
                bit_counter_next <= 0;
                if (rx_start) begin
                    next_state <= START;
                    counter_next <= 0;
                end else begin
                    next_state <= IDLE;
                end
            end

            START: begin
                counter_next <= counter + 1;
                if (counter == 7) begin // Wait for 8 BCLK cycles (1 start bit)
                    next_state <= DATA;
                    counter_next <= 0;
                end else begin
                    next_state <= START; // Continue waiting for start bit
                end
            end

            DATA: begin
                counter_next <= counter + 1;
                if (counter == 15) begin
                    counter_next <= 0;
                    bit_counter_next <= bit_counter + 1;
                    rx_out[bit_counter] <= serial_data; // receive data bit
                end

                /*if (bit_counter == 8) begin
                    parity_bit <= (sum_of_ones % 2) ^ 0; // Send parity bit (even parity)
                    parity_fail <= (serial_data != parity_bit); // Check parity
                end*/

                if (bit_counter_next == 8) begin
                    next_state <= STOP;
                    counter_next <= 0;
                end else begin
                    next_state <= DATA; // Continue sending data bits
                end 
            end

            STOP: begin
                counter_next <= counter + 1;
                if (counter == 15) begin
                    rx_done <= 1; // Transmission done
                    counter_next <= 0;
                    next_state <= IDLE; // Go back to IDLE after sending stop bit
                end
            end

            default: begin
                rx_done <= 0;
                counter_next <= 0;
                next_state <= IDLE; // Fallback to IDLE state
            end 
        endcase
    end

    assign rx_start = !serial_data;
endmodule