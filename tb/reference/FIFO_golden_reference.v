////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: FIFO_golden_reference
////////////////////////////////////////////////////////////////////////////////

module FIFO_golden_reference (data_in, wr_en, rd_en, clk_wr, clk_read, rst, full, empty, data_out);
parameter FIFO_WIDTH = 8;
parameter FIFO_DEPTH = 16;

input [FIFO_WIDTH-1:0] data_in;
input clk_wr, clk_read, rst, wr_en, rd_en;
output reg [FIFO_WIDTH-1:0] data_out;
output full, empty;
 
localparam max_fifo_addr = $clog2(FIFO_DEPTH);

reg [FIFO_WIDTH-1:0] mem [FIFO_DEPTH-1:0];

reg [max_fifo_addr-1:0] wr_ptr, rd_ptr;
reg [max_fifo_addr:0] read_count;
reg [max_fifo_addr:0] write_count;
wire [max_fifo_addr:0] count;

always @(posedge clk_wr or posedge rst) begin
	if (rst) begin
		wr_ptr <= 0;
	end
	else if (wr_en && count < FIFO_DEPTH) begin
		mem[wr_ptr] <= data_in;
		wr_ptr <= wr_ptr + 1;
	end
end

always @(posedge clk_read or posedge rst) begin
	if (rst) begin
		rd_ptr <= 0;
	end
	else if (rd_en && count != 0) begin
		data_out <= mem[rd_ptr];
		rd_ptr <= rd_ptr + 1;
	end
end

always @(posedge clk_wr or posedge rst) begin
	if (rst) begin
		write_count <= 0;
	end
	else begin
		if	(wr_en == 1 && !full)
			write_count <= write_count + 1;
		else 
			write_count <= write_count;
	end
end

always @(posedge clk_read or posedge rst) begin
	if (rst) begin
		read_count <= 0;
	end
	else begin
		if	(rd_en == 1 && !empty)
			read_count <= read_count + 1;
		else 
			read_count <= read_count;
	end
end

assign count = write_count - read_count;
assign full = (count == FIFO_DEPTH)? 1 : 0;
assign empty = (count == 0)? 1 : 0;

endmodule