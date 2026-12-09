%% Color palettes

% Okabe-Ito palette (for categorical data)
OI.orange     = [230, 159, 0]   / 255;
OI.skyBlue    = [86, 180, 233]  / 255;
OI.blueGreen  = [0, 158, 115]   / 255;
OI.yellow     = [240, 228, 66]  / 255;
OI.blue       = [0, 114, 178]   / 255;
OI.vermillion = [213, 94, 0]    / 255;
OI.purple     = [204, 121, 167] / 255;

% Nord color palette (for visualizations)
Nord.nord0  = [46, 52, 64]   / 255; 
Nord.nord1  = [59, 66, 82]   / 255;
Nord.nord2  = [67, 76, 94]   / 255;
Nord.nord3  = [76, 86, 106]  / 255;
Nord.nord4  = [216, 222, 233]/ 255;
Nord.nord5  = [229, 233, 240]/ 255;
Nord.nord6  = [236, 239, 244]/ 255;
Nord.nord7  = [143, 188, 187]/ 255;
Nord.nord8  = [136, 192, 208]/ 255;
Nord.nord9  = [129, 161, 193]/ 255;
Nord.nord10 = [94, 129, 172] / 255;
Nord.nord11 = [191, 97, 106] / 255;
Nord.nord12 = [235, 203, 139] / 255;    
Nord.nord13 = [191, 144, 0] / 255;
Nord.nord14 = [133, 153, 0] / 255;
Nord.nord15 = [180, 142, 173] / 255;

% set up the default stylings for all figures
set(groot, ...
    'defaultTextInterpreter', 'latex', ...
    'defaultAxesTickLabelInterpreter', 'latex', ...
    'defaultLegendInterpreter', 'latex', ...
    'defaultTextFontSize', 11, ...
    'defaultAxesFontSize', 11, ...
    'defaultLegendFontSize', 11, ...
    'defaultLineLineWidth', 2, ...
    'defaultAxesBox', 'on', ...
    'defaultAxesXGrid', 'on', ...
    'defaultAxesYGrid', 'on', ...
    'defaultAxesZGrid', 'on');
