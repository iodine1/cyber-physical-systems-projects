`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/02/2025 04:43:16 PM
// Design Name: 
// Module Name: SevSegDisplay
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


module SevSegDisplay(
    input [1:0] floorSel,
    input       door,

    output logic [6:0] segments,
    output logic [3:0] select
    );
    
    always_comb begin
    
        if(~door)
            segments = 7'b0100011;
        else
            segments = 7'b1000011;
     
    end
    
    always_comb begin
    
    if (floorSel == 2'b00)
        select = 4'b1110;
    else if (floorSel == 2'b01)
        select = 4'b1101;
    else if (floorSel == 2'b10)
        select = 4'b1011;
    else if (floorSel == 2'b11)
        select = 4'b0111;
    else 
        select = 0;
    
    end
    
endmodule
