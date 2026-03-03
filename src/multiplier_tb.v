`timescale 1ns/10ps
module multiplier_tb;

   // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
   //define testbench variables
   reg [3:0] A; //input A 
   reg [1:0] B; //input B 
   wire [3:0] p1; //first partial product (B[0]xA)
   wire [4:0] p2_shifted; //seconda partial product shifted (B[1]x A) <<1

   multiplier uut (A,B,p1,p2_shifted);

   initial begin
      $dumpfile("multiplier.vcd");
      $dumpvars(0,multiplier_tb); 

      A=4'B1010; //decimal 10
      B=2'b10; //decimal 2
      #10;

      A=4'b1111; //decimal 15
      B=2'b11; //decimal 3
      #10;

      A=4'b0000; //decimal 0
      B=2'b11; //decimal 3
      #10;

      A=4'b1100; //decimal 12
      B=2'b00; //decimal 0
      #10;
      
      $finish;
   end
endmodule 
