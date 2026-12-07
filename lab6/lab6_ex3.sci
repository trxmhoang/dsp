// Lab 6 - Exercise 3
clear; clc;
w = linspace(-%pi, %pi, 1000);

// Part a
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));
mag1 = abs(X1);
phase1 = atan(imag(X1), real(X1));

scf(0); clf();
subplot(2, 1, 1);
plot(w, mag1, 'b');
e = gce(); e.children.thickness = 2;
xgrid();
title("Amplitude Spectrum of x1(n) = 0.1^n u(n)");
xlabel("Frequency w (rad/sample)");
ylabel("|X1(w)|");

subplot(2, 1, 2);
plot(w, phase1, 'r');
e = gce(); e.children.thickness = 2;
xgrid();
title("Phase Spectrum of x1(n) = 0.1^n u(n)");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");

// Part b
X2 = 1 + exp(-%i * w) + exp(-%i * 2 * w) + exp(-%i * 3 * w);
mag2 = abs(X2);
phase2 = atan(imag(X2), real(X2));

scf(1); clf();
subplot(2, 1, 1);
plot(w, mag2, 'b');
e = gce(); e.children.thickness = 2;
xgrid();
title("Amplitude Spectrum of x2(n) = δ(n) + δ(n-1) + δ(n-2) + δ(n-3)");
xlabel("Frequency w (rad/sample)");
ylabel("|X2(w)|");

subplot(2, 1, 2);
plot(w, phase2, 'r');
e = gce(); e.children.thickness = 2;
xgrid();
title("Phase Spectrum of x2(n) = δ(n) + δ(n-1) + δ(n-2) + δ(n-3)");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");
