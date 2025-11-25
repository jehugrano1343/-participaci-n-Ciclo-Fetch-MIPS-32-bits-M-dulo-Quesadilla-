`timescale 1ns/1ns

module Quesadilla (
    input Clk,
    output [31:0] InstQ,
    output [31:0] Dir,
    output [31:0] Dirsig
);

wire [31:0] Resultado;

ADD S1 (
    .op1(Dir),
    .op2(32'd4),
    .Resultado(Resultado)
);

PC PC1 (
    .CLK(Clk),
    .Dirsig(Resultado),
    .Dir(Dir)
);

MemInst MI1 (
    .direccion(Dir[7:0]),
    .instruccion(InstQ)
);

assign Dirsig = Resultado;

endmodule
