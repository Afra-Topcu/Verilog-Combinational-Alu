module main(A, B, multiply, Result, Cout);
    input [3:0] A;
    input [1:0] B;
    input multiply;
    output [4:0] Result;
    output Cout;

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    wire [3:0] p1;
    wire [4:0] p2_shifted;
    wire [4:0] mux1_out;
    wire [4:0] mux2_out;

    multiplier mult (.A(A), .B(B), .p1(p1), .p2_shifted(p2_shifted));

    //select A or p1 as first adder input
    five_bit_2x1_mux mux1 (
        .In_1({1'b0, p1}), 
        .In_0({1'b0, A}), 
        .Select(multiply), 
        .Out(mux1_out)
    );
    //select B or p2_shifted  as second adder input
    five_bit_2x1_mux mux2 (
        .In_1(p2_shifted), 
        .In_0({{3{1'b0}}, B}), 
        .Select(multiply), 
        .Out(mux2_out)
    );
    //compute mux1_out + mux2_out
    five_bit_rca adder (
        .A(mux1_out), 
        .B(mux2_out), 
        .Cin(1'b0), 
        .S(Result), 
        .Cout(Cout)
    );

endmodule
