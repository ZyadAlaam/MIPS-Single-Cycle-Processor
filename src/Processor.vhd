----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    12:03:27 04/18/2022 
-- Design Name: 
-- Module Name:    Processor - Behavioral 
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

entity Processor is
    Port ( clock : in  STD_LOGIC);
end Processor;

architecture Behavioral of Processor is

-- Mux 32 bits
component Mux32 is
    Port ( in1 : in  STD_LOGIC_VECTOR (31 downto 0);
           in2 : in  STD_LOGIC_VECTOR (31 downto 0);
           s : in  STD_LOGIC;
           outt : out  STD_LOGIC_VECTOR (31 downto 0));
end component;

-- Adder
component Adder is
    Port ( input1 : in  STD_LOGIC_VECTOR (31 downto 0);
           input2 : in  STD_LOGIC_VECTOR (31 downto 0);
           outputt : out  STD_LOGIC_VECTOR (31 downto 0));
end component;

--Shift Left
component Shift_Left is
    Port ( inputt : in  STD_LOGIC_VECTOR (31 downto 0);
           outputt : out  STD_LOGIC_VECTOR (31 downto 0));
end component;

--Adder4
component Adder4 is
    Port ( in1 : in  STD_LOGIC_VECTOR (31 downto 0);
           outt : out  STD_LOGIC_VECTOR (31 downto 0));
end component;

--ALU Control Unit
component Control_Unit is
    Port ( Operation : in  STD_LOGIC_VECTOR (5 downto 0);
           AluSrc : out  STD_LOGIC;
           RegDst : out  STD_LOGIC;
           MemtoReg : out  STD_LOGIC;
           RegWrite : out  STD_LOGIC;
           MemRead : out  STD_LOGIC;
           MemWrite : out  STD_LOGIC;
           Branch : out  STD_LOGIC;
           AluOp : out  STD_LOGIC_VECTOR (1 downto 0));
end component;

--Register File
component Register_File is
    Port ( readReg1Num : in  STD_LOGIC_VECTOR (4 downto 0);
           readReg2Num : in  STD_LOGIC_VECTOR (4 downto 0);
           writeRegNum : in  STD_LOGIC_VECTOR (4 downto 0);
           writeData : in  STD_LOGIC_VECTOR (31 downto 0);
           regWrite : in  STD_LOGIC;
           readData1 : out  STD_LOGIC_VECTOR (31 downto 0);
           readData2 : out  STD_LOGIC_VECTOR (31 downto 0);
           clk : in  STD_LOGIC);
end component;

--Mux 5 bits
component Mux5 is
    Port ( in1 : in  STD_LOGIC_VECTOR (4 downto 0);
           in2 : in  STD_LOGIC_VECTOR (4 downto 0);
           s : in  STD_LOGIC;
           outt : out  STD_LOGIC_VECTOR (4 downto 0));
end component;

--Sign extend
component Sign_Extend is
    Port ( inputt : in  STD_LOGIC_VECTOR (15 downto 0);
           outputt : out  STD_LOGIC_VECTOR (31 downto 0));
end component;

--PC
component PC is
    Port ( inputt : in  STD_LOGIC_VECTOR (31 downto 0);
           clk : in  STD_LOGIC;
           outputt : out  STD_LOGIC_VECTOR (31 downto 0));
end component;

--Instruction Memory
component InstructionMemory is
 Port ( Address : in  STD_LOGIC_VECTOR (31 downto 0);
           clk : in  STD_LOGIC;
           Instruction : out  STD_LOGIC_VECTOR (31 downto 0));
end component;

--ALU Control
component ALU_Control_Unit is
    Port ( funcField : in  STD_LOGIC_VECTOR (5 downto 0);
           AluOp : in  STD_LOGIC_VECTOR (1 downto 0);
           AluOperation : out  STD_LOGIC_VECTOR (3 downto 0));
end component;

--ALU
component ALU is
    Port ( A : in  STD_LOGIC_VECTOR (31 downto 0);
           B : in  STD_LOGIC_VECTOR (31 downto 0);
           aluOp : in  STD_LOGIC_VECTOR (3 downto 0);
           aluRes : out  STD_LOGIC_VECTOR (31 downto 0);
           zeroFlag : out  STD_LOGIC);
end component;

--Data Memory
component Data_Memory is
    Port ( addr : in  STD_LOGIC_VECTOR (31 downto 0);
           w_data : in  STD_LOGIC_VECTOR (31 downto 0);
           r_data : out  STD_LOGIC_VECTOR (31 downto 0);
           mem_w : in  STD_LOGIC;
           mem_r : in  STD_LOGIC;
           clk : in  STD_LOGIC);
end component;

--SIGNALS
signal a4_out: STD_LOGIC_VECTOR (31 downto 0);--Input for mux and adder
signal shl_out_adder_in2: STD_LOGIC_VECTOR (31 downto 0);
signal adder_out_mux_in: STD_LOGIC_VECTOR (31 downto 0);
signal sign_out: STD_LOGIC_VECTOR (31 downto 0);
signal pc_out: STD_LOGIC_VECTOR (31 downto 0);
signal inst_mem_out: STD_LOGIC_VECTOR (31 downto 0);

-- Control signals
signal control_regdst: STD_LOGIC;
signal control_branch: STD_LOGIC;
signal control_memread: STD_LOGIC;
signal control_memtoreg: STD_LOGIC;
signal control_aluop: STD_LOGIC_VECTOR (1 downto 0);
signal control_memwrite: STD_LOGIC;
signal control_alusrc: STD_LOGIC;
signal control_regwrite: STD_LOGIC;

--Register file signals
signal regfile_readd1_alu_in: STD_LOGIC_VECTOR (31 downto 0);
signal regfile_redd2_mux3_in: STD_LOGIC_VECTOR (31 downto 0);
signal mux2_out_writed_in: STD_LOGIC_VECTOR (31 downto 0);

--Mux5 signals
signal mux5_out_writereg_in: STD_LOGIC_VECTOR (4 downto 0);

--ALU signals
signal mux3_out_alu_in: STD_LOGIC_VECTOR (31 downto 0); 
signal alu_zero: STD_LOGIC;
signal aluctrl_out_alu_in: STD_LOGIC_VECTOR (3 downto 0);
signal aluresult_out: STD_LOGIC_VECTOR (31 downto 0);

--Data Memory signals
signal datamem_readd: STD_LOGIC_VECTOR (31 downto 0);

--Mux Signals
signal mux1_out_pc_in: STD_LOGIC_VECTOR (31 downto 0);
	

begin

--Mux after data memory
Mux2: Mux32 port map(
	in1 => aluresult_out,
	in2 => datamem_readd,
	s => control_memtoreg,
	outt => mux2_out_writed_in
);

--Data memory
DM: Data_Memory port map(
	addr => aluresult_out,
	w_data=> regfile_redd2_mux3_in,
	r_data => datamem_readd,
	mem_w => control_memwrite,
	mem_r => control_memread,
	clk => clock
);

--ALU
ALU: ALU port map(
	A => regfile_readd1_alu_in,
	B => mux3_out_alu_in,
	aluOp => aluctrl_out_alu_in,
	aluRes => aluresult_out,
	zeroFlag => alu_zero
);

--ALU Control
ALU_Ctrl: ALU_Control_Unit port map(
	funcField => inst_mem_out (5 downto 0),
	AluOp => control_aluop,
	AluOperation => aluctrl_out_alu_in (3 downto 0)
);

--Program counter
PC: PC port map(
	inputt => mux1_out_pc_in,
	clk => clock,
	outputt => pc_out
);

--Mux after register file
Mux3: Mux32 port map(
	in1 => regfile_redd2_mux3_in,
	in2 => sign_out,
	s => control_alusrc,
	outt => mux3_out_alu_in
);

--Sign Extend
SE: Sign_Extend port map(
	inputt => inst_mem_out (15 downto 0),
	outputt => sign_out
);

--Register File
RF: Register_File port map(
	readReg1Num => inst_mem_out (25 downto 21),
	readReg2Num => inst_mem_out (20 downto 16),
	writeRegNum => mux5_out_writereg_in,
	writeData => mux2_out_writed_in,
	regWrite => control_regwrite,
	readData1 => regfile_readd1_alu_in,
	readData2 => regfile_redd2_mux3_in,
	clk => clock
);

--Mux 5 bits
Mux5_1: Mux5 port map(
	in1 => inst_mem_out (20 downto 16),
	in2 => inst_mem_out (15 downto 11),
	s => control_regdst,
	outt => mux5_out_writereg_in
);

-- Control Unit
CU: Control_Unit port map(
	Operation => inst_mem_out(31 downto 26),
	RegDst => control_regdst,
	Branch => control_branch,
	MemRead => control_memread,
	MemtoReg => control_memtoreg,
	AluOp => control_aluop,
	MemWrite => control_memwrite,
	AluSrc => control_alusrc,
	RegWrite => control_regwrite
);

--Adderr
aderrr: Adder port map(
	input1 => a4_out,
	input2 => shl_out_adder_in2,
	outputt => adder_out_mux_in
);

--Shift left
shl: Shift_Left port map(
	inputt => sign_out,
	outputt => shl_out_adder_in2
);

--Mux after adder
Mux1: Mux32 port map(
	in1 => a4_out,
	in2 => adder_out_mux_in,
	s => alu_zero AND control_branch,
	outt => mux1_out_pc_in

);

-- Adder + 4
Adderr4 : Adder4 port map(
	in1 => pc_out,
	outt => a4_out
);

--Instruction Memory
IM: InstructionMemory port map(
	Address => pc_out,
	clk => clock,
	Instruction => inst_mem_out (31 downto 0)
);

end Behavioral;

