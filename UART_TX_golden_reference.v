////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: UART_TX_golden_reference
////////////////////////////////////////////////////////////////////////////////

module UART__TX__golden_reference 
  #(parameter CLKS_PER_BIT)
  (
   input       i_Clock,
   input       i_Tx_DV,
   input       reset,
   input [7:0] i_Tx_Byte, 
   output reg  o_Tx_Serial,
   output      o_Tx_Done
   );

  // state encoding (unchanged)
  parameter s_IDLE         = 2'b00;
  parameter s_TX_START_BIT = 2'b01;
  parameter s_TX_DATA_BITS = 2'b10;
  parameter s_TX_STOP_BIT  = 2'b11;

  // registered state + datapath
  reg [2:0]  r_SM_Main,       r_SM_Main_nxt;
  reg [7:0]  r_Clock_Count,   r_Clock_Count_nxt;
  reg [2:0]  r_Bit_Index,     r_Bit_Index_nxt;
  reg        r_Tx_Done,       r_Tx_Done_nxt;

  // 1) Sequential: update all regs on clock or reset
  always @(posedge i_Clock or posedge reset) begin
    if (reset) begin
      r_SM_Main     <= s_IDLE;
      r_Clock_Count <= 0;
      r_Bit_Index   <= 0;
    end else begin
      r_SM_Main     <= r_SM_Main_nxt;
      r_Clock_Count <= r_Clock_Count_nxt;
      r_Bit_Index   <= r_Bit_Index_nxt;
    end
  end

  // 2) Combinational: next‐state & next‐data logic
  always @* begin
    // defaults
    r_SM_Main_nxt     = r_SM_Main;
    r_Clock_Count_nxt = r_Clock_Count;
    r_Bit_Index_nxt   = r_Bit_Index;
    r_Tx_Done_nxt     = 1'b0;

    case (r_SM_Main)
      s_IDLE: begin
        r_Tx_Done = 1'b1;        // “ready” flag
        if (i_Tx_DV) begin
          r_SM_Main_nxt     = s_TX_START_BIT;
          r_Clock_Count_nxt = 0;
          r_Bit_Index_nxt   = 0;
        end
      end

      s_TX_START_BIT: begin
        r_Tx_Done = 1'b0;        // “ready” flag
        if (r_Clock_Count < CLKS_PER_BIT-1)
          r_Clock_Count_nxt = r_Clock_Count + 1;
        else
          begin
            r_SM_Main_nxt     = s_TX_DATA_BITS;
            r_Clock_Count_nxt = 0;
          end
      end

      s_TX_DATA_BITS: begin
        if (r_Clock_Count < CLKS_PER_BIT-1)
          r_Clock_Count_nxt = r_Clock_Count + 1;
        else begin
          r_Clock_Count_nxt = 0;
          if (r_Bit_Index < 7)
            r_Bit_Index_nxt = r_Bit_Index + 1;
          else
            r_SM_Main_nxt = s_TX_STOP_BIT;
        end
      end

      s_TX_STOP_BIT: begin
        if (r_Clock_Count < CLKS_PER_BIT-1)
          r_Clock_Count_nxt = r_Clock_Count + 1;
        else
          r_SM_Main_nxt = s_IDLE;
      end


      default: r_SM_Main_nxt = s_IDLE;
    endcase
  end

  // 3) Combinational: pure Moore outputs, zero-cycle latency
  always @* begin
    case (r_SM_Main)
      s_IDLE:          o_Tx_Serial = 1'b1;
      s_TX_START_BIT:  o_Tx_Serial = 1'b0;
      s_TX_DATA_BITS:  o_Tx_Serial = i_Tx_Byte[r_Bit_Index];
      s_TX_STOP_BIT:   o_Tx_Serial = 1'b1;
      default:         o_Tx_Serial = 1'b1;
    endcase
  end

  // keep done as asynchronous output
  assign o_Tx_Done = r_Tx_Done;

endmodule
