% Лабораторна робота №16 (Варіант: n = 19)
% Дослідження порогу перколяції на квадратній гратці

clc; clear; close all;

% 1. Визначення розмірності гратки за формулою n = k + 10 (де k = 9)
n = 19; 

% 2. Дослідження для різної ймовірності p (наприклад, поблизу порогу перколяції p_c ≈ 0.59)
p = 0.6;   % Можеш змінювати від 0.1 до 0.9 для спостереження

% Стохастичне моделювання конфігурації гратки
A = zeros(n, n);
for i = 1:n
    for j = 1:n
        if rand(1) > p  % якщо випадкове число більше p, вузол зайнятий (1), інакше 0
            A(i, j) = 1;
        end
    end
end

% 3. Візуалізація гратки
figure('Name', 'Перколяція на гратці', 'NumberTitle', 'off');
imagesc(A);
colormap(pink);
axis square;
title(sprintf('Квадратна гратка %dx%d при p = %.2f', n, n, p));
xlabel('X');
ylabel('Y');

% 4. Дослідження залежності кількості кластерів від ймовірності p (для п. 4 завдання)
p_vector = 0.1:0.05:0.9;
num_clusters = zeros(size(p_vector));

for idx = 1:length(p_vector)
    curr_p = p_vector(idx);
    % Генерація тестової матриці для поточного p
    A_test = rand(n, n) > curr_p;
    % Знаходимо кількість компонент зв'язності (кластерів) через bwconncomp
    CC = bwconncomp(A_test);
    num_clusters(idx) = CC.NumObjects;
end

% Побудова графіка залежності кількості кластерів від p
figure('Name', 'Залежність кількості кластерів', 'NumberTitle', 'off');
plot(p_vector, num_clusters, '-bo', 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
grid on;
xlabel('Ймовірність p');
ylabel('Кількість кластерів');
title('Залежність кількості кластерів від ймовірності p (n = 19)');