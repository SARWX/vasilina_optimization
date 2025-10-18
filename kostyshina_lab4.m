%% Лабораторная работа 4
% Анализ функции f(x1, x2) = x1^2 + x2^2
% Точки: A(0,1), B(1/sqrt(2), 1/sqrt(2)), C(1,0)

clear; clc; close all;

%% 1. Определение функции и ее производных
syms x1 x2;

% Исходная функция
f = x1^2 + x2^2;
fprintf('Функция: f(x1, x2) = %s\n', char(f));

% Градиент функции (вектор-столбец)
grad_f = gradient(f, [x1, x2]);
fprintf('Градиент: ∇f = [%s; %s]\n', char(grad_f(1)), char(grad_f(2)));

% Матрица Гессе
H = hessian(f, [x1, x2]);
fprintf('Матрица Гессе: H = [%s, %s; %s, %s]\n', ...
        char(H(1,1)), char(H(1,2)), char(H(2,1)), char(H(2,2)));

%% 2. Заданные точки
A = [0; 1];
B = [1/sqrt(2); 1/sqrt(2)];
C = [1; 0];

points = [A, B, C];
point_names = {'A', 'B', 'C'};

fprintf('\n=== АНАЛИЗ ТОЧЕК ===\n');

%% 3. Анализ для каждой точки
for i = 1:size(points, 2)
    point = points(:, i);
    name = point_names{i};
    
    % Значение функции в точке
    f_val = double(subs(f, [x1, x2], point'));
    
    % Градиент в точке
    grad_val = double(subs(grad_f, [x1, x2], point'));
    
    % Матрица Гессе в точке
    H_val = double(subs(H, [x1, x2], point'));
    
    fprintf('\nТочка %s = (%.3f, %.3f)\n', name, point(1), point(2));
    fprintf('  Значение функции: f(%s) = %.3f\n', name, f_val);
    fprintf('  Градиент: ∇f(%s) = [%.3f; %.3f]\n', name, grad_val(1), grad_val(2));
    fprintf('  Норма градиента: ||∇f(%s)|| = %.3f\n', name, norm(grad_val));
end

%% 4. ДЕТАЛЬНЫЙ АНАЛИЗ ТОЧКИ B
fprintf('\n=== ДЕТАЛЬНЫЙ АНАЛИЗ ТОЧКИ B ===\n');

% a) Вычисление градиента в точке B
grad_B = double(subs(grad_f, [x1, x2], B'));
fprintf('a) Градиент в точке B: ∇f(B) = [%.3f; %.3f]\n', grad_B(1), grad_B(2));

% b) Координаты точки начала вектора градиента
fprintf('b) Начало вектора градиента: B = (%.3f, %.3f)\n', B(1), B(2));

% c) Координаты точки конца вектора градиента
B_end = B + grad_B;
fprintf('c) Конец вектора градиента: B'' = (%.3f, %.3f)\n', B_end(1), B_end(2));

% d) Длина вектора градиента
grad_norm = norm(grad_B);
fprintf('d) Длина вектора градиента: ||∇f(B)|| = %.3f\n', grad_norm);

% f) Матрица Гессе в точке B
H_B = double(subs(H, [x1, x2], B'));
fprintf('f) Матрица Гессе в точке B:\n');
disp(H_B);

%% 5. ПОСТРОЕНИЕ ГРАФИКОВ
fprintf('\n=== ПОСТРОЕНИЕ ГРАФИКОВ ===\n');

% Создание сетки для построения
[x1_grid, x2_grid] = meshgrid(linspace(-1.5, 1.5, 50), linspace(-1.5, 1.5, 50));
f_grid = x1_grid.^2 + x2_grid.^2;

% Определение уровней для линий уровня
f_A = double(subs(f, [x1, x2], A'));
f_B = double(subs(f, [x1, x2], B'));
f_C = double(subs(f, [x1, x2], C'));

levels = unique([f_A, f_B, f_C, 0.2, 0.5, 1, 1.5]);

%% Основной график с линиями уровня и градиентом
figure('Position', [100, 100, 1200, 900]);

% График 1: Линии уровня и градиент
subplot(1, 2, 1);
hold on; grid on;

% Построение линий уровня
contour(x1_grid, x2_grid, f_grid, levels, 'LineWidth', 1.5);
colorbar;

% Отметка точек A, B, C
plot(A(1), A(2), 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r', 'DisplayName', 'Точка A');
plot(B(1), B(2), 'go', 'MarkerSize', 8, 'MarkerFaceColor', 'g', 'DisplayName', 'Точка B');
plot(C(1), C(2), 'bo', 'MarkerSize', 8, 'MarkerFaceColor', 'b', 'DisplayName', 'Точка C');

% Построение вектора градиента в точке B
quiver(B(1), B(2), grad_B(1), grad_B(2), 0.5, 'LineWidth', 3, ...
       'Color', 'm', 'DisplayName', 'Градиент ∇f(B)');

% Настройки графика
xlabel('x_1'); ylabel('x_2');
title('Линии уровня функции f(x1,x2) = x1^2 + x2^2 и градиент');
legend('show', 'Location', 'best');
axis equal;

% Подписи значений функции в точках
text(A(1)+0.1, A(2), sprintf('f=%.1f', f_A), 'Color', 'red', 'FontSize', 10);
text(B(1)+0.1, B(2), sprintf('f=%.1f', f_B), 'Color', 'green', 'FontSize', 10);
text(C(1)+0.1, C(2), sprintf('f=%.1f', f_C), 'Color', 'blue', 'FontSize', 10);

%% График 2: 3D поверхность
subplot(1, 2, 2);
surf(x1_grid, x2_grid, f_grid, 'EdgeAlpha', 0.3);
hold on;

% Отметка точек на 3D поверхности
plot3(A(1), A(2), f_A, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
plot3(B(1), B(2), f_B, 'go', 'MarkerSize', 8, 'MarkerFaceColor', 'g');
plot3(C(1), C(2), f_C, 'bo', 'MarkerSize', 8, 'MarkerFaceColor', 'b');

xlabel('x_1'); ylabel('x_2'); zlabel('f(x1,x2)');
title('3D поверхность функции');
colorbar;
grid on;

%% 6. Вывод дополнительной информации в командное окно
fprintf('\n=== ВЫВОДЫ ===\n');
fprintf('1. Все точки A, B, C лежат на линии уровня f(x) = 1\n');
fprintf('2. Градиент в каждой точке направлен от центра координат\n');
fprintf('3. Длина градиента увеличивается с расстоянием от центра\n');
fprintf('4. Матрица Гессе постоянна и положительно определена\n');
fprintf('5. Функция является строго выпуклой\n');

fprintf('\nАнализ завершен! Проверьте графики для визуализации результатов.\n');