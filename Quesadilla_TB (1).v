`timescale 1ns/1ns

module Quesadilla_tb();

    reg Clk;                   
    wire [31:0] InstQ;         
    wire [31:0] Dir;
	wire [31:0] Dirsig;

Quesadilla uut (
    .Clk(Clk),
    .InstQ(InstQ),
    .Dir(Dir),
    .Dirsig(Dirsig)
);

    initial begin
        Clk = 0;
        forever #5 Clk = ~Clk;  
    end

    // Proceso de simulación
    initial begin
        $display("Tiempo | Dir | Dirsig | Instruccion");
        $display("------------------------------------------------");

        #10;
        repeat(6) begin
            #10;
            $display("%4t | %h | %h | %h", $time, Dir, Dirsig, InstQ);
        end

        $stop;
    end

endmodule
