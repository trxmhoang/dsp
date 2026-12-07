// Chapter 4 - Exercise 4
clear; clc;

n = -6:6;
x_period = [3, 2, 1, 0, 1, 2];
x = x_period(pmodulo(n, 6) + 1);

k = -6:6;
ck = (3 + 4 * cos(%pi * k / 3) + 2 * cos(2 * %pi * k / 3)) / 6;
ck(abs(ck) < 1e-12) = 0;
mag = abs(ck);
phase = zeros(ck);

scf(0); clf();
subplot(3, 1, 1);
plot2d3(n, x, style=2);
e = gce(); e.children.thickness = 2;
plot(n, x, 'bo');
xgrid();
title("Periodic Signal x(n)");
xlabel("n");
ylabel("x(n)");

subplot(3, 1, 2);
plot2d3(k, mag, style=2);
e = gce(); e.children.thickness = 2;
plot(k, mag, 'bo');
xgrid();
title("Magnitude Spectrum |c_k|");
xlabel("k");
ylabel("|c_k|");

subplot(3, 1, 3);
plot2d3(k, phase, style=5);
e = gce(); e.children.thickness = 2;
plot(k, phase, 'ro');
xgrid();
title("Phase Spectrum of c_k");
xlabel("k");
ylabel("Phase (rad)");
