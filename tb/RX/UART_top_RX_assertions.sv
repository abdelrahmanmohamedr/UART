////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_RX_assertions
////////////////////////////////////////////////////////////////////////////////

module UART_top_RX_assertions (UART_interface UART_interface);

// Internal phase and counter signals for assertion sequencing
logic idle_phase;
logic start_phase;
logic data_phase;
logic stop_phase;
int i;
int counter;
int one,two,three,four,five;

// Counter logic for tracking data phase cycles
always @(posedge UART_interface.BCLK_RX) begin
    if (data_phase) begin
        counter++;
            if (counter == 16) begin
                i++;
                counter = 0;
            end    
    end else begin
        i = 0;
        counter = 0;
    end
end

// Reset logic for phase signals
always @(*) begin
    if (UART_interface.reset) begin
        idle_phase = 1;
        start_phase = 0;
        data_phase = 0;
        stop_phase = 0;
    end
end

// Final assertions on reset
always_comb begin
    if (UART_interface.reset) begin
        // Assert RX is idle and FIFO is empty on reset
        reset_assertion: assert final (!UART_interface.rx_done && UART_interface.RX_empty && !UART_interface.RX_full);
        // Assert RX write enable matches RX done
        rx_write_enable_assertion:  assert final (UART_interface.RX_write_enable == UART_interface.rx_done);
    end
end

// Sequence: RX idle to start phase initiated
sequence RX_idle2start_sequence_initiated;
    (!UART_interface.rx_done && !UART_interface.tx_out);
endsequence

// Sequence: RX idle to start phase result
sequence RX_idle2start_sequence_result;
    1;
endsequence

// Property: RX idle to start transition
property RX_idle2start_property;
    @(posedge UART_interface.BCLK_RX) disable iff (UART_interface.reset || UART_interface.reset === 1'bx || !idle_phase) RX_idle2start_sequence_initiated |=> RX_idle2start_sequence_result;
endproperty

// Sequence: RX start phase result (7 cycles)
sequence RX_start_phase_sequence_result;
   1 [*7];
endsequence

// Property: RX start phase
property RX_start_phase_property;
    @(posedge UART_interface.BCLK_RX) disable iff (UART_interface.reset || UART_interface.reset === 1'bx) $rose(start_phase) |-> RX_start_phase_sequence_result;
endproperty

// Sequence: RX data phase result (stable RX out, then compare bits)
sequence RX_data_phase_sequence_result;
  ($stable(UART_interface.rx_out) [*15] ##1 (UART_interface.rx_out[i] == UART_interface.tx_out)) [*8];
endsequence

// Property: RX data phase
property RX_data_phase_property;
    @(posedge UART_interface.BCLK_RX) disable iff (UART_interface.reset || UART_interface.reset === 1'bx) $rose(data_phase) |-> RX_data_phase_sequence_result;
endproperty

// Sequence: RX stop phase result (RX done low for 15 cycles, then high)
sequence RX_stop_phase_sequence_result;
   !UART_interface.rx_done [*15] ##1 UART_interface.rx_done;
endsequence

// Property: RX stop phase
property RX_stop_phase_property;
    @(posedge UART_interface.BCLK_RX) disable iff (UART_interface.reset || UART_interface.reset === 1'bx) $rose(stop_phase) |-> RX_stop_phase_sequence_result;
endproperty

// Assertion and coverage for RX idle to start property
assert property (RX_idle2start_property)
begin
    idle_phase = 0;
    start_phase = 1;
end else begin
    two++;
    $display("assertion_error RX_idle2start_property %0d , %0t", two, $time);
    $stop;
end
cover property (RX_idle2start_property);

// Assertion and coverage for RX start phase property
assert property (RX_start_phase_property)
begin
    start_phase = 0;
    data_phase = 1;
end else begin
    three++;
   $display("assertion_error RX_start_phase_property %0d , %0t", three, $time); 
   $stop;
end
cover property (RX_start_phase_property);

// Assertion and coverage for RX data phase property
assert property (RX_data_phase_property)
begin
    data_phase = 0;
    stop_phase = 1;
end else begin
    four++;
    $display("assertion_error RX_data_phase_property %0d , %0t", four, $time);
    $stop;
end
cover property (RX_data_phase_property);

// Assertion and coverage for RX stop phase property
assert property (RX_stop_phase_property)
begin
    stop_phase = 0;
    idle_phase = 1;
end else begin
    five++;
    $display("assertion_error RX_stop_phase_property %0d , %0t", five, $time);
    $stop;
end
cover property (RX_stop_phase_property);
    
endmodule