`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   13:08:09 03/21/2022
// Design Name:   Control_Unit
// Module Name:   Control_Unit_Test.v
// Project Name:  Mips_Single_Cycle
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: Control_Unit
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module Control_Unit_Test;

	// Inputs
	reg [5:0] Operation;

	// Outputs
	wire AluSrc;
	wire RegDst;
	wire MemtoReg;
	wire RegWrite;
	wire MemRead;
	wire MemWrite;
	wire Branch;
	wire [1:0] AluOp;

	// Instantiate the Unit Under Test (UUT)
	Control_Unit uut (
		.Operation(Operation), 
		.AluSrc(AluSrc), 
		.RegDst(RegDst), 
		.MemtoReg(MemtoReg), 
		.RegWrite(RegWrite), 
		.MemRead(MemRead), 
		.MemWrite(MemWrite), 
		.Branch(Branch), 
		.AluOp(AluOp)
	);

	initial begin
		// Initialize Inputs
		Operation = 0;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here

		Operation= 6'b100011; #100;
		Operation= 6'b101011; #100;
		Operation= 6'b000100; #100;
		
		
	end
      
endmodule

