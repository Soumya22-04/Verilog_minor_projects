module multiplier(
input [7:0]A,B,
output [15:0] Result);

wire [7:0]pp [7:0];

genvar i,j;
generate
    for(i=0;i<8;i=i+1)begin: horizontal
        for(j=0;j<8;j=j+1)begin: vertical
            assign pp[i][j] = A[i]&B[j];
        end
    end
endgenerate

wire pp21 [0:1];
wire [0:1]pp22 [0:3];
wire [0:2]pp23 [0:1];
wire [0:3]pp24 [0:3];
wire [0:4]pp25 [0:1];
wire [0:5]pp26;

half_adder a1(.A(pp[0][1]),.B(pp[1][0]),.S(pp21[1]),.C(pp22[0][0]));
full_adder a2(.A(pp[0][2]),.B(pp[1][1]),.C_in(pp[2][0]),.S(pp22[0][1]),.C_out(pp23[0][0]));
full_adder a3(.A(pp[0][3]),.B(pp[1][2]),.C_in(pp[2][1]),.S(pp23[0][1]),.C_out(pp23[1][0]));
full_adder a4(.A(pp[0][4]),.B(pp[1][3]),.C_in(pp[2][2]),.S(pp23[1][1]),.C_out(pp24[0][0]));
half_adder a5(.A(pp[3][1]),.B(pp[4][0]),.S(pp23[1][2]),.C(pp24[0][1]));
full_adder a6(.A(pp[0][5]),.B(pp[1][4]),.C_in(pp[2][3]),.S(pp24[0][2]),.C_out(pp25[0][0]));
full_adder a7(.A(pp[3][2]),.B(pp[4][1]),.C_in(pp[5][0]),.S(pp24[0][3]),.C_out(pp25[0][1]));
full_adder a8(.A(pp[0][6]),.B(pp[1][5]),.C_in(pp[2][4]),.S(pp25[0][2]),.C_out(pp25[1][0]));
full_adder a9(.A(pp[3][3]),.B(pp[4][2]),.C_in(pp[5][1]),.S(pp25[0][3]),.C_out(pp25[1][1]));
full_adder a10(.A(pp[0][7]),.B(pp[1][6]),.C_in(pp[2][5]),.S(pp25[1][2]),.C_out(pp26[0]));
full_adder a11(.A(pp[3][4]),.B(pp[4][3]),.C_in(pp[5][2]),.S(pp25[1][3]),.C_out(pp26[1]));
half_adder a12(.A(pp[6][1]),.B(pp[7][0]),.S(pp25[1][4]),.C(pp26[2]));
full_adder a13(.A(pp[1][7]),.B(pp[2][6]),.C_in(pp[3][5]),.S(pp26[3]),.C_out(pp24[1][0]));
full_adder a14(.A(pp[4][4]),.B(pp[5][3]),.C_in(pp[6][2]),.S(pp26[4]),.C_out(pp24[1][1]));
full_adder a15(.A(pp[2][7]),.B(pp[3][6]),.C_in(pp[4][5]),.S(pp24[1][2]),.C_out(pp24[2][0]));
full_adder a16(.A(pp[5][4]),.B(pp[6][3]),.C_in(pp[7][2]),.S(pp24[1][3]),.C_out(pp24[2][1]));
full_adder a17(.A(pp[3][7]),.B(pp[4][6]),.C_in(pp[5][5]),.S(pp24[2][2]),.C_out(pp24[3][0]));
half_adder a18(.A(pp[6][4]),.B(pp[7][3]),.S(pp24[2][3]),.C(pp24[3][1]));
full_adder a19(.A(pp[4][7]),.B(pp[5][6]),.C_in(pp[6][5]),.S(pp24[3][2]),.C_out(pp22[1][0]));
full_adder a20(.A(pp[5][7]),.B(pp[6][6]),.C_in(pp[7][5]),.S(pp22[1][1]),.C_out(pp22[2][0]));
half_adder a21(.A(pp[6][7]),.B(pp[7][6]),.S(pp22[2][1]),.C(pp22[3][0]));


assign pp21[0] = pp[0][0];
assign pp23[0][2] = pp[3][0];
assign pp25[0][4] = pp[6][0];
assign pp26[5] = pp[7][1];
assign pp24[3][3] = pp[7][4];
assign pp22[3][1] = pp[7][7];


wire pp31[0:3];
wire [0:1]pp32[0:4];
wire [0:2]pp33[0:3];
wire [0:3]pp34[0:2];


half_adder b1(.A(pp22[0][0]),.B(pp22[0][1]),.S(pp31[2]),.C(pp32[0][0]));
full_adder b2(.A(pp23[0][0]),.B(pp23[0][1]),.C_in(pp23[0][2]),.S(pp32[0][1]),.C_out(pp32[1][0]));
full_adder b3(.A(pp23[1][0]),.B(pp23[1][1]),.C_in(pp23[1][2]),.S(pp32[1][1]),.C_out(pp33[0][0]));
full_adder b4(.A(pp24[0][0]),.B(pp24[0][1]),.C_in(pp24[0][2]),.S(pp33[0][1]),.C_out(pp33[1][0]));
full_adder b5(.A(pp25[0][0]),.B(pp25[0][1]),.C_in(pp25[0][2]),.S(pp33[1][1]),.C_out(pp34[0][0]));
half_adder b6(.A(pp25[0][3]),.B(pp25[0][4]),.S(pp33[1][2]),.C(pp34[0][1]));
full_adder b7(.A(pp25[1][0]),.B(pp25[1][1]),.C_in(pp25[1][2]),.S(pp34[0][2]),.C_out(pp34[1][0]));
half_adder b8(.A(pp25[1][3]),.B(pp25[1][4]),.S(pp34[0][3]),.C(pp34[1][1]));
full_adder b9(.A(pp26[0]),.B(pp26[1]),.C_in(pp26[2]),.S(pp34[1][2]),.C_out(pp34[2][0]));
full_adder b10(.A(pp26[3]),.B(pp26[4]),.C_in(pp26[5]),.S(pp34[1][3]),.C_out(pp34[2][1]));
full_adder b11(.A(pp24[1][0]),.B(pp24[1][1]),.C_in(pp24[1][2]),.S(pp34[2][2]),.C_out(pp33[2][0]));
full_adder b12(.A(pp24[2][0]),.B(pp24[2][1]),.C_in(pp24[2][2]),.S(pp33[2][1]),.C_out(pp33[3][0]));
full_adder b13(.A(pp24[3][0]),.B(pp24[3][1]),.C_in(pp24[3][2]),.S(pp33[3][1]),.C_out(pp32[2][0]));
half_adder b14(.A(pp22[1][0]),.B(pp22[1][1]),.S(pp32[2][1]),.C(pp32[3][0]));
half_adder b15(.A(pp22[2][0]),.B(pp22[2][1]),.S(pp32[3][1]),.C(pp32[4][0]));
half_adder b16(.A(pp22[3][0]),.B(pp22[3][1]),.S(pp32[4][1]),.C(pp31[3]));

assign pp31[0] = pp21[0];
assign pp31[1] = pp21[1];
assign pp33[0][2] = pp24[0][3];
assign pp34[2][3] = pp24[1][3];
assign pp33[2][2] = pp24[2][3];
assign pp33[3][2] = pp24[3][3];

wire pp41[0:3];
wire [0:1]pp42[0:8];
wire [0:2]pp43[0:3];

half_adder c1(.A(pp32[0][0]),.B(pp32[0][1]),.S(pp41[3]),.C(pp42[0][0]));
half_adder c2(.A(pp32[1][0]),.B(pp32[1][1]),.S(pp42[0][1]),.C(pp42[1][0]));
full_adder c3(.A(pp33[0][0]),.B(pp33[0][1]),.C_in(pp33[0][2]),.S(pp42[1][1]),.C_out(pp42[2][0]));
full_adder c4(.A(pp33[1][0]),.B(pp33[1][1]),.C_in(pp33[1][2]),.S(pp42[2][1]),.C_out(pp43[0][0]));
full_adder c5(.A(pp34[0][0]),.B(pp34[0][1]),.C_in(pp34[0][2]),.S(pp43[0][1]),.C_out(pp43[1][0]));
full_adder c6(.A(pp34[1][0]),.B(pp34[1][1]),.C_in(pp34[1][2]),.S(pp43[1][1]),.C_out(pp43[2][0]));
full_adder c7(.A(pp34[2][0]),.B(pp34[2][1]),.C_in(pp34[2][2]),.S(pp43[2][1]),.C_out(pp42[3][0]));
full_adder c8(.A(pp33[2][0]),.B(pp33[2][1]),.C_in(pp33[2][2]),.S(pp42[3][1]),.C_out(pp42[4][0]));
full_adder c9(.A(pp33[3][0]),.B(pp33[3][1]),.C_in(pp33[3][2]),.S(pp42[4][1]),.C_out(pp42[5][0]));
half_adder c10(.A(pp32[2][0]),.B(pp32[2][1]),.S(pp42[5][1]),.C(pp42[6][0]));
half_adder c11(.A(pp32[3][0]),.B(pp32[3][1]),.S(pp42[6][1]),.C(pp42[7][0]));
half_adder c12(.A(pp32[4][0]),.B(pp32[4][1]),.S(pp42[7][1]),.C(pp42[8][0]));

assign pp41[0] = pp31[0];
assign pp41[1] = pp31[1];
assign pp41[2] = pp31[2];
assign pp43[0][2] = pp34[0][3];
assign pp43[1][2] = pp34[1][3];
assign pp43[2][2] = pp34[2][3];
assign pp42[8][1] = pp31[3];

wire pp51[0:5];
wire [0:1]pp52[0:10];

half_adder d1(.A(pp42[0][0]),.B(pp42[0][1]),.S(pp51[4]),.C(pp52[0][0]));
half_adder d2(.A(pp42[1][0]),.B(pp42[1][1]),.S(pp52[0][1]),.C(pp52[1][0]));
half_adder d3(.A(pp42[2][0]),.B(pp42[2][1]),.S(pp52[1][1]),.C(pp52[2][0]));
full_adder d4(.A(pp43[0][0]),.B(pp43[0][1]),.C_in(pp43[0][2]),.S(pp52[2][1]),.C_out(pp52[3][0]));
full_adder d5(.A(pp43[1][0]),.B(pp43[1][1]),.C_in(pp43[1][2]),.S(pp52[3][1]),.C_out(pp52[4][0]));
full_adder d6(.A(pp43[2][0]),.B(pp43[2][1]),.C_in(pp43[2][2]),.S(pp52[4][1]),.C_out(pp52[5][0]));
half_adder d7(.A(pp42[3][0]),.B(pp42[3][1]),.S(pp52[5][1]),.C(pp52[6][0]));
half_adder d8(.A(pp42[4][0]),.B(pp42[4][1]),.S(pp52[6][1]),.C(pp52[7][0]));
half_adder d9(.A(pp42[5][0]),.B(pp42[5][1]),.S(pp52[7][1]),.C(pp52[8][0]));
half_adder d10(.A(pp42[6][0]),.B(pp42[6][1]),.S(pp52[8][1]),.C(pp52[9][0]));
half_adder d11(.A(pp42[7][0]),.B(pp42[7][1]),.S(pp52[9][1]),.C(pp52[10][0]));
half_adder d12(.A(pp42[8][0]),.B(pp42[8][1]),.S(pp52[10][1]),.C(pp51[5]));

assign pp51[0] = pp41[0];
assign pp51[1] = pp41[1];
assign pp51[2] = pp41[2];
assign pp51[3] = pp41[3];


wire c[1:11];

half_adder f1(.A(pp52[0][0]),.B(pp52[0][1]),.S(Result[5]),.C(c[1]));
genvar p,q;
generate
    for(p=1;p<11;p=p+1)begin: final_addition
        full_adder f(.A(pp52[p][0]),.B(pp52[p][1]),.C_in(c[p]),.S(Result[5+p]),.C_out(c[p+1]));
    end
    for(q=0;q<5;q=q+1)begin: final_allocation
        assign Result[q] = pp51[q];
    end
endgenerate

endmodule