// Chapter 4 - Exercise 3
clear; clc;
tau = 1;
F = linspace(-4, 4, 1000);
arg = %pi * F * tau;
Xa3 = tau * (sinc(arg)).^2;

scf(3); clf();
subplot(2, 1, 1);
plot(F, abs(Xa3), 'b');
e = gce(); e.children.thickness = 2;
xgrid();
title("Magnitude Spectrum |Xa(F)|");
xlabel("Frequency F (Hz)");
ylabel("|Xa(F)|");

subplot(2, 1, 2);
plot(F, zeros(F), 'r');
e = gce(); e.children.thickness = 2;
xgrid();
title("Phase Spectrum of Xa(F)");
xlabel("Frequency F (Hz)");
ylabel("Phase (rad)");
