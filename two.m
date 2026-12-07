clc; clear; close all;

% 1. กำหนดค่าพารามิเตอร์ตามสไลด์
R = 200;        % Ohms
L = 5;          % Henrys
C = 1e-4;       % Farads

dt = 0.01;      % Step size (s)
t_end = 0.1;    % เวลาสุดท้าย (s)

t = 0:dt:t_end;
N = length(t);
q = zeros(1, N);
i = zeros(1, N);

% ค่าเริ่มต้นที่ t = 0
q(1) = 1.0;
i(1) = 0.0;

% 2. คำนวณและแสดงตารางผลลัพธ์ 
fprintf('t\t\ti(t)\t\tq(t)\n');
fprintf('----------------------------------------\n');
fprintf('%.2f\t\t%.4f\t\t%.4f\n', t(1), i(1), q(1));

for n = 1:(N - 1)
    dq_dt = i(n);
    di_dt = -(R/L)*i(n) - (1/(L*C))*q(n);

    q(n+1) = q(n) + dq_dt * dt;
    i(n+1) = i(n) + di_dt * dt;

    fprintf('%.2f\t\t%.4f\t\t%.4f\n', t(n+1), i(n+1), q(n+1));
end

% 3. ตอบข้อ (b): พล็อตกราฟกระแส i(t) และประจุ q(t) เทียบกับเวลา t
figure;

subplot(2,1,1); % กราฟบน: กระแสไฟฟ้า i(t)
plot(t, i, 'r-o', 'LineWidth', 1.5, 'MarkerFaceColor', 'r');
grid on;
xlabel('Time t (s)');
ylabel('Current i (A)');
title('Current i(t) vs Time (Euler''s Method)');

subplot(2,1,2); % กราฟล่าง: ประจุไฟฟ้า q(t)
plot(t, q, 'b-s', 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
grid on;
xlabel('Time t (s)');
ylabel('Charge q (C)');
title('Charge q(t) vs Time (Euler''s Method)');