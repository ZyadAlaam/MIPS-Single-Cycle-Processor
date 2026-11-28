`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   13:06:07 03/14/2022
// Design Name:   ALU_Control_Unit
// Module Name:   Alu-ControlUnit_Test.v
// Project Name:  Mips_Single_Cycle
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: ALU_Control_Unit
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module Alu_ControlUnit_Test;

	// Inputs
	reg [5:0] funcField;
	reg [1:0] AluOp;

	// Outputs
	wire [3:0] AluOperation;

	// Instantiate the Unit Under Test (UUT)
	ALU_Control_Unit uut (
		.funcField(funcField), 
		.AluOp(AluOp), 
		.AluOperation(AluOperation)
	);

	initial begin
		// Initialize Inputs
		funcField = 0;
		AluOp = 0;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here
		AluOp = 1; #100; //0110
		AluOp = 2; #100; //0010
		funcField = 2; #100; //0110
		funcField = 4; #100; //0000
		funcField = 5; #100; //0001
		funcField = 10; #100; //0111
		AluOp = 3; #100; //0111
		funcField = 2; #100; //0110

	end
      
endmodule

