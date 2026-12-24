////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_RX_golden_reference
////////////////////////////////////////////////////////////////////////////////

module UART__RX__golden_reference 
  #(parameter CLKS_PER_BIT)
  (
   input        i_Clock,
   input        i_Rx_Serial,
   input        reset,
   output reg       o_RX_Done,
   output reg [7:0] o_Rx_Byte
   );
    
  // State encoding (unchanged)
  parameter s_IDLE         = 2'b00;
  parameter s_RX_START_BIT = 2'b01;
  parameter s_RX_DATA_BITS = 2'b10;
  parameter s_RX_STOP_BIT  = 2'b11;

  // FSM registers and next-state signals
  reg [1:0] r_SM_Main,       r_SM_Main_nxt;
  reg [7:0] r_Clock_Count,   r_Clock_Count_nxt;
  reg [2:0] r_Bit_Index,     r_Bit_Index_nxt;
   
  // 1) Sequential: synchronize input and reset / update FSM/data registers
  always @(posedge i_Clock or posedge reset) begin
    if (reset) begin
      // reset FSM and datapath
      r_SM_Main     <= s_IDLE;
      r_Clock_Count <= 8'd0;
      r_Bit_Index   <= 3'd0;
    end else begin
      // FSM datapath updates
      r_SM_Main     <= r_SM_Main_nxt;
      r_Clock_Count <= r_Clock_Count_nxt;
      r_Bit_Index   <= r_Bit_Index_nxt;
    end
  end

  // 2) Combinational: next-state & data
  always @* begin

    case (r_SM_Main)
      s_IDLE: begin
        // clear counters and data valid
        r_Clock_Count_nxt = 8'd0;
        r_Bit_Index_nxt   = 3'd0;
        o_RX_Done     = 1'b0;
        if (i_Rx_Serial == 1'b0)
          r_SM_Main_nxt = s_RX_START_BIT;
        else
          r_SM_Main_nxt = s_IDLE;
      end

      s_RX_START_BIT: begin
        // sample midpoint of start bit
        if (r_Clock_Count == (CLKS_PER_BIT-1)/2) begin
          if (i_Rx_Serial == 1'b0) begin
            r_Clock_Count_nxt = 8'd0;
            r_SM_Main_nxt     = s_RX_DATA_BITS;
          end else
            r_SM_Main_nxt = s_IDLE;
        end else begin
          r_Clock_Count_nxt = r_Clock_Count + 1;
        end
      end

      s_RX_DATA_BITS: begin
        if (r_Clock_Count < CLKS_PER_BIT-1) begin
          r_Clock_Count_nxt = r_Clock_Count + 1;
        end else begin
          r_Clock_Count_nxt = 8'd0;
          // sample data bit
          o_Rx_Byte[r_Bit_Index] = i_Rx_Serial;
          if (r_Bit_Index < 3'd7) begin
            r_Bit_Index_nxt = r_Bit_Index + 1;
          end else begin
            r_Bit_Index_nxt = 3'd0;
            r_SM_Main_nxt   = s_RX_STOP_BIT;
          end
        end
      end

      s_RX_STOP_BIT: begin
        if (r_Clock_Count < CLKS_PER_BIT-1) begin
          r_Clock_Count_nxt = r_Clock_Count + 1;
        end else begin
          o_RX_Done     = 1'b1;
          r_Clock_Count_nxt = 8'd0;
          r_SM_Main_nxt     = s_IDLE;
        end
      end

      default: r_SM_Main_nxt = s_IDLE;
    endcase
  end

endmodule // UART__RX__golden_reference
