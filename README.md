# ⏰ VLSI Digital Clock Alarm System (FPGA Design)

## 📌 Overview
This project implements a **VLSI-based Digital Clock with Alarm System** using **Verilog HDL**.  
It follows a modular RTL design approach and includes counters, alarm logic, display control, and FSM-based user interface control.

The design is verified using simulation waveforms and visualized outputs generated through Python scripts.

---

## ⚙️ Features

- ⏱️ Seconds, Minutes, Hours counters
- 🔔 Alarm system with comparator logic
- 🧠 FSM-based user interface control (UI FSM)
- 🔁 12/24-hour mode support
- 📟 7-segment display driver logic
- 🔘 Button debounce handling
- 🔊 Buzzer alarm output
- 📊 Simulation waveform analysis
- 🏗️ Modular RTL architecture

---

## 📁 Project Folder Structure

VLSI-Digital-Clock-Alarm/
│
├── rtl/ # Verilog RTL Design Files
│ ├── top.v
│ ├── clk_div.v
│ ├── sec_counter.v
│ ├── min_counter.v
│ ├── hour_counter.v
│ ├── alarm.v
│ ├── seg7_decoder.v
│ ├── seg_mux.v
│ ├── buzzer.v
│ ├── debounce.v
│ └── ui_fsm.v
│
├── tb/ # Testbench Files
│ └── tb_top.v
│
├── sim/ # Simulation Outputs
│ ├── waveform.vcd
│ └── sim_log.txt
│
├── constraints/ # FPGA Constraint File
│ └── clock.xdc
│
├── images/ # Generated Design Outputs
│ ├── system_architecture.png
│ ├── control_flow_table.png
│ ├── waveform.png
│ └── fpga_output.png
│
├── README.md
├── LICENSE
└── .gitignore


---

## 🧠 System Architecture

The system is built using modular RTL blocks:

- Clock Divider generates 1Hz timing signal
- Counters track seconds, minutes, and hours
- FSM controls user modes (view/set time/set alarm)
- Alarm module compares time values
- Display logic drives 7-segment output

---

## 🔄 FSM (User Interface Control)

The system operates using a **state transition mechanism**:

- RESET → VIEW MODE
- VIEW MODE → SET TIME / SET ALARM / 12-24 MODE
- SET TIME → VIEW MODE
- SET ALARM → VIEW MODE
- MODE → VIEW MODE

---

## 📊 Outputs

### 🏗️ System Architecture
![System Architecture](images/system_architecture.png)

---

### 🔄 FSM State Transition Table
![FSM Table](images/control_flow_table.png)

---

### ⚙️ FPGA Simulation Results
![FPGA Output](images/fpga_output.png)

---

### 📈 Waveform Analysis
![Waveform](images/waveform.png)

---

## 🛠️ Tools Used

- Verilog HDL (RTL Design)
- FPGA Design Flow
- GTKWave (Simulation)
- Icarus Verilog (Simulation)
- Python (Matplotlib for visualization)

---

## 🚀 How to Run Project

### 1️⃣ Compile RTL + Testbench

iverilog -o sim.out rtl/*.v tb/*.v

### 2️⃣ Run Simulation

vvp sim.out

### 3️⃣ View Waveform

gtkwave sim/waveform.vcd

----

## 📚 Learning Outcomes
- Understood RTL design flow using Verilog HDL
- Learned modular design of digital systems (counters, FSM, display logic)
- Gained experience in FPGA-based digital clock architecture
- Implemented simulation and waveform analysis using testbench
- Improved understanding of synchronous digital system design

---

## 🚀 Future Improvements
- Integration of external sensors (I2C/SPI based modules)
- FPGA hardware implementation on real board
- Power optimization for low-power embedded applications
- Addition of UART communication for external control
- Enhanced GUI-based monitoring system for simulation results

---

## 📄 License
This project is licensed under the MIT License. You are free to use, modify, and distribute this project with proper attribution.

---

## 👨‍💻 Author
Ananya Jain

