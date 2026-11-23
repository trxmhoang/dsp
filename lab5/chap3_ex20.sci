//chap3_ex20
clf();
f = gcf();
f.axes_size = [580, 580];

r = 0.7;
w0 = %pi / 4;
theta = linspace(0, 2*%pi, 300);

plot([-1.25 1.25], [0 0], 'k-');
plot([0 0], [-1.25 1.25], 'k-');
plot([0, r*cos(w0)], [0, r*sin(w0)], 'k-', 'Thickness', 1.5);

arc = linspace(0, w0, 50);
plot(0.28*cos(arc), 0.28*sin(arc), 'k-', 'Thickness', 1.5);

plot(cos(theta), sin(theta), 'k--', 'Thickness', 1.5);
plot(r*cos(theta), r*sin(theta), 'b:', 'Thickness', 2);
plot(0, 0, 'ro', 'MarkerSize', 10, 'Thickness', 2);
plot([r*cos(w0), r*cos(w0)], [r*sin(w0), -r*sin(w0)], 'bx', 'MarkerSize', 12, 'Thickness', 2.5);

xstring(0.14, 0.30, "$r$");
t1 = gce(); t1.font_size = 5;

xstring(0.31, 0.04, "$\omega_0$");
t2 = gce(); t2.font_size = 5;

a = gca();
a.isoview = "on";
a.tight_limits = "on";
a.data_bounds = [-1.35, -1.35; 1.85, 1.85];
a.auto_scale = "off";
a.margins = [0.14, 0.05, 0.11, 0.12];
a.font_size = 3;

xlabel("$\text{Re}(z)$", "fontsize", 4);
ylabel("$\text{Im}(z)$", "fontsize", 4);
title("$\text{Pole-Zero Pattern of } x_1(n) = (r^n \sin\omega_0 n)u(n)$", "fontsize", 4);

xrect(0.68, 1.80, 1.12, 0.84);
box = gce();
box.fill_mode = "on";
box.background = color("white");
box.foreground = color("black");

y_rows = [1.68, 1.48, 1.28, 1.08];
labels = [
    "$\text{Unit circle}$",
    "$|z| = r$",
    "$\text{Zero } (z = 0)$",
    "$\text{Poles } (r e^{\pm j\omega_0})$"
];

plot([0.73, 0.93], [y_rows(1), y_rows(1)], 'k--', 'Thickness', 1.5);
plot([0.73, 0.93], [y_rows(2), y_rows(2)], 'b:', 'Thickness', 2);
plot(0.83, y_rows(3), 'ro', 'MarkerSize', 9, 'Thickness', 2);
plot(0.83, y_rows(4), 'bx', 'MarkerSize', 11, 'Thickness', 2.5);

for i = 1:4
    xstring(0.98, y_rows(i), labels(i));
    lbl = gce();
    lbl.font_size = 4;
    bb = stringbox(lbl);
    y_mid = (min(bb(2, :)) + max(bb(2, :))) / 2;
    lbl.data(2) = lbl.data(2) + (y_rows(i) - y_mid);
end
