`timescale 1ns/1ns

module MemInst (
    input  [7:0] direccion,
    output [31:0] instruccion 
);

reg [7:0] Memoria[0:63];      

initial begin
    $readmemb("Instruccion.txt", Memoria);
end

assign instruccion = { 
    Memoria[direccion],
    Memoria[direccion + 8'd1],
    Memoria[direccion + 8'd2],
    Memoria[direccion + 8'd3]
};

endmodule
