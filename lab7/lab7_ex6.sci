// Lab 7 - Exercise 6
clear; clc;

function y = cconv_dft(x, g)
    y = real(ifft(fft(x) .* fft(g)));
endfunction

function y = cconv_direct(x, g)
    N = length(x);
    y = zeros(1, N);
    for n = 0:N-1
        for m = 0:N-1
            y(n+1) = y(n+1) + x(m+1) * g(pmodulo(n - m, N) + 1);
        end
    end
endfunction

x = [1 2 3 4 5 6];
g = [2 0 1 -1 3 1];
y1 = cconv_dft(x, g);
y2 = cconv_direct(x, g);
disp(y1); disp(y2);
disp(max(abs(y1 - y2)));

n = 0:length(x)-1;
scf(0); clf();
subplot(2, 1, 1);
plot2d3(n, y1, style=2);
e = gce(); e.children.thickness = 2;
plot(n, y1, 'bo');
xgrid();
title("Circular convolution using DFT");
xlabel("n");
ylabel("y(n)");

subplot(2, 1, 2);
plot2d3(n, y2, style=5);
e = gce(); e.children.thickness = 2;
plot(n, y2, 'ro');
xgrid();
title("Circular convolution computed directly");
xlabel("n");
ylabel("y(n)");
