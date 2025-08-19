module ALU_tb;
reg [3:0] sel;
reg signed [63:0] A, B;
wire signed [63:0] result;

ALU uut(
	.sel(sel),
	.A(A),
	.B(B),
	.result(result)
);

integer i;

initial begin
	$display("\t Time \t A \t B \t sel \t result");
	$monitor("\t %0t \t %b \t %b \t %b \t %b",$time,A,B,sel,result);
	for (i=0; i<16; i=i+1) begin 
		A=64'd23; B=64'd902; sel=i; #10;
	end

	$finish;
end

initial begin
         $dumpfile("ALU.vcd");
         $dumpvars();
end
endmodule
