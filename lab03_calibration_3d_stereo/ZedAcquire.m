%%  ZedAcquire.m
%
%	Version: 	1.2
%	Author:		Stephan Neser
%	Date:		22.01.2020
%               24.01.2023 Changed to webcam interface (FF)
%               17.12.2025 Wait until exposure control finished
%
%% Acquire a stereo image pair from the ZEDm camera.
% The function gets the video object as an parameter an returns
% the two acquired images
%
function [I1,I2] = ZedAcquire(vid)
    loop=0;
    maxloop=15;
    while(loop<maxloop) % Wait until auto exposure did its work..
        I = snapshot(vid);
        [count, bins]=imhist(I);
        if(count(256) > 100000) % image overexposed?
            loop=loop+1;        % Grab one more time ..
            if (loop==1) fprintf('Image overexposed, please wait: %d..',loop);
            else fprintf('%d..', loop)
            end
            pause(0.5)          % .. after a while.
        else
           loop=maxloop;
        end
    end
    fprintf('image grabbed\n');
    w = size(I,2)/2;
    h = size(I,1);
    I1 = I(:,1:w,1:3);
    I2 = I(:,w+1:2*w,1:3);
end

