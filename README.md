# 🔐 Password Lock System (Emu8086 Assembly)

## 📌 Project Overview

This project is a **Password Lock System** implemented using **8086 Assembly Language** in **Emu8086**. The system simulates a basic authentication mechanism where a user sets a password, logs in using that password, and gains access to a protected menu. Security is enforced by limiting login attempts and locking the system after multiple failures.

This project is designed as a **course final project** and follows all given requirements, including the use of **arrays**, **loops**, and **conditional jumps**, without using advanced instructions like `CALL` or `XOR`.

---

## 🛠️ Technologies Used

* **Assembly Language (8086)**
* **Emu8086 Emulator**
* **DOS Interrupts (INT 21H)**

---

## 🎯 Implemented Features

### 1️⃣ Password Setup (Array-Based)

* User sets a password using keyboard input
* Password is stored in an array in memory
* Password length is tracked for validation

### 2️⃣ Login Authentication

* User must enter the correct password to proceed
* Password comparison is done character-by-character
* Password length is checked before comparison

### 3️⃣ Login Attempt Limitation (Feature 1.3)

* Maximum of **3 login attempts** allowed
* Attempt counter increments after each failed login
* Attempts reset after a successful login

### 4️⃣ System Lock Mechanism (Feature 1.5)

* System locks automatically after 3 failed attempts
* Locked system denies further login attempts
* Displays "System Locked" message and exits safely

### 5️⃣ Protected User Access Menu (Feature 1.6)

* Menu is displayed **only after successful login**
* Unauthorized users cannot access the menu

Menu Options:

1. Change Password
2. System Status
3. Logout

### 6️⃣ Logout Functionality

* Logs the user out safely
* Redirects back to login screen
* Menu access is denied until re-authentication

---

## 🧠 Core Concepts Used

* Arrays for storing strings (passwords)
* Pointer registers (`SI`, `DI`) for array traversal
* Looping using `LOOP` instruction
* Conditional branching (`JE`, `JNE`, `JL`)
* DOS interrupts for input/output

---

## ▶️ How to Run

1. Open **Emu8086**
2. Load the `.asm` source file
3. Compile and run the program
4. Follow on-screen instructions to:

   * Set password
   * Login
   * Access menu

---

## ⚠️ Notes

* Program exits cleanly using `INT 21H / 4C00H`
* `HLT` instruction is intentionally avoided to prevent CPU freeze
* Output formatting is handled manually using carriage return and line feed
