`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/05/2025 04:22:58 PM
// Design Name: 
// Module Name: alu
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module alu(
    input        [7:0] a, //operand
    input        [7:0] b, //operand
    input        [3:0] s, //operation Select
    
    output logic [7:0] r, //the Result value
    output logic       c, //for unsigned Carry
    output logic       v //for signed oVerflow
);

//wire oVerflowAdd = ~a[7] & ~b[7] & r[7] | a[7] & b[7] & ~r[7];
//wire oVerflowSubtract = ~a[7] & b[7] & r[7] | a[7] & ~b[7] & ~r[7];


logic out; //must be logic (or reg) for always blocks

wire [8:0] a9 = {1'h0, a};
wire [8:0] b9 = {1'h0, b};


always_comb begin

    

    r = 0;
    c = 0;
    v = 0;
    
    case(s)
        
        4'b1110: r = a & b;
        4'b1101: r = a | b;
        4'b1100: r = ~a;
        4'b1011: r = a ^ b;
        
        4'b1010: 
        begin
            {c,r} = a9+b9;
            v = ~a[7] & ~b[7] & r[7] | a[7] & b[7] & ~r[7];
            
        end
        
        
        4'b1001:
        
        begin
        
            {c,r} = a9-b9;
            v = ~a[7] & b[7] & r[7] | a[7] & ~b[7] & ~r[7];
        
        end
       
        
        4'b1000: r = a;
        4'b0111: r = (a == 0);
        
    
            
    endcase
    end

endmodule
