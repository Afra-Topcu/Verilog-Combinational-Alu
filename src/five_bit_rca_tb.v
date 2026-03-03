`timescale 1 ns/10 ps
module five_bit_rca_tb;

  // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
  //define testbench variables
  reg [4:0] A; //A input 
  reg [4:0] B; //B input
  reg Cin; //carryin input
  wire [4:0] S; //sum output
  wire Cout; //carryout output
  
  five_bit_rca uut (A,B,Cin,S,Cout); //connect ripple carry adder

  initial begin
    $dumpfile("five_bit_rca.vcd");
    $dumpvars(0,five_bit_rca_tb);
    
    A=5'b00000; //decimal 0
    B=5'b00000; //decimal 0
    Cin=0; 
    #10;

    A=5'b11111; //decimal 31 
    B=5'b00001; //decimal 1
    Cin=0;
    #10;

    A=5'b10101; //decimal 21 
    B=5'b01010; //decimal 10
    Cin=1;
    #10;

    A=5'b01111; //decimal 15
    B=5'b01111; //decimal15 
    Cin=0; 
    #10;

    $finish;
  end
endmodule