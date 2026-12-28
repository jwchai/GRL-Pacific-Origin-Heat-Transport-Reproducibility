%% Figure S5 — plot prepared eddy detection counts (365-day archive).
% Reconstructed version; the original manuscript counts have not been recovered.
clear; close all; clc;
here=fileparts(mfilename('fullpath'));
load(fullfile(here,'FigureS05_data.mat'));
% MATLAB Histogram requires row vectors and one more edge than count.
radius_edges_km = double(radius_edges_km(:).');
radius_counts = double(radius_counts(:).');
depth_edges_m = double(depth_edges_m(:).');
depth_counts = double(depth_counts(:).');
assert(numel(radius_edges_km)==numel(radius_counts)+1,'Radius histogram edge/count mismatch.');
assert(numel(depth_edges_m)==numel(depth_counts)+1,'Depth histogram edge/count mismatch.');

fig=figure('Color','w','Position',[100 100 1200 450]);
tiledlayout(1,2,'TileSpacing','compact','Padding','compact');
ax=nexttile;
histogram(ax,'BinEdges',radius_edges_km,'BinCounts',radius_counts,'FaceColor',[214 39 40]/255,'EdgeColor','k','LineWidth',1.5);
xlabel('Core radius (km)'); ylabel('Count');
title('(a) Distribution of eddy core radius','FontSize',20,'FontWeight','bold','FontName','Times');
grid on; set(ax,'FontSize',20,'FontWeight','bold','FontName','Times');
ylim([0 60000]); % updated axis for complete-year counts; original 45000 clips actual data
ax=nexttile;
histogram(ax,'BinEdges',depth_edges_m,'BinCounts',depth_counts,'FaceColor',[31 119 180]/255,'EdgeColor','k','LineWidth',1.5);
set(ax,'YDir','normal','FontSize',20,'FontWeight','bold','FontName','Times');
xlabel('Core depth (m)');ylabel('Count');
title('(b) Distribution of eddy core depth','FontSize',20,'FontWeight','bold','FontName','Times');grid on;
set(fig,'PaperPositionMode','auto');
print(fig,fullfile(here,'FigureS05.png'),'-dpng','-r600');
