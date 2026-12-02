% Read the two noisy images from part (a)
img  = imread('C:\Users\anike\OneDrive\Desktop\HDA Documents\CV Lab Documents\Lab 1\Shiva\NoisyPic.tif');
img1 = imread('C:\Users\anike\OneDrive\Desktop\HDA Documents\CV Lab Documents\Lab 1\Shiva\NoisyPic2.tif');

% Convert to double for calculations
imgd  = double(img);
img1d = double(img1);

% Original noise estimate (no filtering) 
diff0 = imgd - img1d;
noiseOriginal = std2(diff0);          % standard deviation of difference image

% 3x3 median filter
med3_1 = medfilt3(img,  [3 3 3]);     % 3‑D median filter in MATLAB
med3_2 = medfilt3(img1, [3 3 3]);
diff_med3  = double(med3_1) - double(med3_2);
noise_med3 = std2(diff_med3);

% 3x3 binomial filter
h3 = [1 2 1]' * [1 2 1];              % binomial kernel ≈ small Gaussian
h3 = h3 / sum(h3(:));
bin3_1 = imfilter(img,  h3, 'symmetric');   % mirror boundary handling
bin3_2 = imfilter(img1, h3, 'symmetric');
diff_bin3  = double(bin3_1) - double(bin3_2);
noise_bin3 = std2(diff_bin3);

% 5x5 binomial filter
h5 = [1 4 6 4 1]' * [1 4 6 4 1];      % wider, stronger smoothing
h5 = h5 / sum(h5(:));
bin5_1 = imfilter(img,  h5, 'symmetric');
bin5_2 = imfilter(img1, h5, 'symmetric');
diff_bin5  = double(bin5_1) - double(bin5_2);
noise_bin5 = std2(diff_bin5);

% 7x7 binomial filter
h7 = [1 6 15 20 15 6 1]' * [1 6 15 20 15 6 1];   % even wider filter
h7 = h7 / sum(h7(:));
bin7_1 = imfilter(img,  h7, 'symmetric');
bin7_2 = imfilter(img1, h7, 'symmetric');
diff_bin7  = double(bin7_1) - double(bin7_2);
noise_bin7 = std2(diff_bin7);

% Collect and plot noise estimates
noiseVals = [noiseOriginal, noise_med3, noise_bin3, noise_bin5, noise_bin7];

figure;
plot(noiseVals,'-o','LineWidth',1.5);
grid on;

xticks(1:5);
xticklabels({'Original','Median','3x3 Binomial','5x5 Binomial','7x7 Binomial'});  % label x‑axis ticks
xtickangle(30);                              

ylabel('Noise Standard Deviation');          % y‑axis label
xlabel('Filter Type');
title('Noise Standard Deviation for Different Filters');  % plot title