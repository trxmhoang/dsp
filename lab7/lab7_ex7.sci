// Lab 7 - Exercise 7
clear; clc;

function y = linconv_fft(x, h)
    L = length(x) + length(h) - 1;
    X = fft([x zeros(1, L - length(x))]);
    H = fft([h zeros(1, L - length(h))]);
    y = real(ifft(X .* H));
endfunction

x = [1 2 3 4];
h = [1 -1 2 0 3 1];
y1 = linconv_fft(x, h);
y2 = conv(x, h);
disp(y1); disp(y2);
disp(max(abs(y1 - y2)));

n = 0:length(y1)-1;
scf(0); clf();
subplot(2, 1, 1);
plot2d3(n, y1, style=2);
e = gce(); e.children.thickness = 2;
plot(n, y1, 'bo');
xgrid();
title("Linear convolution using FFT");
xlabel("n");
ylabel("y(n)");

subplot(2, 1, 2);
plot2d3(n, y2, style=5);
e = gce(); e.children.thickness = 2;
plot(n, y2, 'ro');
xgrid();
title("Linear convolution using conv");
xlabel("n");
ylabel("y(n)");
