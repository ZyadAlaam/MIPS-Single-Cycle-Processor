`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   13:09:05 03/07/2022
// Design Name:   ALU
// Module Name:   ALU_Test.v
// Project Name:  Mips_Single_Cycle
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: ALU
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module ALU_Test;

	// Inputs
	reg [31:0] A;
	reg [31:0] B;
	reg [3:0] aluOp;

	// Outputs
	wire [31:0] aluRes;
	wire zeroFlag;

	// Instantiate the Unit Under Test (UUT)
	ALU uut (
		.A(A), 
		.B(B), 
		.aluOp(aluOp), 
		.aluRes(aluRes), 
		.zeroFlag(zeroFlag)
	);

	initial begin
		// Initialize Inputs
		A = 0;
		B = 0;
		aluOp = 0;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here


		A= 7;
		B= 5;
		aluOp=0; #100; //and
		aluOp=1; #100; //or
		aluOp=2; #100; //add
		aluOp=6; #100; //subtract
		aluOp=7; #100; //set less than
		aluOp=12; #100; //nor
		
		B= 8; #100;
		aluOp=7; #100;
		
	end
      
endmodule

