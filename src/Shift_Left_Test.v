`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   11:58:20 04/18/2022
// Design Name:   Shift_Left
// Module Name:   Shift_Left_Test.v
// Project Name:  Mips_Single_Cycle
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: Shift_Left
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module Shift_Left_Test;

	// Inputs
	reg [31:0] inputt;

	// Outputs
	wire [31:0] outputt;

	// Instantiate the Unit Under Test (UUT)
	Shift_Left uut (
		.inputt(inputt), 
		.outputt(outputt)
	);

	initial begin
		// Initialize Inputs
		inputt = 0;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here
		inputt = 1; #100;
		inputt = 2; #100;
		inputt = 4; #100;

	end
      
endmodule

