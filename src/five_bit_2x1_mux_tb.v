`timescale 1ns/10ps
module five_bit_2x1_mux_tb;
	
	// Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
	//define testbench variables
	reg [4:0] In_0; //input0
	reg [4:0] In_1; //input1
	reg Select; //selection signal
	wire [4:0] Out; //output

	five_bit_2x1_mux uut(In_1,In_0,Select,Out);//connect testbench signals to the multiplexer

	initial begin
		$dumpfile("five_bit_2x1_mux.vcd");
        $dumpvars(0,five_bit_2x1_mux_tb);
		
		//test case Select=0 output In_1
		Select = 1'b0;
		In_0 = 5'b00011; //decimal 3
		In_1 = 5'b10100; //decimal 20
		#10; //wait 
		//test case Select=0 output In_0
		Select = 1'b0;
		In_0 = 5'b11100; //decimal 28
		In_1 = 5'b01010; //decimal 10
		#10;
		//test case Select=1 output In_1
		Select = 1'b1;
		In_0 = 5'b00101; //decimal 5
		In_1 = 5'b11111; //decimal 31
		#10;
		//test case Select=1 output In_0
		Select = 1'b1;
		In_0 = 5'b10000; //decimal 16
		In_1 = 5'b00001; //decimal 1
		#10;

		$finish;
	end
endmodule
