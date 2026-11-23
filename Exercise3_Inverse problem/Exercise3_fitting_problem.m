%% Inverse problem: retrieve optical properties
% Exercise 3
% Objective: 
% Load simulated-experimental curves and find the optical properties mua and musprime
% that best fit the data.
% 1. load Homo_MC.mat.
% 2. implement a simple fit using the command lsqcurvefit.
% 3. try to fit the 4 curves at different Source-Detector distance. What do
%    you observe?
% 4. try different set of initial parameters and fit. What do you observe?
%    Is the result changing with the initial guess?
% 5. Start with initial guess the exact parameters of MC simulations:
%    mua = 0.1cm-1 and musp = 10cm-1. 
%    - Calculate the ChiSquare.
%    - Run the fit and calculate the ChiSquare using the fitted mua and
%    musp. 
%    - compare it to the one calcualated above. What do you observe?
clearvars;
close all;
%% define parameters
n = 1.4;    % refractive index of the medium
dt = 5;     % time step [ps]
N = 2000;   % number of time points
t = (0:N-1) * dt + dt/2;  % time vector [ps]
t = t';
%% load simulated data
load Homo_MC.mat
iMC = 3; % select one           
%   iMC = 1 --> SD distance of 1cm;
%   iMC = 2 --> SD distance of 2cm;
%   iMC = 3 --> SD distance of 3cm;
%   iMC = 4 --> SD distance of 4cm;
ydata = yMC(:,iMC);
%% set Source-Detector distance accordingly to the choice above
SourcePos = [0, 0, 0];
DetPos = [iMC, 0, 0]; % [cm]

%% Normalize data to the area
ydata = ydata./sum(ydata);  

%% ================== START INVERSE PROBLEM ==============================
%% Set initial guess of mua/musp
mua0 = 0.01;    % [cm-1] absorption coefficient
musp0 = 15;     % [cm-1] reduced scattering coefficient

%% plot data vs initial guess
ymodel = TDSemiInfinite_EBC_normalized(SourcePos,DetPos,n,mua0,musp0,t);

figure(1),subplot(1,2,1),semilogy(t,ydata,t,ymodel),
ylim([1e-4 1e-1]),xlabel('time (ps)'),
ylabel('[arb. units]'),grid,title('Initial guess')

% Define the fitting function
fitFunc = @(params, t) TDSemiInfinite_EBC_normalized(SourcePos, DetPos, n, params(1), params(2), t);

% Initial guess for the parameters [mua, musp]
initialParams = [mua0, musp0];

% Set options for lsqcurvefit
options = optimoptions('lsqcurvefit', 'Display', 'iter-detailed', 'PlotFcns', @optimplotfval);
% options.FunctionTolerance = 1e-6;
% Perform the curve fitting
[fittedParams, chi2] = lsqcurvefit(fitFunc, initialParams, t, ydata, [], [], options);

% Extract fitted parameters
mua_fit = fittedParams(1);
musp_fit = fittedParams(2);
%% diplay fitted parameters results
fprintf('Fitted Parameters:\n');
fprintf('  mua: \t%.3f cm^-1\n', mua_fit);
fprintf('  musp: %.3f cm^-1\n', musp_fit);

% Generate model with fitted parameters
ymodel_fit = fitFunc(fittedParams, t);
% Plot the fitted model against the data
figure(1), subplot(1,2,2),semilogy(t, ydata,t, ymodel_fit),grid
ylim([1e-4 1e-1]), xlabel('time (ps)'),
ylabel('[arb. units]'),
legend('Data', 'Fitted Model'),title('Fitted model')

fprintf('Chi2 with fitted parameters : %.3e\n', chi2);

ymodel_true = TDSemiInfinite_EBC_normalized(SourcePos, DetPos, n, 0.1, 10, t);
chi2_true = sum((ydata - ymodel_true).^2);
fprintf('Chi2 with exact MC parameters : %.3e\n', chi2_true);