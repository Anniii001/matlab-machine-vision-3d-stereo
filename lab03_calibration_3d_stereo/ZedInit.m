%%  ZedInit.m
%
%	Version: 	1.1
%	Author:		Stephan Neser
%	Date:		22.01.2020
%               24.01.2023 Changed to webcam interface (FF)
%
%% Initialise ZED-M camera.
%  Establish connection to the camera and set resolution
function vid = ZedInit()
% Connect to ZED-M camera
vid = webcam('ZED');
% Set video resolution
vid.Resolution = vid.AvailableResolutions{1};
% Get image size
%[height, width, channels] = size(snapshot(vid));
% Wait a second (or two) to allow camera to stabilize 
pause(1) % for full resolution 5 to 7s are necessary, ZedAquire will take care about that.
