`include "src/top.sv"
`timescale 1ns/1ps         // Set tick to 1ns. Set sim resolution to 1ps.

module top_tb;

logic clk = 0;
wire lcd_clk, lcd_den;
wire [4:0] LCD_R, LCD_B;
wire [5:0] LCD_G;


/** declare module(s) below */
top dut                    // declare an inst of top called "dut" (device under test)
(
    .*
);

initial begin
    $dumpfile("build/top.vcd"); // intermediate file for waveform generation
    $dumpvars(0, top_tb);       // capture all signals under top_tb
end

initial begin
    /** testbench logic goes below */
    #1000000;
    $finish;            // end simulation, otherwise it runs indefinitely
end

endmodule
