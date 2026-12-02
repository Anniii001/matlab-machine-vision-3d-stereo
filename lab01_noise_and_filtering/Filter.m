img = imread('C:\Users\anike\OneDrive\Desktop\HDA Documents\CV Lab Documents\Lab 1\AniketAnkit\Ex1.4a\Noise Image 1.png');
img1 = imread('C:\Users\anike\OneDrive\Desktop\HDA Documents\CV Lab Documents\Lab 1\AniketAnkit\Ex1.4a\Noise Image 2.png');

imshowpair(img, img1, 'montage')
diff = double(img) - double(img1);
Noise_Value_Original = std2(diff);

% 3x3 Median Filter
medfltimage1 = medfilt3(img, [3 3 3]);
medfltimage2 = medfilt3(img1, [3 3 3]);
diff2 = double(medfltimage1) - double(medfltimage2);
Noise_Value1 = std2(diff2);

% 3x3 Binomial Filter
Binom3_Image1 = imfilter(img, ([1 2 1]' * [1 2 1]) / 16, 'symmetric');
Binom3_Image2 = imfilter(img1, ([1 2 1]' * [1 2 1]) / 16, 'symmetric');
diff4 = double(Binom3_Image1) - double(Binom3_Image2);
Noise_Value2 = std2(diff4);

% 5x5 Binomial Filter
Binom5_Image1 = imfilter(img, ([1 4 6 4 1]' * [1 4 6 4 1]) / 256, 'symmetric');
Binom5_Image2 = imfilter(img1, ([1 4 6 4 1]' * [1 4 6 4 1]) / 256, 'symmetric');
diff5 = double(Binom5_Image1) - double(Binom5_Image2);
Noise_Value3 = std2(diff5);

% 7x7 Binomial Filter
Binom7_Image1 = imfilter(img, ([1 6 15 20 15 6 1]' * [1 6 15 20 15 6 1]') / 4096, 'symmetric');
Binom7_Image2 = imfilter(img1, ([1 6 15 20 15 6 1]' * [1 6 15 20 15 6 1]') / 4096, 'symmetric');
diff6 = double(Binom7_Image1) - double(Binom7_Image2);
Noise_Value4 = std2(diff6);

% plot the graph
figure;
bar([Noise_Value_Original, Noise_Value1, Noise_Value2, Noise_Value3, Noise_Value4]);
xlabel('Filter Type');
ylabel('Noise Value');
title('Noise Values for Different Filters');
xticks(1:5);
xticklabels({'Original', '3x3 Median', '3x3 Binomial', '5x5 Binomial', '7x7 Binomial'});
grid on;