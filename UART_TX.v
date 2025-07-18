////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_TX
////////////////////////////////////////////////////////////////////////////////

module UART_TX ( input BCLK, 
            input [7:0] parallel_data,
            input reset,
            input tx_start,
            output reg tx_done,
            output reg tx_out);

    parameter IDLE = 2'b00;
    parameter START = 2'b01;
    parameter DATA = 2'b10;
    parameter STOP = 2'b11;

    reg [1:0] current_state;
    reg [1:0] next_state;

    reg [2:0] bit_counter; // 3 bits for 7 data bits
    reg [3:0] bit_counter_next; // 3 bits for 7 data bits
    reg tx_ready;
    /*reg [3:0] sum_of_ones; // For parity bit calculation*/

    integer counter; // Counter for the BCLK cycles
    integer counter_next; // Counter for the BCLK cycles

    always @(posedge BCLK or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 0;
            bit_counter <= 0;
            /*sum_of_ones <= 0; // Reset parity calculation*/
        end else begin
            current_state <= next_state;
            counter <= counter_next;
            bit_counter <= bit_counter_next;
        end
    end

    always @(*) begin
        case (current_state)
            IDLE: begin
                tx_done <= 1;
                tx_out <= 1; // Idle state is high 
                counter_next <= 0;
                bit_counter_next <= 0;
                if (tx_start) begin
                    next_state <= START;
                end else begin
                    next_state <= IDLE;
                end
            end

            START: begin
                tx_done <= 0;
                tx_out <= 0; // Start bit is low
                counter_next <= counter + 1;
                if (counter == 15) begin
                    next_state <= DATA;
                    counter_next <= 0;
                end
            end

            DATA: begin
                tx_done <= 0;
                tx_out <= parallel_data[bit_counter]; // Send data bit
                /*if (bit_counter == 8) begin
                    tx_out <= (sum_of_ones % 2) ^ 0; // Send parity bit (even parity)
                end*/
                counter_next <= counter + 1;
                if (counter == 15) begin
                    bit_counter_next <= bit_counter + 1;
                    counter_next <= 0;
                end
                if (bit_counter_next == 8) begin
                    next_state <= STOP;
                end else begin
                    next_state <= DATA; // Continue sending data bits
                end 
            end

            STOP: begin
                tx_out <= 1; // Stop bit is high
                counter_next <= counter + 1;
                
                if (counter == 15) begin
                    next_state <= IDLE; // Go back to IDLE after sending stop bit
                    counter_next <= 0;
                end else begin
                    next_state <= STOP; // Go back to IDLE after sending stop bit
                end
            end

            default: begin
                tx_done <= 0;
                tx_out <= 1; // Default to idle state
                next_state <= IDLE; // Fallback to IDLE state
            end 
        endcase
    end
endmodule