module input_buffer
(
	input EN_BUF_IN, CLR_BUF_IN, CLKEXT,
	input [7:0] a,
	input [7:0] b,
	input [7:0] c,
	input [7:0] d,
	output reg [7:0] out_a,
	output reg [7:0] out_b,
	output reg [7:0] out_c,
	output reg [7:0] out_d
);

	always @ (posedge CLKEXT) begin
		if (CLR_BUF_IN) begin
			out_a <= 8'b00000000;
			out_b <= 8'b00000000;
			out_c <= 8'b00000000;
			out_d <= 8'b00000000;
		end
		
		else begin
			if (EN_BUF_IN) begin
				out_a <= a;
				out_b <= b;
				out_c <= c;
				out_d <= d;
			end
		end
	end

endmodule
