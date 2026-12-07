// Lab 6 - Exercise 5
clear; clc;

w = linspace(-%pi, %pi, 1000);
Y = (1 + exp(-%i * w)) ./ (1 - 0.5 * exp(-%i * w));
mag = abs(Y);
phase = atan(imag(Y), real(Y));

scf(0); clf();
subplot(2, 1, 1);
plot(w, mag, 'b');
e = gce(); e.children.thickness = 2;
xgrid();
title("Amplitude Spectrum of Y(w)");
xlabel("Frequency w (rad/sample)");
ylabel("|Y(w)|");

subplot(2, 1, 2);
plot(w, phase, 'r');
e = gce(); e.children.thickness = 2;
xgrid();
title("Phase Spectrum of Y(w)");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");
