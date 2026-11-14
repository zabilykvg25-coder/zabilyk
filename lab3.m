clear; clc; close all;

% 1. Графічна локалізація (Варіант 9: побудова неявних функцій)
figure(1);
fimplicit(@(x,y) sin(x + y) - 1.2*x - 0.1, [-2, 2, -2, 2], 'b', 'LineWidth', 1.5);
hold on;
fimplicit(@(x,y) x.^2 + y.^2 - 1, [-2, 2, -2, 2], 'r', 'LineWidth', 1.5);
grid on;
xlabel('x'); ylabel('y');
title('Графіки рівнянь СНР (Варіант 9)');
legend('sin(x+y) - 1.2x = 0.1', 'x^2 + y^2 = 1', 'Location', 'Best');

% 2. Задання системи функцій
fun = @(v) [
    sin(v(1) + v(2)) - 1.2*v(1) - 0.1;
    v(1)^2 + v(2)^2 - 1
    ];

% Початкове наближення (беремо з першої чверті десь біля x=0.5, y=0.8 з кола)
x0 = [0.5; 0.8]; 

% 3. Розв'язання за допомогою fsolve (з виводом ітерацій)
options = optimset('Display', 'iter', 'TolFun', 1e-4);
[x_sol, fval, exitflag, output] = fsolve(fun, x0, options);

% 4. Виведення результатів
fprintf('\n=== РЕЗУЛЬТАТИ РОЗВ''ЯЗАННЯ СНР (ВАРІАНТ 9) ===\n');
fprintf('Знайдений розв''язок:\n');
fprintf('  x1 (x) = %.6f\n', x_sol(1));
fprintf('  x2 (y) = %.6f\n', x_sol(2));
fprintf('Кількість ітерацій: %d\n', output.iterations);
fprintf('Значення нев''язок (fval): [%e, %e]\n', fval(1), fval(2));