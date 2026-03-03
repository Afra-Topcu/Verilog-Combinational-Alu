module five_bit_2x1_mux(In_1, In_0, Select, Out);
	input [4:0] In_1;
	input [4:0] In_0;
	input Select;
	output [4:0] Out;
	
	// Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
	assign Out= Select ? In_1: In_0 ;
	//for Selects value choose In_1 or In_0
endmodule
