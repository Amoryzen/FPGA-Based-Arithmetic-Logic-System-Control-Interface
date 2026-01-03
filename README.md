# VHDL Calculator

A digital logic design project implementing a 4-operation calculator on an Altera Cyclone II FPGA using VHDL.

## Problem Statement

This project addresses the design and implementation of a hardware-based calculator capable of performing fundamental arithmetic operations. It demonstrates the direct application of digital system concepts—specifically Finite State Machines (FSM), multiplexing, and binary/BCD arithmetic—providing a reliable hardware accelerator for basic math tasks.

## Key Features

- **Four Basic Operations**: Supports Addition, Subtraction, Multiplication, and Division.
- **ASCII Interface**: Designed to accept 32-bit ASCII inputs (representing up to 4 decimal digits) and generate ASCII outputs, facilitating easier integration with input devices (keyboards) and displays.
- **Robust Data Conversion**: Internally handles conversion between ASCII, Binary Coded Decimal (BCD), and Binary formats to ensure processing accuracy and interface compatibility.
- **FSM Control**: Implements a dedicated Finite State Machine to orchestrate the sequential logic of reading inputs, executing operations, and valid output generation.
- **Error Handling**: Includes an `error_flag` output to indicate invalid states (e.g., overflow or division logic errors).

## Tech Stack & Dependencies

- **Hardware Description Language**: VHDL
- **Target Device**: Altera Cyclone II FPGA (EP2C20F484C7)
- **Development Environment**: Altera Quartus II 9.1 SP2
- **Simulation**: ModelSim (compatible)

## Project Structure

The project is modularized into several key components:

- `kalkulator.vhd`: **Top-Level Entity**. interconnects the datapath (arithmetic units) and control (FSM) logic.
- **Arithmetic Modules**:
  - `adder.vhd`: 14-bit binary adder.
  - `subtractor.vhd`: Binary subtractor.
  - `multiplierbin.vhd`: Binary multiplier.
  - `divider.vhd`: Division logic.
- **Data Conversion**:
  - `ascii_bcd.vhd` / `bcd_ascii.vhd`: Converts between keypad ASCII codes and BCD.
  - `bcd_bin.vhd` / `bin_bcd.vhd`: Converts BCD to pure binary for arithmetic and back.
- **Control**:
  - `fsm` (Inferred/Instantiated): Manages system states (Idle, Calc, Display).
  - `mux` (Inferred/Instantiated): Routes operands to the selected arithmetic unit.

## Installation & Setup

1. **Prerequisites**: Ensure you have Altera Quartus II software installed. This project targets the legacy Cyclone II family.
2. **Open Project**:
   - Launch Quartus II.
   - Open the `kalkulator.qpf` project file.
3. **Configuration**:
   - Verify the target device in `Assignments > Device` is set to **EP2C20F484C7**.
4. **Compile**:
   - Run `Processing > Start Compilation` to synthesize the design and generate the bitstream.

## Usage

The entity `kalkulator` exposes the following interface:

```vhdl
port (
    input_x          : in std_logic_vector(31 downto 0); -- 4 ASCII Segments
    input_y          : in std_logic_vector(31 downto 0); -- 4 ASCII Segments
    operation_choice : in std_logic_vector(1 downto 0);  -- Opcode
    output_data      : out std_logic_vector(31 downto 0); -- Result in ASCII
    display_error    : out std_logic                     -- Error Flag
);
```

### Operation Codes
| Code | Operation |
|------|-----------|
| `00` | Addition |
| `01` | Subtraction |
| `10` | Multiplication |
| `11` | Division |

*Note: Verify exact opcode mapping in the FSM logic if different.*

## Testing

1. **Simulation**: Use ModelSim to simulate the `kalkulator.vhd` entity.
2. **Test Vectors**:
   - Reset the system (`reset` = '1' -> '0').
   - Provide ASCII-encoded numbers to `input_x` and `input_y` (e.g., `x"30303132"` for "0012").
   - Select an `operation_choice`.
   - Wait for the state machine to settle and observe `output_data`.

## Roadmap / Future Work

- [ ] Implement floating-point arithmetic logic.
- [ ] Add direct interface drivers for a Matrix Keypad (Input) and 7-Segment Display/LCD (Output).
- [ ] Optimize the divider for fewer clock cycles.
- [ ] Refactor VHDL to support newer FPGA families (Cyclone IV/V).

## License

This project is intended for educational purposes.
