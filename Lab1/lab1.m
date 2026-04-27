clear;
close all;
clc;

%% 1. Завантаження зображень з MATLAB
img1 = imread('pout.tif');
img2 = imread('cameraman.tif');
img3 = imread('coins.png');

%% 2. Відображення
figure, imshow(img1), title('pout');
figure, imshow(img2), title('cameraman');
figure, imshow(img3), title('coins');

%% 3. Інформація
disp('Інформація про img1:');
whos img1
size(img1)

%% 4. Збереження
imwrite(img1, 'saved_pout.jpg');
imwrite(img2, 'saved_cameraman.png');

%% 5. Гістограми
figure, imhist(img1), title('Гістограма pout');
figure, imhist(img2), title('Гістограма cameraman');

%% 6. Контрастування
img1_contrast = imadjust(img1);
figure, imshow(img1_contrast), title('Контраст');

%% 7. Негатив
img1_negative = imadjust(img1, [0 1], [1 0]);
figure, imshow(img1_negative), title('Негатив');