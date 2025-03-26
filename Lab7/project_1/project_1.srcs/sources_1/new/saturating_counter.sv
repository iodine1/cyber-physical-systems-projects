`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/12/2025 05:29:59 PM
// Design Name: 
// Module Name: saturating_counter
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


module saturating_counter(
    
input clk,
input rst,
input enable,
input up_down, //1 for up, 0 for down
output logic [1:0] count

    );
    
//STATE NAMES
    // States can be named whatever you want.
    enum { STATE_ZERO, STATE_ONE, STATE_TWO, STATE_THREE } state, nextState;

    //sequential block, uses Flip-Flops
    // This always uses Non-Blocking (<=) assignments
    always_ff @(posedge clk) begin
        //reset is the only if() case we suggest in always_ff
        if (rst)
            state <= STATE_ZERO; //add a reset case\
        else
            state <= nextState; //non-blocking

    end

    //combinational logic block
    //This always uses blocking (=) assignments
    //You need a default value for everything assigned
    // to avoid inferring a latch
    always_comb begin

        //defaults        
        nextState = state; 
        count = 2'b00;

//        bar = 'h0; //DO NOT FORGET DEFAULTS
//        foo = 'h0; //DO NOT FORGET DEFAULTS

        case(state)
            STATE_ZERO: begin 
                count = 2'b00;
                //only transition to STATE_ONE if x is true
                if (enable == 1 && up_down == 1)
                nextState = STATE_ONE; //blocking
                
                else //optional, handed by default
                nextState = STATE_ZERO; //blocking
                
                end 
                
            STATE_ONE: begin
                count = 2'b01;
                if (enable && up_down)
                nextState = STATE_TWO; //blocking
                
                else if (enable && ~up_down)
                nextState = STATE_ZERO;
                
                else //optional, handed by default
                nextState = STATE_ONE; //blocking
                
                end
                
            STATE_TWO: begin
                
                count = 2'b10;
            
                if (enable == 1 && up_down == 1)
                nextState = STATE_THREE; //blocking
                
                else if (enable == 1 && up_down == 0)
                nextState = STATE_ONE;
                
                else //optional, handed by default
                nextState = STATE_TWO; //blocking
                
                end 
                
            STATE_THREE: begin
            
                count = 2'b11;
            
                if (enable == 1 && up_down == 0)
                nextState = STATE_TWO; //blocking
                
                
                else //optional, handed by default
                nextState = STATE_THREE; //blocking
                
                end
             
            default: nextState = state; //case-default
        endcase
    end
endmodule