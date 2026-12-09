%set up
clc, clear, close all

%Import tire data
run('tire_parameters.m');

%There are three inputs to the tire force calculation: slip angle (alpha), slip ratio (kappa) and normal load (N).
%The outputs are the longitudinal and lateral forces (F1x and F1y respectively).

% For pure longitudinal slip, alpha is zero and kappa varies
kappa1 = linspace(-0.2, 0.2, 100); % slip ratio range from -0.2 to 0.2
alpha1 = zeros(size(kappa1)); % slip angle is zero for longitudinal slip calculation

% For pure lateral slip, kappa is zero and alpha varies
kappa2 = zeros(size(alpha1)); % slip ratio is zero for lateral slip calculation
alpha2 = linspace(-0.2, 0.2, 100); % slip angle range from -0.2 to 0.2

N = [1000, 2000, 3000, 4000, 5000, 6000]; % normal loads in Newtons

% Combined-slip sweep at unit normalized slip magnitude
theta = linspace(0, 2*pi, 200);

[f1x, ~] = dpkTire(alpha1, kappa1, N(1), tir); % calculate forces for the first normal load
[f2x, ~] = dpkTire(alpha1, kappa1, N(2), tir); % calculate forces for the second normal load
[f3x, ~] = dpkTire(alpha1, kappa1, N(3), tir); % calculate forces for the third normal load
[f4x, ~] = dpkTire(alpha1, kappa1, N(4), tir); % calculate forces for the fourth normal load
[f5x, ~] = dpkTire(alpha1, kappa1, N(5), tir); % calculate forces for the fifth normal load
[f6x, ~] = dpkTire(alpha1, kappa1, N(6), tir); % calculate forces for the sixth normal load

[~, f1y] = dpkTire(alpha2, kappa2, N(1), tir); % calculate lateral forces for the first normal load
[~, f2y] = dpkTire(alpha2, kappa2, N(2), tir); % calculate lateral forces for the second normal load
[~, f3y] = dpkTire(alpha2, kappa2, N(3), tir); % calculate lateral forces for the third normal load
[~, f4y] = dpkTire(alpha2, kappa2, N(4), tir); % calculate lateral forces for the fourth normal load
[~, f5y] = dpkTire(alpha2, kappa2, N(5), tir); % calculate lateral forces for the fifth normal load
[~, f6y] = dpkTire(alpha2, kappa2, N(6), tir); % calculate lateral forces for the sixth normal load

% Sweep slip angle and slip ratio together to trace the combined-slip envelope
combinedFx = cell(size(N));
combinedFy = cell(size(N));
for i = 1:numel(N)
    kappaMax = (N(i) - tir.Fz_1) * (tir.kappa_2 - tir.kappa_1) / ...
        (tir.Fz_2 - tir.Fz_1) + tir.kappa_1;
    alphaMax = (N(i) - tir.Fz_1) * (tir.alp_2 - tir.alp_1) / ...
        (tir.Fz_2 - tir.Fz_1) + tir.alp_1;
    kappaCombined = kappaMax * cos(theta);
    alphaCombined = alphaMax * sin(theta);
    [combinedFx{i}, combinedFy{i}] = dpkTire(alphaCombined, kappaCombined, N(i), tir);
end

%% Plotting the results

run('perfectFigs.m');

figure(1); 

subplot(1,3,1); hold on;
plot(kappa1, f1x, 'Color', OI.orange);
plot(kappa1, f2x, 'Color', OI.skyBlue);
plot(kappa1, f3x, 'Color', OI.blueGreen);
plot(kappa1, f4x, 'Color', OI.yellow);
plot(kappa1, f5x, 'Color', OI.blue);
plot(kappa1, f6x, 'Color', OI.vermillion);
xlabel('Slip Ratio ($\kappa$)');
ylabel('Longitudinal Force, $F_{x}$ (N)');
% legend('$N$ = 1000 N', '$N$ = 2000 N', '$N$ = 3000 N', '$N$ = 4000 N', '$N$ = 5000 N', '$N$ = 6000 N','Interpreter','latex','FontSize',17);
    
subplot(1,3,2); hold on;
plot(alpha2, f1y, 'Color', OI.orange);
plot(alpha2, f2y, 'Color', OI.skyBlue);
plot(alpha2, f3y, 'Color', OI.blueGreen);
plot(alpha2, f4y, 'Color', OI.yellow);
plot(alpha2, f5y, 'Color', OI.blue);
plot(alpha2, f6y, 'Color', OI.vermillion);
xlabel('Slip Angle ($\alpha$)');
ylabel('Lateral Force, $F_{y}$ (N)');
legend('$N$ = 1000 N', '$N$ = 2000 N', '$N$ = 3000 N', '$N$ = 4000 N', '$N$ = 5000 N', '$N$ = 6000 N', 'Location', 'best');

subplot(1,3,3); hold on;
plot(combinedFx{1}, combinedFy{1}, 'Color', OI.orange);
plot(combinedFx{2}, combinedFy{2}, 'Color', OI.skyBlue);
plot(combinedFx{3}, combinedFy{3}, 'Color', OI.blueGreen);
plot(combinedFx{4}, combinedFy{4}, 'Color', OI.yellow);
plot(combinedFx{5}, combinedFy{5}, 'Color', OI.blue);
plot(combinedFx{6}, combinedFy{6}, 'Color', OI.vermillion);
xlabel('Longitudinal Force, $F_{x}$ (N)');
ylabel('Lateral Force, $F_{y}$ (N)');
title('Combined Slip');
