%% Single-pixel camera and compressive sensing
% Exercise 4
% Objective:
% Simulate a single-pixel camera measurement and compare direct inversion
% with compressive sensing reconstruction using LASSO.
% 1. Import reference.jpg and downsample it to 32x32 to match the patterns.
% 2. Import patterns.mat and create the measurement vector.
% 3. Invert the measurement to find the original image.
% 4. Add Gaussian noise at different intensities and invert the image.
% 5. Simulate compressive sensing by setting part of the measurements to zero
%    and evaluate the image quality with PSNR.
% 6. Implement compressive sensing with LASSO and evaluate the image quality
%    with PSNR.

clear
close all

%% Exercise 4.1: import and downsample the reference image
img = im2double(imread('reference.jpg'));   % load grayscale image in [0, 1]
img32 = imresize(img, [32, 32]);            % downsample to 32x32 pixels

%% Exercise 4.2: load patterns and create the measurement vector
load('patterns.mat');   % loads M (1024x1024 scrambled Hadamard patterns)
% In M, each row corresponds to a pattern and columns are the pattern pixels

%% Exercise 4.3: invert the measurement to retrieve the original image

%% Exercise 4.4: add Gaussian noise at different intensities and invert
noise_levels = [0.1, 0.5, 1, 2, 5];     % standard deviation of additive noise

%% Exercise 4.5 & 4.6: compressive sensing by zeroing measurements and PSNR

%% Exercise 4.7 & 4.8: compressive sensing with LASSO and PSNR evaluation
lambda = 0.01;                              % L1 regularization parameter

%% PSNR calculation
function val = compute_psnr(img_ref, img_rec)
    val = 0;
end
