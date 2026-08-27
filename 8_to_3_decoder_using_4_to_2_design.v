// 2-to-4 Decoder
module decoder2to4(
    input [1:0] A,
    input En,
    output [3:0] Y
);

assign Y[0] = En & ~A[1] & ~A[0];
assign Y[1] = En & ~A[1] &  A[0];
assign Y[2] = En &  A[1] & ~A[0];
assign Y[3] = En &  A[1] &  A[0];

endmodule
module decoder3to8(
    input [2:0] A,
    input En,
    output [7:0] Y
);
wire [3:0] Y0;
wire [3:0] Y1;
decoder2to4 d0 (.A(A[1:0]),.En(En & ~A[2]),.Y(Y0));
decoder2to4 d1 (.A(A[1:0]),.En(En & A[2]),.Y(Y1));
assign Y[3:0] = Y0;
assign Y[7:4] = Y1;
endmodule