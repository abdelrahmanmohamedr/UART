////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_top_TX_assertions
////////////////////////////////////////////////////////////////////////////////

module UART_top_TX_assertions (UART_interface UART_interface);

// Internal phase and counter signals for assertion sequencing
logic start_phase;
logic data_phase;
logic stop_phase;
int i;
int counter;
int one,two,three,four,five;

// Counter logic for tracking data phase cycles
always @(posedge UART_interface.BCLK) begin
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
        start_phase = 0;
        data_phase = 0;
        stop_phase = 0;
    end
end

// Final assertions on reset
always_comb begin
    if (UART_interface.reset) begin
        // Assert TX is idle and FIFO is empty on reset
        reset_assertion: assert final (UART_interface.tx_done && UART_interface.tx_out && UART_interface.TX_empty && !UART_interface.TX_full);
        // Assert TX start signal is not equal to FIFO empty
        tx_start_assertion:  assert final (UART_interface.tx_start != UART_interface.TX_empty);
        // Assert TX read enable matches TX done
        tx_read_enable_assertion:  assert final (UART_interface.TX_read_enable == UART_interface.tx_done);
    end
end

// Sequence: TX idle to start phase initiated
sequence TX_idle2start_sequence_initiated;
    (UART_interface.tx_done && UART_interface.tx_out && UART_interface.tx_start);
endsequence

// Sequence: TX idle to start phase result
sequence TX_idle2start_sequence_result;
    (!UART_interface.tx_out && !UART_interface.tx_done);
endsequence

// Property: TX idle to start transition
property TX_idle2start_property;
    @(posedge UART_interface.BCLK) disable iff (UART_interface.reset || UART_interface.reset === 1'bx) TX_idle2start_sequence_initiated |=> TX_idle2start_sequence_result;
endproperty

// Sequence: TX start phase result (TX out low for 15 cycles)
sequence TX_start_phase_sequence_result;
   !UART_interface.tx_out [*15];
endsequence

// Property: TX start phase
property TX_start_phase_property;
    @(posedge UART_interface.BCLK) disable iff (UART_interface.reset || UART_interface.reset === 1'bx) $rose(start_phase) |-> TX_start_phase_sequence_result;
endproperty

// Sequence: TX data phase result (TX out matches parallel data)
sequence TX_data_phase_sequence_result;
   (UART_interface.tx_out === UART_interface.parallel_data[i]) [*128];
endsequence

// Property: TX data phase
property TX_data_phase_property;
    @(posedge UART_interface.BCLK) disable iff (UART_interface.reset || UART_interface.reset === 1'bx) $rose(data_phase) |-> TX_data_phase_sequence_result;
endproperty

// Sequence: TX stop phase result (TX out high for 16 cycles)
sequence TX_stop_phase_sequence_result;
   UART_interface.tx_out [*16];
endsequence

// Property: TX stop phase
property TX_stop_phase_property;
    @(posedge UART_interface.BCLK) disable iff (UART_interface.reset || UART_interface.reset === 1'bx) $rose(stop_phase) |-> TX_stop_phase_sequence_result;
endproperty

// Assertion and coverage for TX idle to start property
assert property (TX_idle2start_property)
begin
    start_phase = 1;
end else begin
    two++;
    $display("assertion_error TX_idle2start_property %0d , %0t", two, $time);
    $stop;
end
cover property (TX_idle2start_property);

// Assertion and coverage for TX start phase property
assert property (TX_start_phase_property)
begin
    start_phase = 0;
    data_phase = 1;
end else begin
    three++;
   $display("assertion_error TX_start_phase_property %0d , %0t", three, $time);
   $stop; 
end
cover property (TX_start_phase_property);

// Assertion and coverage for TX data phase property
assert property (TX_data_phase_property)
begin
    data_phase = 0;
    stop_phase = 1;
end else begin
    four++;
    $display("assertion_error TX_data_phase_property %0d , %0t", four, $time);
    $stop;
end
cover property (TX_data_phase_property);

// Assertion and coverage for TX stop phase property
assert property (TX_stop_phase_property)
begin
    stop_phase = 0;
end else begin
    five++;
    $display("assertion_error TX_stop_phase_property %0d , %0t", five, $time);
    $stop;
end
cover property (TX_stop_phase_property);
    
endmodule