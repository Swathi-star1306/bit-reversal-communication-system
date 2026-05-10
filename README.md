# 🔄 Synchronous Bit Reversal Communication System using Verilog HDL

A synchronous structural-level Verilog HDL implementation of a TX-RX communication system capable of conditional bit reversal during transmission and automatic restoration at the receiver side.

---

# 📌 Overview

This project demonstrates a synchronous digital communication architecture using Structural Modelling in Verilog HDL. The design consists of:

- Transmitter (TX)
- Receiver (RX)
- Communication Channel
- Clock and Reset Control

The system transmits 100 eight-bit data samples. From the 50th data onwards, the transmitter performs a bit reversal operation before transmission. The receiver restores the original data by reversing the received data again.

Although internal transmitted data changes, the final output remains identical to the original input.

The entire system operates synchronously using clock-driven sequential logic.

---

# ⚙️ System Architecture

<img width="1760" height="893" alt="ChatGPT Image May 10, 2026, 06_42_14 PM" src="https://github.com/user-attachments/assets/ee4a3427-73d6-493d-8f8b-54b2b6bde08b" />


## Before 50th Data

Input → TX → RX → Output

- Data is transmitted normally
- No bit reversal operation occurs

---

## From 50th Data Onwards

Input  
↓  
TX performs Bit Reversal  
↓  
Communication Channel  
↓  
RX performs Reverse Operation Again  
↓  
Original Data Restored

---

# 💡 Example Operation

## Original Input

10110010

## Transmitted Data after TX Reversal

01001101

## Final Output after RX Restoration

10110010

---

# 🧠 Module Description

## 📤 TX Module

- Accepts 8-bit input data
- Operates on positive clock edge
- Checks transmission count
- Performs bit reversal when count ≥ 50
- Supports asynchronous reset

---

## 📥 RX Module

- Receives transmitted data
- Operates synchronously using clock
- Restores original data using reverse operation
- Supports asynchronous reset

---

## 🔗 Top Module

- Structurally connects TX and RX modules
- Models complete communication flow

---

# ⏰ Clock and Reset Functionality

## Clock (clk)

The entire communication system is driven using positive-edge-triggered clock logic.

```verilog
always @(posedge clk or posedge rst)
```

---

## Reset (rst)

Reset initializes the output registers to zero.

```verilog
if(rst)
data_out <= 8'b00000000;
```

---

# 🖥️ Simulation

Behavioral simulation was performed using Xilinx Vivado.

Simulation verifies:

- Proper synchronous data transmission
- Conditional bit reversal operation
- Accurate restoration of original data
- Correct reset functionality
- Clock-driven sequential behavior

---

# 📷 Simulation Waveform

<img width="1567" height="813" alt="image" src="https://github.com/user-attachments/assets/5ab4a70c-4aec-4e92-a1ff-34be896e4c3c" />

---

# RTL Schematic

The RTL schematic generated using Xilinx Vivado illustrates the structural connection between the TX and RX modules along with FPGA clock and buffer resources.


<img width="1267" height="726" alt="image" src="https://github.com/user-attachments/assets/d5d91419-f8ef-499e-b543-213185792e69" />

---


# 🚀 Applications

## 📡 Digital Communication Systems

Models synchronous transmitter-receiver communication architecture.

---

## 🔐 Data Encoding and Decoding

Demonstrates reversible bit-level data transformation techniques.

---

## 🛡️ Hardware Security Concepts

Can serve as a foundational model for secure data transmission systems.

---

## ⚡ FPGA-Based Communication Designs

Can be extended into:
- UART Communication
- SPI Interface
- I2C Protocol
- Serial Data Communication Systems

---

## 🧩 RTL Design and FPGA Learning

Useful for understanding:
- Sequential logic design
- Structural modelling
- Clock-driven systems
- Register-based communication
- RTL architecture development

---

# 🛠️ Tools Used

- Verilog HDL
- Xilinx Vivado
- Behavioral Simulation

---

# 🎯 Key Concepts

- Structural Modelling
- Sequential Circuit Design
- RTL Design
- Clock and Reset Logic
- Bit Manipulation
- TX-RX Communication Architecture
- FPGA Design Fundamentals

---

# ⭐ Future Enhancements

- Parameterized data width support
- FIFO-based communication
- Error detection mechanism
- FPGA hardware implementation
- UART protocol integration
- Timing optimization and synthesis

---

# 📢 Conclusion

This project successfully demonstrates a synchronous structural-level communication system capable of performing conditional bit reversal and data restoration using Verilog HDL. The implementation highlights important concepts in RTL design, sequential digital systems, communication architecture, and FPGA-oriented hardware development.
