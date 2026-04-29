clear;
close all;
clc;

%% 1. Завантаження зображення
I = imread('rice.png');
figure, imshow(I), title('Оригінал');

%% 2. Поворот зображення
rotated = imrotate(I, 45);
figure, imshow(rotated), title('Поворот 45°');

%% 3. Масштабування
scaled_up = imresize(I, 2);      % збільшення
scaled_down = imresize(I, 0.5);  % зменшення

figure, imshow(scaled_up), title('Збільшення x2');
figure, imshow(scaled_down), title('Зменшення x0.5');

%% 4. Зсув (трансляція)
tform = affine2d([1 0 0; 0 1 0; 50 30 1]);
translated = imwarp(I, tform);

figure, imshow(translated), title('Зсув');

%% 5. Віддзеркалення
flipped = fliplr(I);
figure, imshow(flipped), title('Віддзеркалення');

%% 6. Комбіноване перетворення
tform2 = affine2d([1.2 0.2 0; 0.2 1.2 0; 0 0 1]);
combined = imwarp(I, tform2);

figure, imshow(combined), title('Афінне перетворення');

%% 7. Порівняння
figure
subplot(2,3,1), imshow(I), title('Оригінал')
subplot(2,3,2), imshow(rotated), title('Rotate')
subplot(2,3,3), imshow(scaled_up), title('Scale')
subplot(2,3,4), imshow(translated), title('Translate')
subplot(2,3,5), imshow(flipped), title('Flip')
subplot(2,3,6), imshow(combined), title('Affine')