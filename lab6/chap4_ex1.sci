clear; clc;

A = 1; tau = 1;
k = -6:6;
Fk = k / tau;
ck_sq = (4 * A^2) ./ (%pi^2 * (1 - 4 * k.^2).^2);

scf(0); clf();
plot2d3(Fk, ck_sq, style=2);
e = gce(); e.children.thickness = 2;
plot(Fk, ck_sq, 'bo');
xgrid();
title("Power Spectral Density |c_k|^2");
xlabel("Frequency F = k/tau (Hz)");
ylabel("|c_k|^2");
