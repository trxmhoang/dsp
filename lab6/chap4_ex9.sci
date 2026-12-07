// Chapter 4 - Exercise 9
clear; clc;
w = linspace(-%pi, %pi, 1000);

// Part a
Xa = zeros(w);
for n = 0:5
    Xa = Xa + exp(-%i * w * n);
end

scf(0); clf();
subplot(2, 1, 1);
plot(w, abs(Xa), 'b');
e = gce(); e.children.thickness = 2;
xgrid();
title("Magnitude Spectrum |X(w)|");
xlabel("Frequency w (rad/sample)");
ylabel("|X(w)|");

subplot(2, 1, 2);
plot(w, atan(imag(Xa), real(Xa)), 'r');
e = gce(); e.children.thickness = 2;
xgrid();
title("Phase Spectrum of X(w)");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");

// Part f
Xf = zeros(w);
for n = -4:4
    Xf = Xf + (2 - 0.5 * n) * exp(-%i * w * n);
end

scf(1); clf();
subplot(2, 1, 1);
plot(w, abs(Xf), 'b');
e = gce(); e.children.thickness = 2;
xgrid();
title("Magnitude Spectrum |X(w)|");
xlabel("Frequency w (rad/sample)");
ylabel("|X(w)|");

subplot(2, 1, 2);
plot(w, atan(imag(Xf), real(Xf)), 'r');
e = gce(); e.children.thickness = 2;
xgrid();
title("Phase Spectrum of X(w)");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");

// Part g
Xg = -2 * %i * (sin(w) + 2 * sin(2 * w));
mag_g = abs(Xg);
phase_g = atan(imag(Xg), real(Xg));
phase_g(mag_g < 1e-10) = %nan;

scf(2); clf();
subplot(2, 1, 1);
plot(w, mag_g, 'b');
e = gce(); e.children.thickness = 2;
xgrid();
title("Magnitude Spectrum |X(w)|");
xlabel("Frequency w (rad/sample)");
ylabel("|X(w)|");

subplot(2, 1, 2);
plot(w, phase_g, 'r');
e = gce(); e.children.thickness = 2;
xgrid();
title("Phase Spectrum of X(w)");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");
