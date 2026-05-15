# Electric-Machines-Design---Induction-Motor-Analyzer
A MATLAB GUI for analyzing double-squirrel-cage induction motors. Calculates equivalent circuit parameters, validates skin effect, and plots dynamic torque-speed characteristics using No-Load and Blocked-Rotor test data.

## Project Owners
220702022 Burak ŞEN\
220702068 Ali Çağan KEŞ

# Induction Motor Analyzer: Double-Squirrel-Cage Rotor

> An industrial-grade MATLAB GUI tailored for the electromechanical analysis, equivalent circuit parameter extraction, and performance visualization of double-squirrel-cage induction motors.

## Project Overview

Double-squirrel-cage induction motors exhibit complex, non-linear starting characteristics due to the **skin effect** in their rotor bars. This project provides a comprehensive MATLAB-based diagnostic tool that processes standard motor test data (No-Load and Blocked-Rotor tests at varying frequencies) to extract accurate equivalent circuit parameters and predict the motor's dynamic torque-speed behavior.

Designed with a dark theme architecture, this application bridges the gap between theoretical machine equations and practical industrial testing, offering real-time calculations and professional-grade visualizations.

---

## Core Features & Capabilities

* **Interactive GUI Dashboard:** A robust, fully responsive GUI built with MATLAB's `uifigure` and `uitabgroup` components, featuring an industrial dark theme for optimal data readability.
* **Automated Parameter Extraction:** Automatically computes critical parameters:
  * Rotational Losses ($P_{rot}$)
  * Magnetizing Reactance ($X_m$)
  * Normal Running Rotor Resistance ($R_{2,run}$)
  * Equivalent Stator/Rotor Reactances ($X_1, X_2$)
* **Skin Effect Validation:** Compares the equivalent reactance ($X_{eq}$) derived from the 15 Hz (running condition) test against the 60 Hz (starting condition) test, quantitatively demonstrating the skin effect mechanism that drives high starting torque in double-cage designs.
* **Dynamic Characteristic Plotting:** Generates a high-resolution, real-time Torque-Speed curve based on the Thevenin equivalent circuit, dynamically highlighting the **Starting Torque** and **Pull-out (Maximum) Torque** points.
* **Integrated Theoretical Reference:** Features a dedicated tab utilizing the MATLAB LaTeX interpreter to display the governing electromechanical equations, serving as an educational reference.

---

## How to Install and Run

### Prerequisites
* **MATLAB R2023b** or newer is highly recommended to ensure full compatibility with the modern UI components (`uifigure`, `uiaxes`) and the LaTeX interpreter used in the interface.
