# 8-Bit Verilog Comparator

## 📌 Project Overview

This project implements an **8-bit digital comparator using Verilog HDL**.

The comparator takes two 8-bit binary numbers, `A` and `B`, as inputs and determines whether:

* `A > B`
* `A = B`
* `A < B`

The design is verified using a Verilog testbench and simulation.

## 🎯 Objectives

* Design an 8-bit comparator using Verilog HDL.
* Create a testbench to verify the comparator.
* Simulate the design using a Verilog simulator.
* Observe and verify the simulation output.
* Store the Verilog source code, testbench, and simulation results in GitHub.

## 🧩 Inputs and Outputs

| Signal        |  Width | Description         |
| ------------- | -----: | ------------------- |
| `A`           | 8 bits | First input number  |
| `B`           | 8 bits | Second input number |
| `A_greater_B` |  1 bit | HIGH when A > B     |
| `A_equal_B`   |  1 bit | HIGH when A = B     |
| `A_less_B`    |  1 bit | HIGH when A < B     |

## 🔲 Block Diagram

```text
       A[7:0]
          │
          │
          ▼
   ┌───────────────┐
   │               │
   │  8-BIT        │
   │  COMPARATOR   │
   │               │
   └───────────────┘
          ▲
          │
          │
       B[7:0]

          │
    ┌─────┼─────┐
    │     │     │
    ▼     ▼     ▼
   A>B   A=B   A<B
```

## 💻 Design

The comparator uses Verilog relational operators to compare the two 8-bit inputs.

```verilog
assign A_greater_B = (A > B);
assign A_equal_B   = (A == B);
assign A_less_B    = (A < B);
```

## 🧪 Testbench

The testbench applies different combinations of values to `A` and `B`.

Test cases include:

|   A |   B | Expected Result |
| --: | --: | --------------- |
|  10 |   5 | A > B           |
|  25 |  25 | A = B           |
|  15 |  30 | A < B           |
| 255 |   0 | A > B           |
|   0 | 255 | A < B           |

## 📊 Simulation Output

```text
   A       B       A>B   A=B   A<B
--------------------------------------
 10       5        1     0     0
 25      25        0     1     0
 15      30        0     0     1
255       0        1     0     0
  0     255        0     0     1
```

## 🛠️ Tools Required

You can simulate this project using:

* Icarus Verilog
* GTKWave
* ModelSim
* Vivado

## ▶️ Running With Icarus Verilog

Compile the design and testbench:

```bash
iverilog -o comparator_sim src/comparator_8bit.v testbench/comparator_8bit_tb.v
```

Run the simulation:

```bash
vvp comparator_sim
```

The terminal will display the comparison results.

To view the waveform:

```bash
gtkwave output/waveform.vcd
```

## 📂 Project Structure

```text
8-bit-verilog-comparator/
│
├── README.md
├── src/
│   └── comparator_8bit.v
│
├── testbench/
│   └── comparator_8bit_tb.v
│
└── output/
    ├── simulation_output.txt
    └── waveform.vcd
```

## ✅ Result

The 8-bit Verilog comparator successfully compares two 8-bit binary numbers and correctly indicates whether `A` is greater than, equal to, or less than `B`.

## 👨‍💻 Author

**Your Name**

## 📜 License

This project is created for educational and academic purposes.
