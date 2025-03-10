`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/05/2025 04:29:59 PM
// Design Name: 
// Module Name: alu_tb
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


module alu_tb();
    logic [7:0] a, b, r; 
    logic [3:0] s;
    logic c, v; 
    
    //logic (or 'reg') for module inputs
   
   
   
    //
    // connect our module for testing
    // This is sometimes called a DUT - Device Under Test
    //
    alu alu0(
        .a(a),
        .b(b),
        .c(c),
        .r(r),
        .s(s),
        .v(v)
    );
    
    task alu_test;
    
        //input [7:0] aT, bT, rT;
        //input [3:0] sT;
        //input cT, vT;
        
        input [7:0] aT;
        input [7:0] bT;
        input [3:0] sT;
        input [7:0] rT;
        input cT;
        input vT;
        
        #5
        begin
        
        
            a = aT;
            b = bT;
            s = sT;
            #5
        
            assert (r == rT && c == cT && v == vT)
                else $fatal(1, "alu0(%b,%b,%b,%b,%b,%b) failed!", a,b,s,r,c,v);
                
        end
    endtask
            
    initial begin
    
        a = 0;
        b = 0;
        s = 0;
        
        #10
        
        $monitor("%h%h%h",r,c,v);
        
        #5
        
        alu_test(8'b00000000, 8'b00000000, 4'b0000, 8'b00000000, 1'b0, 1'b0);
        
        alu_test(8'b00000000, 8'b00000000, 4'b1110, 8'b00000000, 1'b0, 1'b0);
        alu_test(8'b11111111, 8'b11111111, 4'b1110, 8'b11111111, 1'b0, 1'b0);
        alu_test(8'b11111111, 8'b00000000, 4'b1110, 8'b00000000, 1'b0, 1'b0);
        
        alu_test(8'b00000000, 8'b00000000, 4'b1101, 8'b00000000, 1'b0, 1'b0);
        alu_test(8'b11111111, 8'b11111111, 4'b1101, 8'b11111111, 1'b0, 1'b0);
        alu_test(8'b11111111, 8'b00000000, 4'b1101, 8'b11111111, 1'b0, 1'b0);
        
        alu_test(8'b00000000, 8'b00000000, 4'b1100, 8'b11111111, 1'b0, 1'b0);
        alu_test(8'b11111111, 8'b00000000, 4'b0000, 8'b00000000, 1'b0, 1'b0);
        
        
        alu_test(8'b00000000, 8'b00000000, 4'b1011, 8'b00000000, 1'b0, 1'b0);
        alu_test(8'b11111111, 8'b00000000, 4'b1011, 8'b11111111, 1'b0, 1'b0);
        alu_test(8'b11111111, 8'b11111111, 4'b1011, 8'b00000000, 1'b0, 1'b0);
        
        alu_test(8'b00000000, 8'b00000000, 4'b1010, 8'b00000000, 1'b0, 1'b0);
        alu_test(8'b11111111, 8'b11111111, 4'b1010, 8'b11111110, 1'b1, 1'b0);
        alu_test(8'b11111111, 8'b00000000, 4'b1010, 8'b11111111, 1'b0, 1'b0);
        
        alu_test(8'b00000000, 8'b00000000, 4'b1001, 8'b00000000, 1'b0, 1'b0);
        alu_test(8'b11111111, 8'b00000000, 4'b1001, 8'b11111111, 1'b0, 1'b0);
        alu_test(8'b11111111, 8'b11111111, 4'b1001, 8'b00000000, 1'b0, 1'b0);
        
        alu_test(8'b00000000, 8'b00000000, 4'b1000, 8'b00000000, 1'b0, 1'b0);
        alu_test(8'b11111111, 8'b00000000, 4'b1000, 8'b11111111, 1'b0, 1'b0);

        alu_test(8'b00000000, 8'b00000000, 4'b0111, 8'b00000001, 1'b0, 1'b0);
        alu_test(8'b11111111, 8'b00000000, 4'b0111, 8'b00000000, 1'b0, 1'b0);
        
        
        
    
 
       
        $display("@@@Passed");
        $finish;
    end
endmodule