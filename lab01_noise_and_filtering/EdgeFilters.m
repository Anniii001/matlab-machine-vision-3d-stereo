clc; clear; close all;

% Read Lenna image (in same folder as script)
Irgb = imread('C:\Users\anike\OneDrive\Desktop\HDA Documents\CV Lab Documents\Lab 1\AniketAnkit\Lena.tif');

% Safe conversion: works for RGB *and* grayscale images
I = im2gray(Irgb);      % instead of rgb2gray(Irgb)

I = im2double(I);       % optional, for

%% 1. Sobel X and Y using fspecial + imfilter
hSobelY = fspecial('sobel');    % emphasizes horizontal edges (vertical grad)
hSobelX = hSobelY';             % emphasizes vertical edges (horizontal grad)

Gx_sobel = imfilter(double(I), hSobelX, 'replicate');
Gy_sobel = imfilter(double(I), hSobelY, 'replicate');
Mag_sobel = hypot(Gx_sobel, Gy_sobel);

%% 2. Prewitt X and Y
hPrewittY = fspecial('prewitt');
hPrewittX = hPrewittY';

Gx_prewitt = imfilter(double(I), hPrewittX, 'replicate');
Gy_prewitt = imfilter(double(I), hPrewittY, 'replicate');
Mag_prewitt = hypot(Gx_prewitt, Gy_prewitt);

%% 3. Laplacian
alpha = 0.2;                    % default shape parameter
hLap = fspecial('laplacian', alpha);
Lap = imfilter(double(I), hLap, 'replicate');

%% 4. edge() function (binary edge maps)
E_sobel   = edge(I, 'sobel');   % gradient + NMS + threshold
E_prewitt = edge(I, 'prewitt');
E_log     = edge(I, 'log');    % Laplacian of Gaussian
E_canny   = edge(I, 'canny');  % for discussion / comparison

%% 5. Show results
figure('Name','Original');
imshow(I); title('Original (gray)');

figure('Name','Sobel and Prewitt');
subplot(2,3,1); imshow(mat2gray(Gx_sobel));    title('Sobel G_x');
subplot(2,3,2); imshow(mat2gray(Gy_sobel));    title('Sobel G_y');
subplot(2,3,3); imshow(mat2gray(Mag_sobel));   title('|G| Sobel');

subplot(2,3,4); imshow(mat2gray(Gx_prewitt));  title('Prewitt G_x');
subplot(2,3,5); imshow(mat2gray(Gy_prewitt));  title('Prewitt G_y');
subplot(2,3,6); imshow(mat2gray(Mag_prewitt)); title('|G| Prewitt');

figure('Name','Laplacian');
imshow(mat2gray(Lap)); title('Laplacian response');

figure('Name','edge() results');
subplot(2,2,1); imshow(E_sobel);   title('edge - Sobel');
subplot(2,2,2); imshow(E_prewitt); title('edge - Prewitt');
subplot(2,2,3); imshow(E_log);     title('edge - LoG');
subplot(2,2,4); imshow(E_canny);   title('edge - Canny');
