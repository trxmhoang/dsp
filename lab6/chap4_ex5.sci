// Chapter 4 - Exercise 5
clear; clc;

k = -4:11;
ck_period = [2, 1, 1/2, 1/4, 0, 1/4, 1/2, 1];
ck = ck_period(pmodulo(k, 8) + 1);
psd = abs(ck).^2;

scf(0); clf();
plot2d3(k, psd, style=2);
e = gce(); e.children.thickness = 2;
plot(k, psd, 'bo');
xgrid();
title("Power Density Spectrum |c_k|^2");
xlabel("k");
ylabel("|c_k|^2");
