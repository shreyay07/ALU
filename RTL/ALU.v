module ALU( 
	input [3:0] sel,
	input signed [63:0] A,B,
	output reg signed [63:0] result);

wire [63:0] add_out = A + B;
wire [63:0] sub_out = A - B;
wire [63:0] mul_out = A * B;
wire [63:0] div_out = (B==0)? 64'd0 : (A / B);
wire [63:0] and_out = A & B;
wire [63:0] or_out = A | B;
wire [63:0] xor_out = A ^ B;
wire [63:0] nand_out = ~(A & B);
wire [63:0] nor_out = ~(A | B);
wire [63:0] xnor_out = ~(A ^ B);
wire [63:0] not_out = ~A;
wire [63:0] lsh_out = A << B;
wire [63:0] rsh_out = A >>> B;
wire [63:0] gt_out = (A > B)? 64'd1:64'd0;
wire [63:0] lt_out = (A < B)? 64'd1:64'd0;
wire [63:0] eq_out = (A == B)? 64'd1:64'd0;


always @(*) begin
	case(sel)
		4'b0000 : result= add_out;
		4'b0001 : result= sub_out;
		4'b0010 : result= mul_out;
		4'b0011 : result= div_out;
		4'b0100 : result= and_out;
		4'b0101 : result= or_out;
		4'b0110 : result= xor_out;
		4'b0111 : result= nand_out;
		4'b1000 : result= nor_out;
		4'b1001 : result= xnor_out;
		4'b1010 : result= not_out;
		4'b1011 : result= lsh_out;
		4'b1100 : result= rsh_out;
		4'b1101 : result= gt_out;
		4'b1110 : result= lt_out;
		4'b1111 : result= eq_out;
		default : result= 64'd0;
	endcase
end

endmodule
