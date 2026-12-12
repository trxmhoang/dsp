// Lab 7 - Exercise 8
clear; clc;
rand("seed", 1);
x = rand(1, 126);
g = rand(1, 126);

y1 = conv(x, g);
y2 = real(ifft(fft([x zeros(1,120)]) .* fft([g zeros(1,120)])));
y3 = real(ifft(fft([x zeros(1,125)]) .* fft([g zeros(1,125)])));
y4 = real(ifft(fft([x zeros(1,130)]) .* fft([g zeros(1,130)])));

printf("Lengths: %d, %d, %d, %d\n", length(y1), length(y2), length(y3), length(y4));
printf("Method 2 error: %g\n", max(abs(y2 - y1(1:246))));
printf("Method 3 error: %g\n", max(abs(y3 - y1)));
printf("Method 4 error: %g\n", max(abs(y4(1:251) - y1)));

n = 0:245;
scf(0); clf();
plot2d3(n, y2 - y1(1:246), style=5);
e = gce(); e.children.thickness = 2;
xgrid();
title("Method 2 error: y_2(n) - conv(x,g)(n)");
xlabel("n");
ylabel("Error");
