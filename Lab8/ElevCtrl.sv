`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/02/2025 04:42:10 PM
// Design Name: 
// Module Name: ElevCtrl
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


module ElevCtrl(
    input       clk, //clock
    input       rst, //reset
    input [3:0] floorBtn,

    output logic [1:0] floorSel,
    output logic       door
    );
    
    logic [3:0] floordest;
    
    enum { F1O, F1C, F2C, F2O, F3C, F3O, F4C, F4O } state, nextState;
    always_ff @(posedge clk) begin
        //reset is the only if() case we suggest in always_ff
        if (rst)
            state <= F1O; //add a reset case
        else
            state <= nextState; //non-blocking
    end
    always_comb begin
//        nextState = state;

        case(state)
            F1O: begin
                floorSel = 2'b00;
                door = 1'b1;            
                floordest = floorBtn;               
                if(floordest == 4'b0010 || floordest == 4'b0100 || floordest == 4'b1000)
                    nextState = F1C;
                else
                    nextState = F1O;
            end
            F1C: begin
                floorSel = 2'b00;
                door = 1'b0;
                if(floordest != 4'b0001)
                    nextState = F2C;
                else
                    nextState = F1O;
            end
            F2O: begin
                floorSel = 2'b01;
                door = 1'b1;
                floordest = floorBtn;
                if(floordest != 4'b0010 && floordest != 4'b0000)
                    nextState = F2C;
                else
                    nextState = F2O;
            end
            F2C: begin
                floorSel = 2'b01;
                door = 1'b0;
                if(floordest > 4'b0010)
                    nextState = F3C;
                else if(floordest < 4'b0010)
                    nextState = F1C;
                else
                    nextState = F2O;
            end
            F3O: begin
                floorSel = 2'b10;
                door = 1'b1;
                floordest = floorBtn;
                if(floordest != 4'b0100 && floordest != 4'b0000)
                    nextState = F3C;
                else
                    nextState = F3O;
            end
            F3C: begin
                floorSel = 2'b10;
                door = 1'b0;
                if(floordest < 4'b0100)
                    nextState = F2C;
                else if(floordest == 4'b1000)
                    nextState = F4C;
                else
                    nextState = F3O;
            end
            F4O: begin
                floorSel = 2'b11;
                door = 1'b1;
                floordest = floorBtn;
                if(floordest != 4'b1000 && floordest != 4'b0000)
                    nextState = F4C;
                else
                    nextState = F4O;
            end
            F4C: begin
                floorSel = 2'b11;
                door = 1'b0;
                if(floordest == 4'b1000)
                    nextState = F4O;
                else
                    nextState = F3C;
            end

            default: begin
                nextState = F1O;
            end
        endcase
    end
endmodule


