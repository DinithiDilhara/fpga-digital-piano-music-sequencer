`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 03:00:16 PM
// Design Name: 
// Module Name: tb_digital_piano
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

module tb_digital_piano;

    reg clk;
    reg reset;
    reg [7:0] buttons;

    wire audio_out;
    wire audio_sd;

    // Instantiate the top module
    digital_piano_top uut (
        .clk(clk),
        .reset(reset),
        .buttons(buttons),
        .audio_out(audio_out),
        .audio_sd(audio_sd)
    );

    // 100 MHz clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test different piano keys
    initial begin

        // Initial conditions
        reset = 1;
        buttons = 8'b11111111;

        #100;
        reset = 0;

        // C4
        buttons = 8'b11111110;
        #20000000;

        // D4
        buttons = 8'b11111101;
        #20000000;

        // E4
        buttons = 8'b11111011;
        #20000000;

        // F4
        buttons = 8'b11110111;
        #20000000;

        // G4
        buttons = 8'b11101111;
        #20000000;

        // A4
        buttons = 8'b11011111;
        #20000000;

        // B4
        buttons = 8'b10111111;
        #20000000;

        // C5
        buttons = 8'b01111111;
        #20000000;

        // Stop
        buttons = 8'b11111111;
        #1000;

        $finish;
    end

endmodule
