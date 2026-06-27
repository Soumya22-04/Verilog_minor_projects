module full_adder(input A,B,C_in,output S, C_out);
  wire W1,W2,W3;
  
  xor x1(S,A,B,C_in);

  and a1(W1,A,B);
  and a2(W2, A, C_in);
  and a3(W3,B,C_in);
  or o1(C_out,W1,W2,W3);
endmodule

