module tb;
reg [2:0] A;
reg En;
wire [7:0] Y;
decoder3to8 uut (.A(A),.En(En),.Y(Y));
initial begin
    En = 1;

    A = 3'b000; #10;
    A = 3'b001; #10;
    A = 3'b010; #10;
    A = 3'b011; #10;
    A = 3'b100; #10;
    A = 3'b101; #10;
    A = 3'b110; #10;
    A = 3'b111; #10;

    $finish;
end

endmodul