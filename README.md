# 🚗 Car Parking System using Verilog (FSM-Based)

## 📌 Project Overview
This project implements a **Car Parking System** using **Verilog HDL**, designed with a **Finite State Machine (FSM)** approach. The system automatically manages entry and exit of cars in a parking lot and ensures that access is granted only when the password is correct and parking space is available.

---

## ✅ Features
- 🛠 **FSM-based Design** for efficient control flow
- 🔒 **Password Authentication** before entry
- 🚦 **Barrier Control** for entry and exit gates
- 🏁 **Available Slot Display** using counters
- ⏱ **Simulation and Timing Analysis** using **Icarus Verilog** and **GTKWave**

---

## 🗂 Project Structure

---

## 🔍 How It Works
1. **Initial State**: Parking system is idle, waiting for input.  
2. **Password Check**: User enters a password for authentication.  
3. **Gate Control**: If password is correct and slots are available, gate opens.  
4. **Slot Counter Update**: On car entry/exit, slot count is updated.  
5. **Gate Closes**: After car passes, gate closes and system returns to idle.  

---

## ▶️ How to Run
### **1. Install Icarus Verilog & GTKWave**
- [Icarus Verilog Download](http://iverilog.icarus.com/)
- [GTKWave Download](http://gtkwave.sourceforge.net/)
- vvp parking_system.out
- gtkwave wave.vcd



### **2. Compile the Design**
```bash
iverilog -o parking_system.out parking_system.v testbench.v
