clear; clc; close all;

%% ===================================================
% ЗАВДАННЯ 1 (Варіант 3 з таблиці 5.1)
% Рівняння руху: x(t) = v * t + b

disp('=== ЗАВДАННЯ 1 ===');
% Вихідні дані (Варіант 3)
t_data = [0, 0.5, 1, 1.5, 2, 2.5, 3, 3.5, 4];
x_data = [3.72, 9.38, 15.53, 22, 29.52, 35.2, 42.35, 48.61, 55.51];

% Метод найменших квадратів для лінійної функції (polyfit степінь 1)
p1 = polyfit(t_data, x_data, 1);
v = p1(1); % швидкість
b = p1(2); % початковий зсув

fprintf('Апроксимаційна пряма: x(t) = %.4f * t + %.4f\n', v, b);
fprintf('Швидкість точки (v) = %.4f\n', v);

% Прогноз положення в момент часу t = 2 * T (де максимальне T = 4, тобто t = 8)
T_max = max(t_data);
t_forecast = 2 * T_max;
x_forecast = polyval(p1, t_forecast);
fprintf('Прогноз положення в момент t = %.1f: x = %.4f\n\n', t_forecast, x_forecast);

% Графік для Завдання 1
figure(1);
t_line = linspace(0, t_forecast, 100);
x_line = polyval(p1, t_line);
plot(t_data, x_data, 'bo', 'MarkerFaceColor', 'b', 'MarkerSize', 6); hold on;
plot(t_line, x_line, 'r-', 'LineWidth', 1.5);
plot(t_forecast, x_forecast, 'rs', 'MarkerFaceColor', 'r', 'MarkerSize', 8);
grid on;
xlabel('Час t'); ylabel('Переміщення x');
title('Завдання 1: Рівномірний рух матеріальної точки (Варіант 3)');
legend('Експериментальні точки', 'Пряма МНК', 'Прогноз (t=8)', 'Location', 'Best');


%% ===================================================
% ЗАВДАННЯ 2 (Варіант 9 з таблиці 5.2)

disp('=== ЗАВДАННЯ 2 ===');
% Вихідні дані (Варіант 9)
x_v9 = [0.68; 0.73; 0.80; 0.88; 0.93; 0.99];
y_v9 = [0.808; 0.894; 1.029; 1.209; 1.340; 1.523];

% Поліноміальна апроксимація (наприклад, поліном 2-го або 3-го степеня)
p2 = polyfit(x_v9, y_v9, 2);
fprintf('Коефіцієнти апроксимаційного полінома 2-го степеня:\n');
disp(p2);

% Графік для Завдання 2
xi = linspace(min(x_v9), max(x_v9), 100);
yi = polyval(p2, xi);

figure(2);
plot(x_v9, y_v9, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 6); hold on;
plot(xi, yi, 'g-', 'LineWidth', 1.5);
grid on;
xlabel('x'); ylabel('y');
title('Завдання 2: Апроксимація даних (Варіант 9)');
legend('Експериментальні точки', 'Поліноміальна регресія (МНК)', 'Location', 'Best');