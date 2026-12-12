// Lab 7 - Exercise 5
clear; clc;

N = 20;
n = 0:N-1;
x = sin(2 * %pi * 2 * n / N);
X = fft(x);

scf(0); clf();
subplot(2, 1, 1);
plot2d3(n, x, style=2);
e = gce(); e.children.thickness = 2;
plot(n, x, 'bo');
xgrid();
title("x(n) = sin(2*pi*2*n/20)");
xlabel("n");
ylabel("x(n)");

subplot(2, 1, 2);
plot2d3(n, abs(X), style=5);
e = gce(); e.children.thickness = 2;
plot(n, abs(X), 'ro');
xgrid();
title("Magnitude of DFT |X(k)|");
xlabel("k");
ylabel("|X(k)|");

disp(round(X * 1e6) / 1e6);
