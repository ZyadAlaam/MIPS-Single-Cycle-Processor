`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   11:56:31 04/18/2022
// Design Name:   Sign_Extend
// Module Name:   Sign_Extend_Test.v
// Project Name:  Mips_Single_Cycle
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: Sign_Extend
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module Sign_Extend_Test;

	// Inputs
	reg [15:0] inputt;

	// Outputs
	wire [31:0] outputt;

	// Instantiate the Unit Under Test (UUT)
	Sign_Extend uut (
		.inputt(inputt), 
		.outputt(outputt)
	);

	initial begin
		// Initialize Inputs
		inputt = 0;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here
		inputt= 1; #100;

	end
      
endmodule

