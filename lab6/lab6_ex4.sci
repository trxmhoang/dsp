// Lab 6 - Exercise 4
clear; clc;

w = linspace(-%pi, %pi, 1000);
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));
mag = abs(H);
phase = atan(imag(H), real(H));

scf(0); clf();
subplot(2, 1, 1);
plot(w, mag, 'b');
e = gce(); e.children.thickness = 2;
xgrid();
title("Amplitude Spectrum of H(w)");
xlabel("Frequency w (rad/sample)");
ylabel("|H(w)|");

subplot(2, 1, 2);
plot(w, phase, 'r');
e = gce(); e.children.thickness = 2;
xgrid();
title("Phase Spectrum of H(w)");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");
