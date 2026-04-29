clear;
close all;
clc;

%% 1. Завантаження
I = imread('coins.png');
figure, imshow(I), title('Оригінал');

%% 2. Перетворення в grayscale (на всяк випадок)
if size(I,3) == 3
    I = rgb2gray(I);
end

%% 3. Бінаризація (Otsu)
level = graythresh(I);
BW = imbinarize(I, level);

figure, imshow(BW), title('Бінаризація (Otsu)');

%% 4. Інверсія (щоб об'єкти були білими)
BW_inv = imcomplement(BW);
figure, imshow(BW_inv), title('Інверсія');

%% 5. Морфологічна обробка
se = strel('disk', 3);

% видалення шуму
BW_clean = imopen(BW_inv, se);

% заповнення дірок
BW_filled = imfill(BW_clean, 'holes');

figure, imshow(BW_filled), title('Після морфології');

%% 6. Пошук об'єктів
[L, num] = bwlabel(BW_filled);

figure, imshow(label2rgb(L)), title(['Об''єкти: ', num2str(num)]);

%% 7. Порівняння
figure
subplot(2,3,1), imshow(I), title('Оригінал')
subplot(2,3,2), imshow(BW), title('Binary')
subplot(2,3,3), imshow(BW_inv), title('Inverted')
subplot(2,3,4), imshow(BW_clean), title('Clean')
subplot(2,3,5), imshow(BW_filled), title('Filled')
subplot(2,3,6), imshow(label2rgb(L)), title('Objects')