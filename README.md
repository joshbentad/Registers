# Registers Lab – Register File and Accumulator

## Introduction

The purpose of this lab is to understand how registers are used in digital systems and processors. This lab consists of two parts: designing a generic register file and implementing a 4-bit accumulator using Verilog. Both designs are intended to be tested on an FPGA board using switches, pushbuttons, and a seven-segment display.

## Pushbuttons

Mechanical pushbuttons can introduce several issues in synchronous digital circuits, including metastability, bouncing, and multiple operations during a single button press.

To address these issues, the provided `button.v` module is used as a synchronizer, debouncer, and edge detector. This module generates a single clock-cycle pulse whenever the pushbutton is pressed, ensuring that only one operation is performed per button press.

---

## Part 1 – Building a Register File

### Objective

The objective of this part is to design a generic register file that allows data to be written to and read from multiple registers using separate read and write ports.

### Design and Implementation

The register file is implemented using a parameterized Verilog module called `reg_file.v`. The module contains two parameters:

- `N`: Number of address bits.
- `BITS`: Number of bits stored in each register.

The register file contains 2^N registers, with each register storing BITS bits of data.

The write port uses a binary decoder to select which register receives the input data. When the write enable signal is asserted, the selected register stores the input value.

The read port uses a binary decoder and tri-state buffers to select which register outputs its stored data.

### Register File Inputs and Outputs

| Signal | Description |
|---|---|
| `clk` | System clock |
| `address_w` | Write address |
| `address_r` | Read address |
| `WE` | Write enable |
| `data_w` | Input data to be stored |
| `data_r` | Output data from the selected register |

### FPGA Implementation

The register file application is implemented in `reg_file_application.v` using 128 registers, each containing 4 bits of data.

The parameters are set to:

- N = 7
- BITS = 4
- Number of registers = 128
- Total storage capacity = 512 bits

### FPGA Connections

| FPGA Component | Function |
|---|---|
| SW3–SW0 | 4-bit input data |
| SW10–SW4 | 7-bit register address |
| SW15 | Read/write address selection |
| Down pushbutton | Write enable |
| Seven-segment display | Displays the selected register value |

When SW15 is set to 0, SW10–SW4 specify the write address. When SW15 is set to 1, SW10–SW4 specify the read address.



### Testbench and Simulation

The testbench should verify that the register file can:

- Write data to a selected register.
- Read data from a selected register.
- Store different values in multiple registers.
- Retain previously stored values.
- Prevent data from being overwritten when write enable is disabled.


### Flip-Flop Utilization

The register file contains 128 registers with 4 bits per register.

Total storage flip-flops = 128 × 4 = 512 flip-flops.

The theoretical number of flip-flops required to store the register file data is **512 flip-flops**. The actual FPGA utilization may be higher due to additional circuitry, such as the pushbutton module and address storage.


## Part 2 – Building an Accumulator

### Objective

The objective of this part is to design a 4-bit accumulator capable of performing addition and subtraction operations while storing the result of each operation.

### Design and Implementation

An accumulator is a special-purpose register commonly used in processors to store the result of arithmetic operations.

The accumulator consists of:

- A 4-bit register.
- A 4-bit adder/subtractor.
- A load enable signal.
- An active-low reset signal.
- A feedback connection from the register output to the adder/subtractor.

The output of the register is fed back into the adder/subtractor along with the external input X. When the load signal is asserted, the result of the arithmetic operation is stored in the register.

This allows the accumulator to continuously perform arithmetic operations using its previously stored value.

### Accumulator Operations

| Operation | Next Accumulator Value |
|---|---|
| Addition | Q = Q + X |
| Subtraction | Q = Q − X |
| Load disabled | Q remains unchanged |
| Reset asserted | Q = 0 |

Since the accumulator is 4 bits wide, arithmetic results wrap around modulo 16.

### FPGA Connections

| FPGA Component | Function |
|---|---|
| SW3–SW0 | 4-bit input X |
| SW15 | Addition/subtraction selection |
| Down pushbutton | Load enable |
| Reset button | Resets accumulator to zero |
| Seven-segment display | Displays the accumulator value |

### Example Operation

| Step | Input X | Operation | Accumulator Value |
|---|---:|---|---:|
| 1 | 0 | Reset | 0 |
| 2 | 3 | Addition | 3 |
| 3 | 4 | Addition | 7 |
| 4 | 2 | Subtraction | 5 |
| 5 | 1 | Addition | 6 |
| 6 | 0 | Reset | 0 |

<img width="334" height="289" alt="image" src="https://github.com/user-attachments/assets/ca9d5274-bd29-40ea-92a3-303634c28f58" />


### Testbench and Simulation

The testbench should verify that the accumulator can:

- Perform addition correctly.
- Perform subtraction correctly.
- Store the result of each arithmetic operation.
- Maintain its value when load is disabled.
- Reset the stored value to zero.
- Handle 4-bit arithmetic overflow.

<img width="316" height="179" alt="image" src="https://github.com/user-attachments/assets/383a8f5a-f694-4998-8b5e-587fe0bc7538" />


---

## Conclusion

This lab demonstrates two important applications of registers in digital systems. The register file provides a method of storing and accessing multiple data values using separate read and write ports, while the accumulator uses a feedback connection to perform successive arithmetic operations.

Through these designs, the lab explores the use of registers, binary decoders, tri-state buffers, adder/subtractor circuits, and pushbutton conditioning. It also provides experience with Verilog programming, testbench simulation, FPGA implementation, and hardware resource utilization.
