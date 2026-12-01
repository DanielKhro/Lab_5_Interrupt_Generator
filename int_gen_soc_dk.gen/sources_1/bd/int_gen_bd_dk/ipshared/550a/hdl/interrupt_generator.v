`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/23/2026 02:57:46 PM
// Design Name: 
// Module Name: interrupt_generator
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


module interrupt_generator(
    input sys_clk,  // System Clock
    input sys_rst,  // System Reset
    input int_en,   // Interrupt Enable Signal 
    input int_clr,  // Interrupt Clear Control Signal
    input sig_in,   // Generic Input, new event has occurred
    
    output reg int_out // Level-Triggered Interrupt Output 
    );
    
    reg prev_in;
    
always @(posedge sys_clk) begin
    
    if (sys_rst) begin
        int_out <= 1'b0;
        prev_in <= 1'b0;
    end else begin
        prev_in <= sig_in; // Grabbing rising edge :0
        if(int_clr || ~int_en) begin
            int_out <= 1'b0;
            end
        else if(sig_in && ~prev_in) begin
            int_out <= 1;
            end
        
        
    end
end
endmodule
