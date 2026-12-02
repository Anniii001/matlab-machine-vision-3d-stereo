%% CV EIT Lab2 support script Harris-Corner-Detector and Hough-Transform
%
%   Stephan Neser 2019, FF 2024
%
%   Script for Hough transform and Harris corner detector
%
%   This script is organized in sections. Each section performs a well
%   defined task.
%   You can start a section by placing the cursor inside the section and
%   press Ctrl+Enter on Windows, Cmd+Enter on OSX
% 
%   To start your experiments load an image with the first section
%   
%   To experiment with the Harris corner detector, use the second section.
%   Please feel free to look up the other options of the corner detector in
%   the online help or to experiment with the other feature detectors of
%   the Computer Vision Systems Toolbox
%
%   To experiment with the Hough-Transform (HT) execute the Hough-Section first.
%   It will carry out all computations for the Hough-Transform.
%   The following sections depend on this and plot different results of the
%   HT. Please feel free to experiment with different parameter settings.



%% Read image, convert to greyscale and rotate by angle gamma
%  Modify the path to load other images and experiment with them!
gamma = 0;
I = imread('D:\HDA Documents\CV Lab Documents\Lab 2\Lab02_V024\PART2 (2.6)\calibration image 2.png');
%Convert image to graylevel, but only if it is a color image
if size(I,3) == 3 
    Ib = rgb2gray(I);
else 
    Ib = I;
end
% Rotate image by an angle gamma (default gamma = 0!)    
%Ib = imrotate(Ib,gamma);
%% Harris corner detector
% With this section you can apply the Harris corner detector to Ib
% and show its results
points = detectHarrisFeatures(Ib,'MinQuality', 0.15, 'FilterSize', 9);
strongest = selectStrongest(points,300);  % Use this, if needed, to sort out weakt points
imshow(I);
hold on;
plot(strongest);

%%
Ib = imopen(Ib,strel('diamond',3));
Ib = imfilter(Ib,fspecial('gaussian',[10 10],2),'replicate');

%% Hough-Transformation
% in this section we perform the hough transform
% always execute this section before attempting any plots in the 
% following sections!

% Parameter block
% Adjust this according to your needs
nPeaks = 23;        % How many of the strongest peaks shall we extract?
fillGap = 20;        % Lentgh of gaps in pixels that will be filled during line extraction
minLength = 10;      % Minimum length a line must have to be extracted
threshold = 0.2;     % Minimum peak height relative to maximum peak to be accepted as a peak

% This are all functions needed for the hough transform
edgeImage     = edge(Ib,'sobel');          % Create edge image
[H,theta,rho] = hough(edgeImage);          % Perform Hough transform
peaks         = houghpeaks(H,nPeaks,...    % extract the strongest peaks
                          'Threshold',threshold);

lines         = houghlines(edgeImage,... % find line segments on the found lines
                           theta,...
                           rho,...
                           peaks,...
                           'FillGap',fillGap,...
                           'MinLength',minLength);


%% Plot original image and edge image
figure, 
imshowpair(Ib, edgeImage,'montage');
%% Plot Hough-Buffer with strongest peaks
figure,

imshow(imadjust(H/max(max(H))),'XData',theta,'YData',rho,'InitialMagnification','fit');
title('Hough Buffer');
xlabel('\theta'), ylabel('\rho');
axis on, axis normal, hold on;
hold on
plot(theta(peaks(:,2)),rho(peaks(:,1)),'s','color','red');

%% Show hough buffer in 3D
figure, mesh(H);
title('Hough Buffer 3D Plot');
xlabel('\theta'), ylabel('\rho');

%% Plot detected line segments
figure, imshow(Ib), hold on
max_len = 0;
for k = 1:length(lines)
   % Extract start and end point of line seqment k
   xy = [lines(k).point1; lines(k).point2];
    
   % Plot it
   plot(xy(:,1),xy(:,2),'LineWidth',2,'Color','green');

   % Plot beginnings and ends of lines
   plot(xy(1,1),xy(1,2),'x','LineWidth',2,'Color','yellow');
   plot(xy(2,1),xy(2,2),'x','LineWidth',2,'Color','red');

end

