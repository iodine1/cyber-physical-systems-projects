`timescale 1ns / 1ps
module testbench;

    logic clk, rst, up_down, enable;
    logic [1:0] count;

    saturating_counter sc(
        .clk,
        .rst,
        .up_down,
        .enable,
        .count
    );

    task test_logic( input [1:0]countT);
        #1 //let input changes settle
        assert( count == countT) else $fatal(1, "count = %b and count should be %b", count, countT);
    endtask

    //inverts the clock signal for 100MHz clock
    always #5 clk = ~clk;

    initial begin
    // set initial values for clk and reset
    // Always start with rst = 1 for at least 1 clock cycle

    clk = 0;
    rst = 1;

    $monitor ("clk:%b rst:%b up_down:%b enable:%b count:%b", clk, rst, up_down, enable, count);

    // wait a few clock cycles
    // and then clear reset
    for (int i = 0; i < 8; ++i)
        @(negedge clk);

    $display(" stay at STATE_ZERO");
    rst = 1;
    up_down = 1;
    enable = 0;
    test_logic ('b00); //mealy-type test
    @(negedge clk);
    test_logic ('b00); //moore-type test
    
    $display(" transition to STATE_ONE from ZERO");
    rst = 0;
    up_down = 1;
    enable = 1;
    test_logic ('b00); //mealy-type test
    @(negedge clk);
    test_logic ('b01); //moore-type test
    
    $display(" stay at STATE_ONE");
    rst = 0;
    up_down = 1;
    enable = 0;
    test_logic ('b01); //mealy-type test
    @(negedge clk);
    test_logic ('b01); //moore-type test
    

    $display(" transition to STATE_TWO from ONE");
    rst = 0;
    up_down = 1;
    enable = 1;
    test_logic ('b01); //mealy-type test
    @(negedge clk);
    test_logic (2'b10); //moore-type test
    
    
    $display(" stay at STATE_TWO");
    rst = 0;
    up_down = 0;
    enable = 0;
    test_logic ('b10); //mealy-type test
    @(negedge clk);
    test_logic ('b10); //moore-type test
    
    $display(" transition to STATE_THREE from TWO");
    rst = 0;
    up_down = 1;
    enable = 1;
    test_logic ('b10); //mealy-type test
    @(negedge clk);
    test_logic ('b11); //moore-type test
    
    $display(" stay at STATE_THREE");
    rst = 0;
    up_down = 1;
    enable = 0;
    test_logic ('b11); //mealy-type test
    @(negedge clk);
    test_logic ('b11); //moore-type test
    
    $display(" transition to STATE_TWO from THREE");
    rst = 0;
    up_down = 0;
    enable = 1;
    test_logic ('b11); //mealy-type test
    @(negedge clk);
    test_logic ('b10); //moore-type test
    
    $display(" transition to STATE_ONE from TWO");
    rst = 0;
    up_down = 0;
    enable = 1;
    //test_logic ('b10); //mealy-type test
    @(negedge clk);
    test_logic ('b01); //moore-type test
    
    $display(" transition to STATE_IDLE from STATE_ONE");
    rst = 0;
    up_down = 0;
    enable = 1;
    //test_logic ('b01); //mealy-type test
    @(negedge clk);
    test_logic ('b00); //moore-type test
    
    $display(" transition to STATE_ONE from ZERO");
    rst = 0;
    up_down = 1;
    enable = 1;
    test_logic ('b00); //mealy-type test
    @(negedge clk);
    test_logic ('b01); //moore-type test
    
    $display(" transition to STATE_IDLE");
    rst = 1;
    up_down = 0;
    enable = 1;
    //test_logic ('b01); //mealy-type test
    @(negedge clk);
    test_logic ('b00); //moore-type test
    
    
    $display("@@@Passed\n");
    $finish;

    end
endmodule
