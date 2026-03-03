module five_bit_rca(
    input [4:0] A,
    input [4:0] B,
    input Cin,
    output [4:0] S,
    output Cout
);

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    wire c0; //carry from bit0
    wire c1; //carry from bit1
    wire c2; //carry from bit2
    wire c3; //carry for bit3

    full_adder fa0 (A[0],B[0],Cin,S[0],c0); //fulladder for bit0
    full_adder fa1 (A[1],B[1],c0,S[1],c1); //fulladder for bit1
    full_adder fa2 (A[2],B[2],c1,S[2],c2); //fulladder for bit2 
    full_adder fa3 (A[3],B[3],c2,S[3],c3); //fulladder for bit3
    full_adder fa4 (A[4],B[4],c3,S[4],Cout); //fulladder for bit4 most significant bit
    
endmodule