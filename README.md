# MIPS Single-Cycle Processor

A 32-bit MIPS processor designed and simulated as an undergraduate Computer Architecture project in May 2022. The project implements a modular single-cycle datapath and control logic using VHDL, with VHDL and Verilog testbenches developed in Xilinx ISE / ISim.

**Technologies:** VHDL · Verilog · Xilinx ISE · ISim · Digital Logic · Computer Architecture

## Architecture

The processor integrates instruction fetch, decode, execution, memory access and register write-back in a single-cycle design. The original implementation uses both clock edges for internal updates.

```mermaid
flowchart LR
    PC[Program counter] --> IM[Instruction memory]
    IM --> CU[Control unit]
    IM --> RF[Register file]
    IM --> SE[Sign extension]
    CU --> AC[ALU control]
    AC --> ALU[ALU]
    RF --> ALU
    SE --> MUX[Operand multiplexer]
    RF --> MUX
    MUX --> ALU
    ALU --> DM[Data memory]
    ALU --> WB[Write-back multiplexer]
    DM --> WB
    WB --> RF
    PC --> ADD[PC + 4 and branch address]
    SE --> ADD
    ALU --> SEL[Branch selection]
    CU --> SEL
    ADD --> SEL
    SEL --> PC
```

*Simplified functional diagram of the original datapath; control connections and some multiplexers are omitted for clarity.*

## Key components

| Module | Purpose |
| --- | --- |
| `Processor.vhd` | Top-level integration of the datapath and control signals |
| `PC.vhd`, `Adder4.vhd`, `Adder.vhd` | Instruction sequencing and branch target calculation |
| `InstructionMemory.vhd` | 128-byte instruction memory initialized with a demonstration program |
| `Register_File.vhd` | 32-register file |
| `ALU.vhd`, `ALU_Control_Unit.vhd` | Arithmetic, logic and operation selection |
| `Control_Unit.vhd` | Opcode decoding and datapath control |
| `Data_Memory.vhd` | Byte-addressed data memory with word access |
| `Sign_Extend.vhd`, `Shift_Left.vhd` | Immediate and branch offset processing |
| Multiplexer modules | Operand, register destination, write-back and address selection |

The decoder handles R-type instructions, `lw`, `sw`, and `beq`. The ALU implements addition, subtraction, AND, OR, NOR and unsigned less-than; NOR is an ALU operation but is not mapped by the R-type decoder. The original demonstration program includes an SLT instruction that is skipped by the taken branch.

## Simulation results

The following waveforms are from the original project report, not newly generated results. The report documents five executed instructions with a 10 ns clock period.

### 1. Addition — `add $2, $4, $5`

Register 2 receives 12 (5 + 7).

![Addition simulation](docs/simulation/add.png)

### 2. Store word — `sw $2, 8($0)`

The value 12 is stored in data memory bytes 8–11.

![Store word simulation](docs/simulation/store-word.png)

### 3. Load word — `lw $6, 8($0)`

Register 6 receives the stored value of 12.

![Load word simulation](docs/simulation/load-word.png)

### 4. Conditional branch — `beq $2, $6, 1`

The report describes the taken branch from instruction address 12 to 20, skipping the instruction at address 16.

![Branch simulation](docs/simulation/branch.png)

### 5. Subtraction — `sub $17, $5, $4`

Register 17 receives 2 (7 − 5).

![Subtraction simulation](docs/simulation/subtract.png)

## Run the project

1. Open `src/Mips_Single_Cycle.xise` in Xilinx ISE Project Navigator with Spartan-3 and ISim support installed.
2. Switch to the Simulation view and select `Processor_Test` as the behavioral simulation top.
3. Run **Simulate Behavioral Model** and inspect the processor's internal signals, register file, and data memory. Use a short simulation window (the original report shows the first five instructions, through approximately 50 ns); the testbench has a free-running 10 ns clock and no automatic stop.
4. Individual component testbenches can also be selected in the Simulation view. Some use Verilog and therefore require mixed-language simulation support.

The original ISE project targets a Spartan-3 XC3S400 (PQ208, speed grade -4). This is a simulation-oriented academic implementation; physical FPGA deployment is not documented. No fresh compilation or simulation has been performed for this repository cleanup.

## Repository structure

```text
src/                VHDL modules, VHDL/Verilog testbenches, ISE project
docs/simulation/   Original simulation screenshots
README.md           Project documentation
.gitignore          Generated-tool output exclusions
```

## Scope and archival notes

The original HDL behavior has been retained. Student registration identifiers were removed from filenames, entity/module names, references and generated comment paths; the ISE project references were updated consistently. The fuller project copy containing instruction memory and the integrated processor testbench was selected over an earlier alternate copy. Generated synthesis and simulation files, the assignment handout and the original report containing personal identifiers are not included.

This is a limited MIPS subset, not a full ISA implementation. The original design uses initialized memories, has no explicit processor reset port, and does not comprehensively handle unsupported opcodes. The SLT-style comparison uses unsigned operands. The testbenches are stimulus-based rather than a comprehensive self-checking verification suite.

## Author

Zyad Shrin — undergraduate Computer Architecture project, 2022.
