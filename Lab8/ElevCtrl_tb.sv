`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/16/2025 04:27:56 PM
// Design Name: 
// Module Name: ElevCtrl_tb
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


module ElevCtrl_tb;

logic clk, rst;

logic [3:0] floorBtn;

logic [1:0] floorSel;

logic door;

ElevCtrl ec(
    .clk,
    .rst,
    .floorBtn,
    .floorSel,
    .door

    );
    
    task test_logic( input [1:0]floorSelT, doorT);
        #1
        assert ( floorSel == floorSelT) else $fatal(1, "floorSel = %b and floorSel should be %b", floorSel, floorSelT);
        assert ( door == doorT) else $fatal(1, "door = %b and door should be %b", door, doorT);
    endtask
    
    always #5 clk = ~clk;

    initial begin
    
    clk = 0;
    rst = 1;
    
    $monitor ("clk:%b rst:%b floorBtn:%b floorSel:%b,door:%b", clk, rst, floorBtn, floorSel, door);
    for (int i = 0; i < 8; ++i)
        @(negedge clk);
        
    $display(" Floor 1 to floor 2");
    rst = 0;    
    floorBtn = 'b0010;
    test_logic ('b00, 'b1);
    @(negedge clk);
    test_logic ('b00, 'b0);
    @(negedge clk);
    test_logic ('b01, 'b0);
    @(negedge clk);
    test_logic ('b01, 'b1);
    
    $display(" Floor 2 to floor 3");
    rst = 0;    
    floorBtn = 'b0100;
    test_logic ('b01, 'b1);    
    @(negedge clk);
    test_logic ('b01, 'b0);
    @(negedge clk);
    test_logic ('b10, 'b0);
    @(negedge clk);
    test_logic ('b10, 'b1);
    
    $display(" Floor 3 to floor 4");
    rst = 0;    
    floorBtn = 'b1000;
    test_logic ('b10, 'b1);
    @(negedge clk);
    test_logic ('b10, 'b0);
    @(negedge clk);
    test_logic ('b11, 'b0);
    @(negedge clk);
    test_logic ('b11, 'b1);
    
    $display(" Floor 4 to floor 3");
    rst = 0;    
    floorBtn = 'b0100;
    test_logic ('b11, 'b1);
    @(negedge clk);
    test_logic ('b11, 'b0);
    @(negedge clk);
    test_logic ('b10, 'b0);
    @(negedge clk);
    test_logic ('b10, 'b1);
    
    $display(" Floor 3 to floor 2");
    rst = 0;    
    floorBtn = 'b0010;
    test_logic ('b10, 'b1);
    @(negedge clk);
    test_logic ('b10, 'b0);
    @(negedge clk);
    test_logic ('b01, 'b0);
    @(negedge clk);
    test_logic ('b01, 'b1);
    
    $display(" Floor 2 to floor 1");
    rst = 0;    
    floorBtn = 'b0001;
    test_logic ('b01, 'b1);
    @(negedge clk);
    test_logic ('b01, 'b0);
    @(negedge clk);
    test_logic ('b00, 'b0);
    @(negedge clk);
    test_logic ('b00, 'b1);
    
    $display(" Floor 1 to floor 2");
    rst = 0;    
    floorBtn = 'b0010;
    test_logic ('b00, 'b1);
    @(negedge clk);
    test_logic ('b00, 'b0);
    @(negedge clk);
    test_logic ('b01, 'b0);
    @(negedge clk);
    test_logic ('b01, 'b1);
    
    $display(" Reset to floor 1");
    rst = 1;
    @(negedge clk);
    test_logic ('b00, 'b1);
    
    $display("@@@Passed\n");
    $finish;

    
    end  
endmodule
