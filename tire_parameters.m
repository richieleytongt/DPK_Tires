%Values for a Formula 1 car from 2014 Perantoni and Limebeer
% Optimal control of a formula one car with variable parameters
%  Vehicle System Dynamics

tir.Fz_1    = 2000;                 % Reference load 1
tir.Fz_2    = 6000;                 % Reference load 2
tir.mux_1   = 1.75;                 % Longitudinal friction coefficient at reference load 1
tir.mux_2   = 1.4;                  % Longitudinal friction coefficient at reference load 2
tir.kappa_1 = 0.11;                 % Slip ratio at reference load 1
tir.kappa_2 = 0.1;                  % Slip ratio at reference load 2
tir.muy_1   = 1.8;                  % Lateral friction coefficient at reference load 1
tir.muy_2   = 1.45;                 % Lateral friction coefficient at reference load 2
tir.alp_1   = 0.1571;               % Slip angle at reference load 1
tir.alp_2   = 0.1396;               % Slip angle at reference load 2
tir.Qx      = 1.9;                  % Longitudinal stiffness factor
tir.Qy      = 1.9;                  % Lateral stiffness factor
tir.Sx      = pi./2./atan(tir.Qx);  % Longitudinal slip stiffness
tir.Sy      = pi./2./atan(tir.Qy);  % Lateral slip stiffness
