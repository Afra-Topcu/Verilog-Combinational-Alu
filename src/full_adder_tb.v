`timescale 1 ns/10 ps
module full_adder_tb;

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    //define testbench variables
    reg A; //input A
    reg B; //input B
    reg Cin; //carryin input
    wire S; //sum output
    wire Cout; //carryout output

    full_adder uut(A,B,Cin,S,Cout); //connect testbench to fulladder

    initial begin
        $dumpfile("full_adder.vcd");
        $dumpvars(0,full_adder_tb);
        A=0;
        B=0;
        Cin=0;
        #10;

        A=0;
        B=0;
        Cin=1;
        #10;

        A=0;
        B=1;
        Cin=0;
        #10;

        A=0;
        B=1;
        Cin=1;
        #10;

        A=1;
        B=0;
        Cin=0;
        #10;

        A=1;
        B=0;
        Cin=1;
        #10;

        A=1;
        B=1;
        Cin=0;
        #10;

        A=1;
        B=1;
        Cin=1;
        #10;
        $finish;
    end

endmodule