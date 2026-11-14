% 1. Завантаження вбудованих даних
% Генерація тестових даних для кластеризації (імітація fcmdata)
rng(42); % фіксація генератора випадкових чисел для стабільного результату
fcmdata = [randn(50,2) + repmat([2 2], 50, 1); ...
    randn(50,2) + repmat([-2 -2], 50, 1); ...
    randn(50,2) + repmat([2 -2], 50, 1)];

% 2. Кластеризація на 3 кластери
[centers3, U3, objFcn3] = fcm(fcmdata, 3);

% 3. Кластеризація на 4 кластери
[centers4, U4, objFcn4] = fcm(fcmdata, 4);

% 4. Побудова графіків результатів для порівняння
figure('Name', 'Нечітка кластеризація (Лабораторна №19)', 'Position', [100, 100, 1000, 450]);

% --- Графік для 3 кластерів ---
subplot(1, 2, 1);
plot(fcmdata(:,1), fcmdata(:,2), 'o', 'MarkerSize', 5, 'Color', [0.5 0.5 0.5]);
hold on;
maxU3 = max(U3);
index1_3 = find(U3(1,:) == maxU3);
index2_3 = find(U3(2,:) == maxU3);
index3_3 = find(U3(3,:) == maxU3);

plot(fcmdata(index1_3,1), fcmdata(index1_3,2), 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
plot(fcmdata(index2_3,1), fcmdata(index2_3,2), 'go', 'MarkerSize', 6, 'MarkerFaceColor', 'g');
plot(fcmdata(index3_3,1), fcmdata(index3_3,2), 'bo', 'MarkerSize', 6, 'MarkerFaceColor', 'b');
plot(centers3(:,1), centers3(:,2), 'kx', 'MarkerSize', 14, 'LineWidth', 3);
title('Кластеризація на 3 кластери');
xlabel('X1'); ylabel('X2');
grid on; hold off;

% --- Графік для 4 кластерів ---
subplot(1, 2, 2);
plot(fcmdata(:,1), fcmdata(:,2), 'o', 'MarkerSize', 5, 'Color', [0.5 0.5 0.5]);
hold on;
maxU4 = max(U4);
index1_4 = find(U4(1,:) == maxU4);
index2_4 = find(U4(2,:) == maxU4);
index3_4 = find(U4(3,:) == maxU4);
index4_4 = find(U4(4,:) == maxU4);

plot(fcmdata(index1_4,1), fcmdata(index1_4,2), 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
plot(fcmdata(index2_4,1), fcmdata(index2_4,2), 'go', 'MarkerSize', 6, 'MarkerFaceColor', 'g');
plot(fcmdata(index3_4,1), fcmdata(index3_4,2), 'bo', 'MarkerSize', 6, 'MarkerFaceColor', 'b');
plot(fcmdata(index4_4,1), fcmdata(index4_4,2), 'mo', 'MarkerSize', 6, 'MarkerFaceColor', 'm');
plot(centers4(:,1), centers4(:,2), 'kx', 'MarkerSize', 14, 'LineWidth', 3);
title('Кластеризація на 4 кластери');
xlabel('X1'); ylabel('X2');
grid on; hold off;

% 5. Виведення координат центрів та фінальних значень цільової функції в консоль
disp('--- Центри для 3 кластерів ---');
disp(centers3);
fprintf('Фінальне значення цільової функції (3 кластери): %.4f\n\n', objFcn3(end));

disp('--- Центри для 4 кластерів ---');
disp(centers4);
fprintf('Фінальне значення цільової функції (4 кластери): %.4f\n', objFcn4(end));