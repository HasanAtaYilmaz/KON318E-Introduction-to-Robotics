# KON318E - Introduction to Robotics

This repository contains the assignments and projects for the **KON318E Introduction to Robotics** course. The focus of the project is the kinematic modeling and singularity analysis of the 7-DOF **KUKA LBR iiwa 7 R800** robotic arm.

## Homework 1: Forward Kinematics
In the first part of the project, the standard Denavit-Hartenberg (DH) convention was used to model the manipulator. 
* Assigned the coordinate frames for all 7 joints.
* Derived the DH parameters table.
* Developed the symbolic Forward Kinematics Model to determine the spatial position and orientation of the end-effector.
* Verified the mathematical model numerically using MATLAB Symbolic Toolbox for different joint configurations.

## Homework 2: Velocity Kinematics and Jacobian
The second part focuses on the differential motion and singularity analysis of the robotic arm.
* Computed the full 3x7 Linear Velocity Jacobian ($J_v$) and Angular Velocity Jacobian ($J_\omega$).
* Extracted a 3x3 sub-Jacobian for joints q2, q3, and q4 to perform singularity analysis.
* Symbolically calculated the determinant of the sub-Jacobian to identify singular configurations.
* Evaluated that the robot loses degrees of freedom at specific critical angles, specifically when $q_3 = \pm 90^\circ$ (elbow singularity) and $q_4 = 0^\circ, \pm 180^\circ$ (workspace boundary).
* Plotted the determinant values across varying joint angles using MATLAB to visualize the approach to these singularities.

## Tools Used
* **MATLAB / Symbolic Toolbox:** For matrix multiplications, Jacobian derivation, and singularity plotting.
* **LaTeX:** For generating structured and comprehensive academic reports.