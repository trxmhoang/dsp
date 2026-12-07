// Chapter 4 - Exercise 2
clear; clc;
A = 1;
a = 1;
F = linspace(-3, 3, 1000);

// Part a
Xa1 = A ./ (a + %i * 2 * %pi * F);

scf(1); clf();
subplot(2, 1, 1);
plot(F, abs(Xa1), 'b');
e = gce(); e.children.thickness = 2;
xgrid();
title("Magnitude Spectrum |Xa(F)|");
xlabel("Frequency F (Hz)");
ylabel("|Xa(F)|");

subplot(2, 1, 2);
plot(F, atan(imag(Xa1), real(Xa1)), 'r');
e = gce(); e.children.thickness = 2;
xgrid();
title("Phase Spectrum of Xa(F)");
xlabel("Frequency F (Hz)");
ylabel("Phase (rad)");

// Part b
Xa2 = (2 * a * A) ./ (a^2 + (2 * %pi * F).^2);

scf(2); clf();
subplot(2, 1, 1);
plot(F, abs(Xa2), 'b');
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
