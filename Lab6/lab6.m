clear;
close all;
clc;

%% 1. Завантаження
I = imread('coins.png');
figure, imshow(I), title('Оригінал');

%% 2. Переведення в grayscale
if size(I,3) == 3
    I = rgb2gray(I);
end

%% 3. Бінаризація
level = graythresh(I);
BW = imbinarize(I, level);

%% 4. Інверсія + очищення
BW = imcomplement(BW);
BW = imopen(BW, strel('disk',3));
BW = imfill(BW, 'holes');

figure, imshow(BW), title('Сегментація');

%% 5. Маркування об'єктів
[L, num] = bwlabel(BW);

%% 6. Витяг характеристик
stats = regionprops(L, 'Area', 'Centroid', 'BoundingBox');

%% 7. Візуалізація
figure, imshow(I), title(['Об''єкти: ', num2str(num)]);
hold on

for k = 1:num
    % Центр
    plot(stats(k).Centroid(1), stats(k).Centroid(2), 'r*')
    
    % Прямокутник
    rectangle('Position', stats(k).BoundingBox, 'EdgeColor', 'g')
    
    % Підпис площі
    text(stats(k).Centroid(1), stats(k).Centroid(2), ...
        num2str(stats(k).Area), 'Color', 'yellow');
end

hold off

%% 8. Таблиця результатів
disp('Характеристики об''єктів:')
for k = 1:num
    fprintf('Object %d: Area = %.2f\n', k, stats(k).Area);
end