# Verilog Combinational ALU 💻⚙️

A structural hardware design project developed in Verilog HDL. This project implements a custom Arithmetic Logic Unit (ALU) capable of performing multiplexed addition and multiplication operations. It was built from the ground up using fundamental logic gates and progressively more complex combinational circuits.

## 📝 Project Overview

This project explores **Digital Logic Design** and **Hardware Description Languages (HDL)**. Instead of using high-level behavioral operators (like `+` or `*`), the core arithmetic circuits are built structurally to demonstrate a deep understanding of hardware data paths, carry propagation, and partial product generation.

### System Architecture:
- **`full_adder`**: The foundational 1-bit adder built with basic logic gates (XOR, AND, OR).
- **`five_bit_rca`**: A 5-bit Ripple Carry Adder constructed by cascading five 1-bit full adders.
- **`multiplier`**: A specialized 4x2-bit multiplier that generates partial products and shifted outputs using bitwise AND operations.
- **`five_bit_2x1_mux`**: A 5-bit wide 2-to-1 Multiplexer used to route data based on the selected operation.
- **`main` (ALU Core)**: The top-level module that integrates the multiplier, multiplexers, and the RCA. It takes a control signal (`multiply`) to output either the sum or the product of the inputs `A` (4-bit) and `B` (2-bit).

## 🚀 Technical Features

- **Structural Verilog:** Strict adherence to structural modeling for the arithmetic cores.
- **Comprehensive Testbenches:** Every single module includes a dedicated `_tb.v` testbench file that thoroughly tests edge cases (e.g., maximum values, zero values, carry-out logic).
- **Waveform Simulation:** Testbenches are configured with `$dumpfile` and `$dumpvars` to generate `.vcd` (Value Change Dump) files for detailed signal timing and waveform analysis in tools like GTKWave.

## 🛠️ Installation & Simulation

To compile and simulate this project, you will need a Verilog simulator such as **Icarus Verilog** (`iverilog`).

1. **Clone the repository:**

```bash
git clone [https://github.com/Afra-Topcu/Verilog-Combinational-Alu.git](https://github.com/Afra-Topcu/Verilog-Combinational-Alu.git)
```

2. **Compile the top-level testbench:**
Navigate to the project directory and compile the main module alongside its dependencies and testbench:

```bash
iverilog -o main_sim main_tb.v main.v multiplier.v five_bit_2x1_mux.v five_bit_rca.v full_adder.v
```

3. **Run the simulation:**

```bash
vvp main_sim
```

4. **View the Waveforms:**
The simulation will generate a `main.vcd` file. You can view the logic waves using GTKWave:

```bash
gtkwave main.vcd
```

---

*Developed as a Computer Engineering student at Hacettepe University.*