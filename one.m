clc; clear;

x_values = [0.1, 0.5, 5.0];
n_max = 6;

for i = 1:3
    x = x_values(i);
    term = 1.0;
    approx_val = term;

    for n = 1:n_max
        prev_val = approx_val;
        term = term * (x / n);
        approx_val = approx_val + term;
        ea = abs((approx_val - prev_val) / approx_val) * 100;
    end

    fprintf('x = %.1f | Approx = %.6f | Error = %.6f%%\n', x, approx_val, ea);
end