////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: FIFO
////////////////////////////////////////////////////////////////////////////////

module FIFO #(parameter FIFO_DEPTH = 16 , parameter FIFO_WIDTH = 8) (
    input clk_wr,
    input clk_read,
    input reset,
    input [FIFO_WIDTH-1:0] data_in,
    input write_enable,
    input read_enable,
    output reg [FIFO_WIDTH-1:0] data_out,
    output full,
    output empty 
);

    // FIFO memory
    reg [FIFO_WIDTH-1:0] fifo_buffer [0:FIFO_DEPTH-1];
    reg [3:0] write_pointer;
    reg [3:0] read_pointer;
    reg [4:0] read_count;
    reg [4:0] write_count;
    wire [4:0] count;

    // Write data to FIFO
    always @(posedge clk_wr or posedge reset) begin
        if (reset) begin
            write_pointer <= 0;
        end else begin
            if (write_enable && !full) begin
                fifo_buffer[write_pointer] <= data_in;
                write_pointer <= write_pointer + 1;
            end
        end
    end

    // Read data from FIFO
    always @(posedge clk_read or posedge reset) begin
        if (reset) begin
            read_pointer <= 0;
        end else begin
            if (read_enable && !empty) begin
                data_out <= fifo_buffer[read_pointer];
                read_pointer <= read_pointer + 1;
            end
        end
    end

always @(posedge clk_wr or posedge reset) begin
	if (reset) begin
		write_count <= 0;
	end
	else begin
		if	(write_enable == 1 && !full)
			write_count <= write_count + 1;
		else 
			write_count <= write_count;
	end
end

always @(posedge clk_read or posedge reset) begin
	if (reset) begin
		read_count <= 0;
	end
	else begin
		if	(read_enable == 1 && !empty)
			read_count <= read_count + 1;
		else 
			read_count <= read_count;
	end
end

    assign count = write_count - read_count;

    // Update full and empty flags
    assign full = (count == FIFO_DEPTH);
    assign empty = (count == 0);

endmodule