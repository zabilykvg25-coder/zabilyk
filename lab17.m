% Лабораторна робота №17
% Клітинний автомат "Гра Життя" (Конвей)

clc; clear; close all;

% Розмір ігрового поля
n = 32; 
grid = rand(n, n) > 0.75; % випадкова початкова популяція

figure('Name', 'Гра Життя', 'NumberTitle', 'off');
colormap([1 1 1; 0 0.5 0]); % білий (мертві) / зелений (живі)

for step = 1:40
    % Візуалізація
    imagesc(grid);
    axis square;
    title(sprintf('Клітинний автомат "Життя" | Час життя: %d', step));
    drawnow;
    pause(0.2);

    % Підрахунок сусідів з урахуванням періодичних граничних умов
    neighborCount = zeros(n, n);
    for i = 1:n
        for j = 1:n
            count = 0;
            for di = -1:1
                for dj = -1:1
                    if di == 0 && dj == 0, continue; end
                    ni = mod(i + di - 1, n) + 1;
                    nj = mod(j + dj - 1, n) + 1;
                    count = count + grid(ni, nj);
                end
            end
            neighborCount(i, j) = count;
        end
    end

    % Застосування правил народження/загибелі Конвея
    born = (neighborCount == 3) & (~grid);
    survive = ((neighborCount == 2) | (neighborCount == 3)) & grid;
    grid = born | survive;
end