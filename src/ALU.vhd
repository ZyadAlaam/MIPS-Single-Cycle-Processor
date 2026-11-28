----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    12:42:26 03/07/2022 
-- Design Name: 
-- Module Name:    ALU - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ALU is
    Port ( A : in  STD_LOGIC_VECTOR (31 downto 0);
           B : in  STD_LOGIC_VECTOR (31 downto 0);
           aluOp : in  STD_LOGIC_VECTOR (3 downto 0);
           aluRes : out  STD_LOGIC_VECTOR (31 downto 0);
           zeroFlag : out  STD_LOGIC);
end ALU;

architecture Behavioral of ALU is

begin
process(A, B, aluOp)
begin

	if (A=B) then
		zeroFlag <= '1';
	else
		zeroFlag <= '0';
	end if;
	
	if aluOp = "0000" then
		aluRes <= A and B;
	elsif aluOp = "0001" then
		aluRes <= A or B;
	elsif aluOp = "0010" then
		aluRes <= std_logic_vector(unsigned(A) + unsigned(B));
	elsif aluOp = "0110" then
		aluRes <= std_logic_vector(unsigned(A) - unsigned(B));
	elsif aluOp = "0111" then
		if unsigned(A) < unsigned(B) then
			aluRes <= x"00000001";	
		else
			aluRes <= x"00000000";
		end if;
	elsif aluOp = "1100" then
		aluRes <= A nor B;
	else
		aluRes <= x"00000000";
	end if;

end process;

end Behavioral;

