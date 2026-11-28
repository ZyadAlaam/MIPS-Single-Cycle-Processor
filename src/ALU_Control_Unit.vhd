----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    12:42:52 03/14/2022 
-- Design Name: 
-- Module Name:    ALU_Control_Unit - Behavioral 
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
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ALU_Control_Unit is
    Port ( funcField : in  STD_LOGIC_VECTOR (5 downto 0);
           AluOp : in  STD_LOGIC_VECTOR (1 downto 0);
           AluOperation : out  STD_LOGIC_VECTOR (3 downto 0));
end ALU_Control_Unit;

architecture Behavioral of ALU_Control_Unit is
SIGNAL func : std_logic_vector (3 DOWNTO 0);
begin
	func <= funcField (3 downto 0);
	process(funcField, AluOp, func)
	begin
		if(AluOp = "00") then
			AluOperation <= "0010";
		elsif (AluOp = "01") then
			AluOperation <= "0110";
		elsif (AluOp = "10") then
			if (func = "0000") then
				AluOperation <= "0010";
			elsif (func = "0010") then
				AluOperation <= "0110";
			elsif (func = "0100") then
				AluOperation <= "0000";
			elsif (func = "0101") then
				AluOperation <= "0001";
			elsif (func = "1010") then
				AluOperation <= "0111";
			end if;
			elsif (AluOp = "11") then
				if (func = "0010") then
					AluOperation <= "0110";
				elsif (func = "1010") then
					AluOperation <= "0111";
				end if;
		end if;
end process;

end Behavioral;

