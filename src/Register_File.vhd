----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    12:41:30 03/28/2022 
-- Design Name: 
-- Module Name:    Register_File - Behavioral 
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

entity Register_File is
    Port ( readReg1Num : in  STD_LOGIC_VECTOR (4 downto 0);
           readReg2Num : in  STD_LOGIC_VECTOR (4 downto 0);
           writeRegNum : in  STD_LOGIC_VECTOR (4 downto 0);
           writeData : in  STD_LOGIC_VECTOR (31 downto 0);
           regWrite : in  STD_LOGIC;
           readData1 : out  STD_LOGIC_VECTOR (31 downto 0);
           readData2 : out  STD_LOGIC_VECTOR (31 downto 0);
           clk : in  STD_LOGIC);
end Register_File;

architecture Behavioral of Register_File is
	type registerFile is array (0 to 31) of std_logic_vector(31 downto 0);
	signal registers: registerFile := (
		x"00000000", x"00000000",
		x"00000000", x"00000000",
		x"00000005", x"00000007",
		x"00000000", x"00000000",
		x"00000000", x"00000000",
		x"00000000", x"00000000",
		x"00000000", x"00000000",
		x"00000000", x"00000000",
		x"00000000", x"00000000",
		x"00000000", x"00000000",
		x"00000000", x"00000000",
		x"00000000", x"00000000",
		x"00000000", x"00000000",
		x"00000000", x"00000000",
		x"00000000", x"00000000",
		x"00000000", x"00000000"
	);

begin
	process(regWrite, clk, readReg1Num, readReg2Num, writeRegNum, writeData)
	begin
		readData1 <= registers(to_integer(unsigned(readReg1Num)));
		readData2 <= registers(to_integer(unsigned(readReg2Num)));
		if rising_edge(clk) and regWrite= '1' then
			registers(to_integer(unsigned(WriteRegNum))) <= writeData;
		end if;
	end process;

end Behavioral;

