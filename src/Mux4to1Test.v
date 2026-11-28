`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   13:09:05 02/28/2022
// Design Name:   Mux4To1
// Module Name:   Mux4to1Test.v
// Project Name:  Mips_Single_Cycle
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: Mux4To1
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module Mux4to1Test;

	// Inputs
	reg I0;
	reg I1;
	reg I2;
	reg I3;
	reg S0;
	reg S1;

	// Outputs
	wire Z;

	// Instantiate the Unit Under Test (UUT)
	Mux4To1 uut (
		.I0(I0), 
		.I1(I1), 
		.I2(I2), 
		.I3(I3), 
		.S0(S0), 
		.S1(S1), 
		.Z(Z)
	);

	initial begin

	I0=1; I1=0; I2=0; I3=0; S0=0; S1=0; #100;
	I0=0; I1=1; I2=0; I3=0; S0=1; S1=0; #100;
	I0=0; I1=0; I2=1; I3=0; S0=0; S1=1; #100;
	I0=0; I1=0; I2=0; I3=1; S0=1; S1=1; #100;
	I0=0; I1=0; I2=0; I3=0; S0=0; S1=0; #100;

	end
      
endmodule

