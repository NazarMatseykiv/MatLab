clear;
close all;
clc;

%% 1. Завантаження зображення
I = imread('cameraman.tif');

figure, imshow(I), title('Оригінал');

%% 2. Додавання шумів
% Гаусівський шум
J_gauss = imnoise(I, 'gaussian', 0, 0.01);

% Імпульсний шум (salt & pepper)
J_sp = imnoise(I, 'salt & pepper', 0.05);

figure, imshow(J_gauss), title('Гаусівський шум');
figure, imshow(J_sp), title('Salt & Pepper шум');

%% 3. Лінійна фільтрація (згладжування)
h = ones(3,3) / 9;
F_gauss = imfilter(J_gauss, h);
F_sp = imfilter(J_sp, h);

figure, imshow(F_gauss), title('Фільтр (gaussian)');
figure, imshow(F_sp), title('Фільтр (salt & pepper)');

%% 4. Високочастотний фільтр (підвищення різкості)
h_high = [0 -1 0; -1 5 -1; 0 -1 0];
sharp = imfilter(I, h_high);

figure, imshow(sharp), title('Підвищена різкість');

%% 5. Вінерівський фільтр
wiener = wiener2(J_gauss, [5 5]);

figure, imshow(wiener), title('Wiener фільтр');

%% 6. Медіанна фільтрація
median_sp = medfilt2(J_sp);
median_gauss = medfilt2(J_gauss);

figure, imshow(median_sp), title('Median (salt & pepper)');
figure, imshow(median_gauss), title('Median (gaussian)');