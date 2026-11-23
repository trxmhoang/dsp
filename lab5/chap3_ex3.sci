//chap3_ex3
clear; clc; clf;

theta = linspace(0, 2*%pi, 300);
gray_col = color(225, 225, 225);
white_col = color(255, 255, 255);

function plot_ring_roc(r1, r2, lim, title_str)
    x_outer = r2 * cos(theta); y_outer = r2 * sin(theta);
    x_inner = r1 * cos(theta); y_inner = r1 * sin(theta);

    xfpoly(x_outer, y_outer);
    e = gce(); e.background = gray_col; e.line_mode = "off";

    xfpoly(x_inner, y_inner);
    e = gce(); e.background = white_col; e.line_mode = "off";

    plot(x_outer, y_outer, "b--", "thickness", 1.5);
    plot(x_inner, y_inner, "b--", "thickness", 1.5);

    // Axes
    plot([-lim, lim], [0, 0], "k-");
    plot([0, 0], [-lim, lim], "k-");

    a = gca();
    a.data_bounds = [-lim, -lim; lim, lim];
    a.isoview = "on";
    xlabel("Re(z)"); ylabel("Im(z)");
    title(title_str);
endfunction

function plot_ext_roc(r, lim, title_str)
    x_sq = [-lim, lim, lim, -lim];
    y_sq = [-lim, -lim, lim, lim];
    x_c = r * cos(theta); y_c = r * sin(theta);

    xfpoly(x_sq, y_sq);
    e = gce(); e.background = gray_col; e.line_mode = "off";

    xfpoly(x_c, y_c);
    e = gce(); e.background = white_col; e.line_mode = "off";

    plot(x_c, y_c, "b--", "thickness", 1.5);

    plot([-lim, lim], [0, 0], "k-");
    plot([0, 0], [-lim, lim], "k-");

    a = gca();
    a.data_bounds = [-lim, -lim; lim, lim];
    a.isoview = "on";
    xlabel("Re(z)"); ylabel("Im(z)");
    title(title_str);
endfunction

subplot(2, 2, 1);
plot_ring_roc(1/3, 2, 3, "(a) ROC: 1/3 < |z| < 2");

subplot(2, 2, 2);
plot_ext_roc(2, 3.5, "(b) ROC: |z| > 2");

subplot(2, 2, 3);
plot_ring_roc(1/3, 2, 3, "(c) ROC: 1/3 < |z| < 2");

subplot(2, 2, 4);
plot_ring_roc(1/2, 3, 4, "(d) ROC: 1/2 < |z| < 3");
