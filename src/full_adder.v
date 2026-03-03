module full_adder(
    input A,
    input B,
    input Cin,
    output S,
    output Cout
);

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    assign S=A ^ B ^ Cin; // (A XOR B) XOR Cin
    assign Cout=(A & B) | (B & Cin) | (A & Cin); //(A AND B) OR (B AND Cin) OR (A AND Cin)

endmodule