
clc; close all; clear

% --- User: specify full or relative paths to two images ---
pathA = "C:\Users\anike\OneDrive\Desktop\HDA Documents\CV Lab Documents\Lab 1\AniketAnkit\Ex1.4a\Noise Image 1.png";
pathB = "C:\Users\anike\OneDrive\Desktop\HDA Documents\CV Lab Documents\Lab 1\AniketAnkit\Ex1.4a\Noise Image 2.png";

% --- Read images ---
A = imread(pathA);
B = imread(pathB);

diffpic=int16(A)-int16(B); % calculate pixel-wise difference (signed)

fig2=figure(2);
fig2.Name='difference of two images (signed image in pseudocolors)';
imagesc(diffpic), colorbar;     % display the difference with scaled colors

fig3=figure(3);
fig3.Name='difference histogram';
imhist(int8(diffpic))

avgNoise=std2(diffpic);          % calculate the standard deviation of the image -> noise


