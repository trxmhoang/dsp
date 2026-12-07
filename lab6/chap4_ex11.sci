// Chapter 4 - Exercise 11
clear; clc;

n = -5:3;
y_re = [0.5, 0, 1, 2, 1, 0, 0.5, 0, 0];
y_im = [0, 0, -0.5, 0, 2, 0, -2, 0, 0.5];

scf(0); clf();
subplot(2, 1, 1);
plot2d3(n, y_re, style=2);
e = gce(); e.children.thickness = 2;
plot(n, y_re, 'bo');
xgrid();
title("Real Part Re{y(n)} = x_e(n+2)");
xlabel("n");
ylabel("Re{y(n)}");

subplot(2, 1, 2);
plot2d3(n, y_im, style=5);
e = gce(); e.children.thickness = 2;
plot(n, y_im, 'ro');
xgrid();
title("Imaginary Part Im{y(n)} = -x_o(n)");
xlabel("n");
ylabel("Im{y(n)}");
