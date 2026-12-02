%% CV EIT Lab2 support script blob analysis
%
%   Stephan Neser 2019, FF 2024
%
%   Script for blob analysis
%   
%   This script is organized in sections. Each section performs a well
%   defined task.
%   You can start a section by placing the cursor inside the section and
%   press Ctrl+Enter on Windows, Cmd+Enter on OSX
% 
%   To start your experiments load an image with the first section
%   
%%
% close all, clear all

%% Read an image and display it
I = imread('rice.png');
figure(1)
imshow(I), title('original image')

%% Local adaptive background correction
%  Works for bright objects on bright background.
%  For dark objects on a bright background, replace the opening ba a
%  closing operation. The background radius must be larger than the radius
%  of the largest foreground object. 
doBackgroundCorrection = false;     % set this to true to do adaptive background correction
backgroundRadius = 15;              % radius for the opening, must be larger than radius of foreground objects
if doBackgroundCorrection == true
    background = imerode(I,strel('disk',15));
    figure(11), surf(double(background(1:8:end,1:8:end))),zlim([0 255]);
    title('shading')
    set(gca,'ydir','reverse');
    I2 = I - background+mean(mean(background));
    figure(12)
    %imshowpair(I,I2,'montage'), title('shading correction');
    imshow(I2), title('shading correction');
else
    I2 = I;
end
%% Search the optimum threshold, assuming a bimodal histogram using Otsu's method and binarize the image
I2=255-I2; % If you have dark objects on a bright background, uncomment this line to invert the image
level = graythresh(I2);
bw = imbinarize(I2,level);
figure(2)
imshow(bw), title('binarized image');

%% Perform labeling in 8-connectivity and show number of objects
cc = bwconncomp(bw, 8);
NumberOfObjects = cc.NumObjects

%% Show all pixels of a specific object
n = 2; 
area51 = false(size(bw));               % Create an matrix filled with false in the size of the image!        
area51(cc.PixelIdxList{n}) = true;      % Replace the pixels of our object with true
figure(3), imshow(area51), title('Area '+ string(n));         % and show it

%% Create a label image and display it
labeled = labelmatrix(cc);
%whos labeled
RGB_label = label2rgb(labeled, @jet, 'w', 'shuffle');
figure(4), imshow(RGB_label), title('label image');

%% Perform feature extraction: find the smallest object and display it
% Refer to online help of regionprops for more features (there are many!)

myObjects = regionprops(cc, 'basic');       % feature extraction with basic features
areas = [myObjects.Area];                   % get the areas from the features
[min_area, idx] = min(areas)                % find object with smallest area

smallest = false(size(bw));                 % Display the smallest object
smallest(cc.PixelIdxList{idx}) = true;
figure(5), imshow(smallest), title('smallest object');

%% Show area distribution as histogram
nbins = 20;
figure(6), histogram(areas, nbins)
title('Histogram of Object Areas');

%% Plot centroids
centroids = cat(1,myObjects.Centroid);
figure(7), 
imshow(I);  % Display image
hold on;
plot(centroids(:,1),centroids(:,2),'+r','MarkerSize',6);
title('objects with centroids');



