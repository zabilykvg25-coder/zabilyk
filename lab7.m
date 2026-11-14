% Лабораторна робота №7 (Варіант 9)
% Рівняння: y' = x^2 * cos(y) + 0.1
% Задача Коші

clear; clc;

% 1. Вхідні дані
x0 = 0;          % Початкове значення x (за потреби змініть)
xk = 1;          % Кінцеве значення x (за потреби змініть)
y0 = 0;          % Початкова умова y(x0) (за потреби змініть)
n = 10;          % Кількість кроків
h = (xk - x0)/n; % Крок сітки

x = x0:h:xk;     % Вузли сітки

% Права частина рівняння за Варіантом 9: y' = f(x, y)
f = @(t, y) (t^2) * cos(y) + 0.1; 

%% 2. Метод Ейлера
y_euler = zeros(1, length(x));
y_euler(1) = y0;

for i = 1:n
    y_euler(i+1) = y_euler(i) + h * f(x(i), y_euler(i));
end

%% 3. Метод Рунге – Кутта 4-го порядку
y_rk4 = zeros(1, length(x));
y_rk4(1) = y0;

for i = 1:n
    xi = x(i);
    yi = y_rk4(i);

    k1 = f(xi, yi);
    k2 = f(xi + h/2, yi + h*k1/2);
    k3 = f(xi + h/2, yi + h*k2/2);
    k4 = f(xi + h, yi + h*k3);

    y_rk4(i+1) = yi + (h/6) * (k1 + 2*k2 + 2*k3 + k4);
end

%% 4. Вбудований розв'язувач ode45 (точний еталон)
[t_ode, y_ode] = ode45(f, [x0 xk], y0);

%% 5. Виведення результатів та побудова графіків
figure;
plot(x, y_euler, '-o', 'LineWidth', 1.5); hold on;
plot(x, y_rk4, '-s', 'LineWidth', 1.5);
plot(t_ode, y_ode, '--r', 'LineWidth', 2);
grid on;

legend('Метод Ейлера', 'Метод Рунге – Кутта', 'ode45 (еталон)', 'Location', 'NorthWest');
xlabel('x');
ylabel('y');
title('Варіант 9: Порівняння чисельних методів (Задача Коші)');

% Виведення таблиці результатів у командне вікно MATLAB
fprintf('   x\t\t Ейлер\t\t Рунге-Кутта\n');
fprintf('------------------------------------\n');
for i = 1:length(x)
    fprintf('%.2f\t %.4f\t\t %.4f\n', x(i), y_euler(i), y_rk4(i));
end