`timescale 1ns/1ps
module main_tb;

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    //define testbench variables
    reg [3:0] A; //input A
    reg [1:0] B; //input B
    reg multiply; //operation selection signal for 0 addition mode for 1 multiplication mode
    wire [4:0] Result; //result output
    wire Cout; //carryout output

    main uut (A,B,multiply,Result,Cout); //connect testbench to main module

    initial begin
        $dumpfile("main.vcd");
        $dumpvars(0,main_tb);

        multiply=0; //addition
        A=4'b1010; //decimal 10
        B=2'b10; //decimal 2
        #10;

        multiply=1; //multiplication 
        A=4'b1010; //decimal 10
        B=2'b10; //decimal 2
        #10;

        multiply=0; //addition 
        A=4'b1111; //decimal 15
        B=2'b11; //decimal 3
        #10;

        multiply=1; //multiplication 
        A=4'b1111; //decimal 15
        B=2'b11; //decimal 3
        #10;

        multiply=0; //addition 
        A=4'b0000; //decimal 0
        B=2'b00; //decimal 0
        #10;

        multiply=1; //multiplication 
        A=4'b0000; //decimal 0
        B=2'b00; //decimal 0
        #10;
        
        $finish;
    end
endmodule
