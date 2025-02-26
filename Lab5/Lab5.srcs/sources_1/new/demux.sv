`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/26/2025 05:27:40 PM
// Design Name: 
// Module Name: demux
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


module demux(
    input a, b, c,
    input e,
    output d0, d1, d2, d3, d4, d5, d6, d7
);

    logic log_d0, log_d1, log_d2, log_d3, log_d4, log_d5, log_d6, log_d7;
    decoder demuxsub(.a(a), .b(b), .c(c), .d0(log_d0), .d1(log_d1), .d2(log_d2), .d3(log_d3), .d4(log_d4), .d5(log_d5), .d6(log_d6), .d7(log_d7));
    
    assign d0 = e & log_d0;
    assign d1 = e & log_d1;
    assign d2 = e & log_d2;
    assign d3 = e & log_d3;
    assign d4 = e & log_d4;
    assign d5 = e & log_d5;
    assign d6 = e & log_d6;
    assign d7 = e & log_d7;


endmodule
