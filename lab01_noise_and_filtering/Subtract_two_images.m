
% Read images (replace filenames)
I1 = imread('Noise Image 1.png');
I2 = imread('Noise Image 2.png');

% Convert to grayscale if RGB
if ndims(I1)==3, I1 = rgb2gray(I1); end
if ndims(I2)==3, I2 = rgb2gray(I2); end

% Display the original images for comparison
figure;
subplot(1, 2, 1);
imshow(I1);
title('Original Image 1');
subplot(1, 2, 2);
imshow(I2);
title('Original Image 2');

% Convert to double for arithmetic
I1d = double(I1);
I2d = double(I2);

% Plot histogram for both images
figure;
subplot(1, 2, 1);
histogram(I1d(:), 256);
xlabel('Intensity');
ylabel('Counts');
title('Histogram of Image 1');

subplot(1, 2, 2);
histogram(I2d(:), 256);
xlabel('Intensity');
ylabel('Counts');
title('Histogram of Image 2');

% Subtract images
D = I1d - I2d;        % difference image (can be negative)

% Reshape into linear array (column vector)
dvec = reshape(D, [], 1);

% Plot histogram of difference values
figure;
histogram(dvec, 256);        % adjust bin count as needed
xlabel('Intensity difference');
ylabel('Counts');
title('Histogram of Image Difference');

% Calculate standard deviation as average noise amplitude n
n = std(dvec(:));

% Display result
fprintf('Average noise amplitude (std): %g\n', n);

% Display the subtracted image with scaled colors
figure;
imshow(mat2gray(D)); % Scale the difference image to [0, 1] for display
title('Subtracted Image');