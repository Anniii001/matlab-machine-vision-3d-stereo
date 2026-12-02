%%  cv_lab3_sequence_acquisition.m
%
%	Version: 	1.1	
%	Author:		Stephan Neser
%	Date:		22.01.2020
%               24.01.2023 Changed to webcam interface (FF)
%
%   Sequence Acquisition for ZEDm
%   needs:  ZedAcquire.m
%           ZedInit.m
%
%   Use this script to acquire calibration sequences for ZEDm
%
%   Instructions:
%
%   This script consists of 4 sections:
%   
%   (1) Camera Init     
%   Inits the camera and creates the vid object needed for image
%   acquisition. Do not call this section, if the vid object already exists 
%   and the camera is already started!
%   
%   (2) Initialize Image Stack
%   Initializes the stack acquisition. It simply sets a base path and a
%   sequence number. Since the number is increased before writing the
%   images, the initial number mostly will be a zero, so the sequence will
%   start with image number 1. Please adjust the names and paths according
%   to your needs. The base path gives the directory where storage shall
%   happen. Leave this empty to work in your current working directory. The
%   routine will create two subdirs (Cam1 und Cam2) in this directory. This
%   is necessary, since Matlabs stereoCameraCalibrator wants the images         
%   in seperate directories. The base name gives the first part of the 
%   name. The default is "img". 
%   
%   (3) Acquire and check for checkerboard pattern
%   Acquires and image pair, checks for calibration patterns and displays
%   the images and the found pattern (if any).
%
%   (4) Add image to sequence
%   After a pair of images has acquired successfully, use this section to
%   store the image pair. The current image number is incremented 
%   automatically. After executing (1) and (2), use (3) and (4)
%   sequentially to acquire as much calibration images as needed.
%
%

%%  (1) Camera Init  (only, if not yet initialized!)

vid = ZedInit();

%% (2)  Initialize image stack
%
curImageNr = 0;
baseDir = 'test';
baseName = 'img';
mkdir(baseDir,'Cam01');
mkdir(baseDir,'Cam02');
basePath1 = baseDir+"/Cam01/"+baseName;
basePath2 = baseDir+"/Cam02/"+baseName;

%% (3) Acquire and check for checkerboard pattern
%
[I1, I2] = ZedAcquire(vid);
imshowpair(I1,I2,'ColorChannels','red-cyan');

% Detect checkerboard images on I0 and I1 and display them with detected
%  points on the targets
close all;

% Process I1
[imgPts1,boardSize1] = detectCheckerboardPoints(I1);
figure, 
imshow(I1);
hold on;
if size(imgPts1,2) > 0
        plot(imgPts1(:,1),imgPts1(:,2),'r*','MarkerSize',10);
end
hold off;

% Process I2
[imgPts2,boardSize1] = detectCheckerboardPoints(I2);
figure,
imshow(I2);
hold on;
if size(imgPts2,2) > 0
        plot(imgPts2(:,1),imgPts2(:,2),'r*','MarkerSize',10);
end
hold off;

%% (4)	Add current images to image stack
%
curImageNr = curImageNr+1;
name1 = sprintf('%s_Cam01_%i%s',basePath1,curImageNr,'.png');
name2 = sprintf('%s_Cam02_%i%s',basePath2,curImageNr,'.png');
imwrite(I1,name1);
imwrite(I2,name2);

