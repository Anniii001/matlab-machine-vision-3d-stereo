%%  cv_lab3_stereo_measurements.m
%
%	Version: 	1.2
%	Author:		Stephan Neser
%	Date:		22.01.2020
%               24.01.2023 Changed to webcam interface (FF)
%
%   Code snippets for stereo measurements with ZEDm
%
%   needs:  ZedAcquire.m
%           ZedInit.m
%			CalibrationParameters for ZEDm in variable stereoParams
%
%   Instructions:
%
%   This script consists of 6 sections:
%   
%   (1) Camera Init     
%   (2) Acquire an image pair
%   (3) Select points in I1 and display their epipolar lines in I2
%   (4) Rectify an image pair (given stereo calibration) and display an anaglyph   
%   (5) Triangulate point pair, images must be undistorted 
%   (6) Create and display disparity map   
%   (7) Reconstruct scene into a point cloud and display it   
%
%%  (1)     Camera Init

% Init device (if not yet initialized)
vid = ZedInit();

%% (2) Acquire an image pair from ZEDm and show as an anaglyph
[I1, I2] = ZedAcquire(vid);
figure,
imshowpair(I1,I2,'ColorChannels','red-cyan');
%% (3)  Select points in I1 and display their epipolar lines in I2 (double click for the last point)
close all;
imshow(I1);
[x1, y1] = getpts();
epiLines = epipolarLine(stereoParams.FundamentalMatrix,[x1 y1]);
close all;
imshowpair(I1,I2,'ColorChannels','red-cyan');
hold on;
% Plot Points
plot(x1,y1,'ro','MarkerSize',15);
% Plot Epipolar Lines
lineEndpoints = lineToBorderPoints(epiLines,size(I1))
line(lineEndpoints(:,[1,3])',lineEndpoints(:,[2,4])');

%% (4)  Rectify an image pair (given stereo calibration) and display an anaglyph
[I1r, I2r] = rectifyStereoImages(I1,I2,stereoParams,'OutputView','full');  % Try: OutputView: valid, full 
figure,
imshowpair(I1r,I2r,'ColorChannels','red-cyan');
I1rg = rgb2gray(I1r);   % Grayscale version of I1r
I2rg = rgb2gray(I2r);   % Grayscale version of I2r


%% (5)  Triangulate point pair, images must be undistorted
% When the stereo rig is calibrated, we can use extract the 3D coordinates 
% of object points or for measurement purposes. This works for every image
% pair captured with the camera, we do not need to refer to one of the 
% calibration images!

% For triangulation we need undistorted images
I1u = undistortImage(I1,stereoParams.CameraParameters1);
I2u = undistortImage(I2,stereoParams.CameraParameters2);

% Select points in I1u, double click for the last point
close all;
imshow(I1u);
[x1, y1] = getpts();

% Now select the corresponding points in I2u
imshow(I2u);
[x2, y2] = getpts();

% Triangulate the point pairs. This is where the reconstuction happens
% The function returns the 3D points in array p3
p3 = triangulate([x1 y1],[x2 y2],stereoParams)

% To measure the length of an object, we calculate the euclidian distance between the first two points
norm(p3(1,:)-p3(2,:))

%% 5b: Show epipolar line in undistorted images
close all;
imshow(I1u);
[x1, y1] = getpts();
epiLines = epipolarLine(stereoParams.FundamentalMatrix,[x1 y1]);
close all;
imshowpair(I1u,I2u,'ColorChannels','red-cyan');
hold on;
% Plot Points
plot(x1,y1,'ro','MarkerSize',15);
% Plot Epipolar Lines
lineEndpoints = lineToBorderPoints(epiLines,size(I1))
line(lineEndpoints(:,[1,3])',lineEndpoints(:,[2,4])');




%% (6)  Create and display disparity map
 

% Compute the disparity map through semi-global matching. 
% The matching is highly dependent on the structure of the scene and the matching parameters.
% Try to estimate the disparity range by examination of your rectified images (try display as red-cyan anaglyph)
% Try to vary the uniqueness parameter and examine its effects 
disparityRange = [0 128];
uniquenessThreshold = 32;
disparityMap = disparitySGM(I1rg,I2rg,'DisparityRange',disparityRange,'UniquenessThreshold',uniquenessThreshold);% Display the disparity map. Set the display range to the same value as the disparity range.
figure
imshow(disparityMap,disparityRange)
title('Disparity Map')
colormap jet
colorbar

%% (7)  Reconstruct scene into a point cloud and display it

% Project the image points into 3D
xyzPoints = reconstructScene(disparityMap,stereoParams);

% Copy the points to a point cloud object. 
% Division by 1000 transfers from mm to meter to make scales better
% readable
pc = pointCloud(xyzPoints./1000,'Color',I1r);

% Create a streaming point cloud viewer
figure,
player3D = pcplayer([-3, 3], [-3, 3], [0, 8], 'VerticalAxis', 'y', ...
    'VerticalAxisDir', 'down');

% Visualize the point cloud
view(player3D, pc);


