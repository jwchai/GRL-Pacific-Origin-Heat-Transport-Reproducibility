%% Plot only; all scientific quantities are prepared in the adjacent data file.
clear; close all; clc;
here=fileparts(mfilename('fullpath'));
load(fullfile(here,'FigureS06_data.mat'));
assert(exist('m_proj','file')==2,'Requires M_Map on MATLAB path.');
color_limit_MW_m=10; out_png=fullfile(here,'FigureS06.png');
%% Blue-white-red colormap used by the reference 0.2-degree figure
ncol = 64;
x = linspace(0, 1, ncol)';
blue = [0.04 0.08 0.30];
blue_mid = [0.02 0.45 0.72];
% A light neutral grey at zero distinguishes sampled near-zero bins from
% genuinely empty white ocean areas.
white = [0.90 0.90 0.88];
red_mid = [0.85 0.24 0.10];
red = [0.30 0.00 0.08];
anchors_x = [0; 0.25; 0.5; 0.75; 1];
anchors_rgb = [blue; blue_mid; white; red_mid; red];
cmap = [interp1(anchors_x, anchors_rgb(:,1), x, 'pchip'), ...
        interp1(anchors_x, anchors_rgb(:,2), x, 'pchip'), ...
        interp1(anchors_x, anchors_rgb(:,3), x, 'pchip')];
cmap = min(max(cmap, 0), 1);

%% Figure
set(groot, 'defaultAxesFontName', 'Times New Roman');
set(groot, 'defaultTextFontName', 'Times New Roman');

fig = figure('Color', 'w', 'Position', [80 60 1400 1040]);
m_proj('lambert', 'long', lon_range, 'lat', lat_range);
hold on;

% Preserve the Experiment-12 filled-map visual grammar. NaN bins remain
% blank, so the figure does not imply observations where none exist.
m_contourf(LONc, LATc, F_MW_m, 80, 'LineStyle', 'none');
colormap(cmap);
caxis([-color_limit_MW_m color_limit_MW_m]);

% Bathymetric context, following the processed reference plot.
m_contour(lon_bathy, lat_bathy, H, ...
    [-200 -500 -1000 -2000 -3000], ...
    'Color', [0.36 0.36 0.36], 'LineWidth', 0.70);
m_contour(lon_bathy, lat_bathy, H, [-200 -1000], ...
    'Color', [0.03 0.03 0.03], 'LineWidth', 1.15);

m_coast('patch', [0.78 0.78 0.74], ...
    'EdgeColor', [0.25 0.25 0.25]);
m_grid('box', 'fancy', ...
    'tickdir', 'out', ...
    'fontsize', 20, ...
    'xtick', -220:20:-120, ...
    'ytick', 69:3:81);

title('Corrected eddy-contained heat transport', ...
    'FontSize', 23, ...
    'FontWeight', 'bold', ...
    'FontName', 'Times New Roman', ...
    'Color', 'k');

m_text(-217.5, 69.55, sprintf('%.1f%c bins; n %c 1; positive = downslope', ...
    bin_size_deg, char(176), char(8805)), ...
    'fontsize', 12, ...
    'fontname', 'Times New Roman', ...
    'Color', [0.20 0.20 0.20], ...
    'BackgroundColor', 'w', ...
    'Margin', 2);

cb = colorbar('southoutside');
% cb.Position = [0.25 0.075 0.50 0.026];
cb.Label.String = 'Mean eddy-contained heat transport (MW m^{-1})';
cb.Label.FontSize = 19;
cb.TickDirection = 'out';
cb.FontSize = 19
cb.Box = 'off';
cb.Ticks = -20:5:20;
caxis([-20 20])
set(gca, 'FontName', 'Times New Roman');
set(fig, 'PaperPositionMode', 'auto');
exportgraphics(fig, out_png, 'Resolution', 300);
