clear; clc;

% 1. Задання матриці коефіцієнтів A та вектора вільних членів b (Варіант 9)
A = [3,  1,  1, -1;
    1,  5,  3, -1;
    1, -2,  5, -2;
    3, -1,  2,  7];

b = [7; 9; 3; 14];

disp('=== 1. ТОЧНІ МЕТОДИ ===');
% Метод зворотної скісної риски та mldivide
x_backslash = A \ b;
x_mldivide  = mldivide(A, b);

% Функція linsolve
x_linsolve = linsolve(A, b);

% Метод LU-розкладання
[L, U, P] = lu(A);
y_lu = L \ (P * b);
x_lu = U \ y_lu;

% Метод QR-розкладання
[Q, R] = qr(A);
y_qr = Q' * b;
x_qr = R \ y_qr;

fprintf('Розв''язок (A\\b):      [%s]\n', num2str(x_backslash', '%.6f  '));
fprintf('Розв''язок (linsolve): [%s]\n', num2str(x_linsolve', '%.6f  '));
fprintf('Розв''язок (LU):       [%s]\n', num2str(x_lu', '%.6f  '));
fprintf('Розв''язок (QR):       [%s]\n\n', num2str(x_qr', '%.6f  '));

% 2. Приведення системи до нормального вигляду x = alpha*x + beta
n = length(b);
alpha = zeros(n, n);
beta = zeros(n, 1);

for i = 1:n
    beta(i) = b(i) / A(i, i);
    for j = 1:n
        if i ~= j
            alpha(i, j) = -A(i, j) / A(i, i);
        end
    end
end

eps = 1e-6;

% 3. Метод простих ітерацій
x_mpi = beta; % початкове наближення x(0) = beta
iter_mpi = 0;
while true
    x_next = alpha * x_mpi + beta;
    iter_mpi = iter_mpi + 1;
    if max(abs(x_next - x_mpi)) < eps
        break;
    end
    x_mpi = x_next;
end
x_mpi = x_next;
res_mpi = norm(b - A * x_mpi); % нев'язка

% 4. Метод Зейделя
x_seidel = beta; % початкове наближення x(0) = beta
iter_seidel = 0;
while true
    x_old = x_seidel;
    for i = 1:n
        sum1 = alpha(i, 1:i-1) * x_seidel(1:i-1);
        sum2 = alpha(i, i+1:n) * x_old(i+1:n);
        x_seidel(i) = beta(i) + sum1 + sum2;
    end
    iter_seidel = iter_seidel + 1;
    if max(abs(x_seidel - x_old)) < eps
        break;
    end
end
res_seidel = norm(b - A * x_seidel); % нев'язка

disp('=== 2. ІТЕРАЦІЙНІ МЕТОДИ (eps = 10^-6) ===');
fprintf('Метод простих ітерацій:\n');
fprintf('  Розв''язок: [%s]\n', num2str(x_mpi', '%.6f  '));
fprintf('  Ітерацій:  %d\n', iter_mpi);
fprintf('  Нев''язка:  %e\n\n', res_mpi);

fprintf('Метод Зейделя:\n');
fprintf('  Розв''язок: [%s]\n', num2str(x_seidel', '%.6f  '));
fprintf('  Ітерацій:  %d\n', iter_seidel);
fprintf('  Нев''язка:  %e\n', res_seidel);