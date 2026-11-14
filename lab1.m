clear; clc; close all;

% 1. Функція та її похідні (Варіант 9: tg(0.2x + 0.3) = x^2 - 1)
f   = @(x) tan(0.2*x + 0.3) - x.^2 + 1;
df  = @(x) 0.2 ./ (cos(0.2*x + 0.3)).^2 - 2*x;

% 2. Графіки (загальний та інтервал ізоляції [1, 2])
figure(1);
fplot(f, [-3, 3], 'LineWidth', 1.5);
hold on; yline(0, 'k--'); xline(0, 'k--');
grid on;
title('Графік функції f(x) = tg(0.2x + 0.3) - x^2 + 1');
xlabel('x'); ylabel('f(x)');

a = 1; b = 2; % межі інтервалу ізоляції

figure(2);
fplot(f, [a, b], 'b', 'LineWidth', 1.5);
hold on; yline(0, 'r--');
grid on;
title('Інтервал ізоляції кореня [1, 2]');
xlabel('x'); ylabel('f(x)');

% 3. Метод простих ітерацій (точність 0.0001)
fi = @(x) x + (tan(0.2*x + 0.3) - x.^2 + 1) / 3;
eps1 = 0.0001;
x = a;
iter_mpi = 0;
while true
    xn = fi(x);
    iter_mpi = iter_mpi + 1;
    if abs(xn - x) < eps1, break; end
    x = xn;
end
x_mpi = xn;

% 4. Метод Ньютона (точність 10^-6)
eps2 = 1e-6;
x = b; % початкове наближення x0 = 2
iter_newton = 0;
while true
    xn = x - f(x) / df(x);
    iter_newton = iter_newton + 1;
    if abs(xn - x) < eps2, break; end
    x = xn;
end
x_newton = xn;

% 5. Метод бісекцій (точність 0.0001)
a_b = a; b_b = b;
iter_bisect = 0;
while (b_b - a_b) / 2 > eps1
    c = (a_b + b_b) / 2;
    if f(a_b) * f(c) < 0
        b_b = c;
    else
        a_b = c;
    end
    iter_bisect = iter_bisect + 1;
end
x_bisect = (a_b + b_b) / 2;

% 6. Метод хорд (точність 0.0001)
x_curr = a;
iter_chord = 0;
while true
    x_next = x_curr - (f(x_curr) / (f(b) - f(x_curr))) * (b - x_curr);
    iter_chord = iter_chord + 1;
    if abs(x_next - x_curr) < eps1, break; end
    x_curr = x_next;
end
x_chord = x_next;

% 7. Виведення результатів
fprintf('=== РЕЗУЛЬТАТИ (ВАРІАНТ 9) ===\n');
fprintf('1. Прості ітерації (eps=1e-4): x = %.6f | ітерацій: %d | перевірка f(x) = %e\n', x_mpi, iter_mpi, f(x_mpi));
fprintf('2. Метод Ньютона (eps=1e-6):   x = %.8f | ітерацій: %d | перевірка f(x) = %e\n', x_newton, iter_newton, f(x_newton));
fprintf('3. Метод бісекцій (eps=1e-4):  x = %.6f | ітерацій: %d | перевірка f(x) = %e\n', x_bisect, iter_bisect, f(x_bisect));
fprintf('4. Метод хорд (eps=1e-4):      x = %.6f | ітерацій: %d | перевірка f(x) = %e\n', x_chord, iter_chord, f(x_chord));