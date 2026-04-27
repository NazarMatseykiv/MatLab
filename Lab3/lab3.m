clear;
close all;
clc;

%% 1. Завантаження зображення
I = imread('cameraman.tif');
figure, imshow(I), title('Оригінал');

%% 2. Імітація розмиття (blur)
PSF = fspecial('motion', 15, 45); % довжина 15, кут 45°
blurred = imfilter(I, PSF, 'conv', 'circular');

figure, imshow(blurred), title('Розмите зображення');

%% 3. Відновлення без шуму (inverse filter)
restored_inv = deconvwnr(blurred, PSF, 0);

figure, imshow(restored_inv), title('Відновлення без шуму');

%% 4. Додаємо шум
blurred_noise = imnoise(blurred, 'gaussian', 0, 0.001);

figure, imshow(blurred_noise), title('Blur + Noise');

%% 5. Відновлення з шумом (Wiener)
restored_wiener = deconvwnr(blurred_noise, PSF, 0.01);

figure, imshow(restored_wiener), title('Wiener відновлення');

%% 6. Порівняння
figure
subplot(2,3,1), imshow(I), title('Оригінал')
subplot(2,3,2), imshow(blurred), title('Blur')
subplot(2,3,3), imshow(blurred_noise), title('Blur+Noise')
subplot(2,3,4), imshow(restored_inv), title('Inverse')
subplot(2,3,5), imshow(restored_wiener), title('Wiener')