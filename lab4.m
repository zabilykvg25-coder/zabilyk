clear; clc; close all;

% 1. Вихідні дані (Варіант 9)
x = (1.50:0.01:1.60)';
y = [0.51183; 0.50624; 0.50064; 0.49503; 0.48940; 0.48376; ...
    0.47811; 0.47245; 0.46678; 0.46110; 0.45540];

x_star1 = 1.50253;
x_star2 = 1.59614;

% 2. Інтерполяція засобами MATLAB (лінійні та кубічні сплайни)
y_linear1 = interp1(x, y, x_star1, 'linear');
y_linear2 = interp1(x, y, x_star2, 'linear');

y_spline1 = spline(x, y, x_star1);
y_spline2 = spline(x, y, x_star2);

fprintf('=== РЕЗУЛЬТАТИ ІНТЕРПОЛЯЦІЇ (ВАРІАНТ 9) ===\n');
fprintf('У точці x*1 = %.5f:\n', x_star1);
fprintf('  Лінійна інтерполяція:  %.5f\n', y_linear1);
fprintf('  Кубічний сплайн:       %.5f\n\n', y_spline1);

fprintf('У точці x*2 = %.5f:\n', x_star2);
fprintf('  Лінійна інтерполяція:  %.5f\n', y_linear2);
fprintf('  Кубічний сплайн:       %.5f\n\n', y_spline2);

% 3. Побудова графіків для порівняння методів
xi = linspace(min(x), max(x), 500);
yi_linear = interp1(x, y, xi, 'linear');
yi_spline = spline(x, y, xi);

figure(1);
plot(x, y, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 6); hold on;
plot(xi, yi_linear, 'b--', 'LineWidth', 1.5);
plot(xi, yi_spline, 'r-', 'LineWidth', 1.5);
grid on;
xlabel('x'); ylabel('y');
title('Інтерполяція табличної функції (Варіант 9)');
legend('Табличні дані', 'Лінійна інтерполяція', 'Кубічний сплайн', 'Location', 'Best');

% 4. Додатково пункт 6: Інтерполяція функції Рунге y = 1 / (1 + x^2)
x_runge = linspace(-3, 3, 11)';
y_runge = 1 ./ (1 + x_runge.^2);

xi_r = linspace(-3, 3, 200);
p_deg = polyfit(x_runge, y_runge, 8); % поліном 8-го степеня
yi_runge_poly = polyval(p_deg, xi_r);
yi_runge_exact = 1 ./ (1 + xi_r.^2);

figure(2);
plot(x_runge, y_runge, 'bo', 'MarkerFaceColor', 'b'); hold on;
plot(xi_r, yi_runge_poly, 'r-', 'LineWidth', 1.5);
plot(xi_r, yi_runge_exact, 'k:', 'LineWidth', 1.5);
grid on;
xlabel('x'); ylabel('y');
title('Інтерполяція функції Рунге степеневим поліномом');
legend('Вузли', 'Поліноміальна інтерполяція', 'Точна функція Рунге', 'Location', 'Best');

err_max = max(abs(yi_runge_poly - yi_runge_exact));
fprintf('Максимальна похибка інтерполяції функції Рунге: %e\n', err_max);