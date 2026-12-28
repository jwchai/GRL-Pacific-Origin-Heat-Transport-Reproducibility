clear; close all; clc;
here=fileparts(mfilename('fullpath'));
load(fullfile(here,'Figure01_data.mat'));
assert(exist('m_proj','file')==2,'Requires M_Map on MATLAB path.');
out_file=fullfile(here,'Figure01.png');
fig=figure('Color','w','Position',[80 80 1700 720]);
tiledlayout(1,2,'TileSpacing','compact','Padding','compact');

ax1=nexttile;
m_proj('lambert','long',lon_range,'lat',lat_range); hold on;
m_contourf(lon_plot,lat,total_cross_MW_m,40,'LineStyle','none');
caxis(clim); colormap(ax1,balance_cmap);
m_contour(lon_plot,lat,bathy_m,[-200 -500 -1000 -2000 -3000], ...
    'Color',[0.35 0.35 0.35],'LineWidth',0.55);
m_contour(lon_plot,lat,bathy_m,[-200 -1000], ...
    'Color',[0.05 0.05 0.05],'LineWidth',0.90);
m_gshhs_l('patch',[0.78 0.78 0.74],'EdgeColor',[0.25 0.25 0.25]);
m_grid('box','fancy','tickdir','out','fontsize',20, ...
    'xtick',140:20:240,'ytick',69:3:81);
m_quiver(lonq,latq,eq,nq,arrow_scale,'Color','k', ...
    'LineWidth',1.9,'MaxHeadSize',1.8);
m_text(170,82,'(a) Total cross-slope heat transport', ...
    'fontsize',24,'fontweight','bold','fontname','Times New Roman','Color','k');

ax2=nexttile;
m_proj('lambert','long',lon_range,'lat',lat_range); hold on;
m_contourf(lon_plot,lat,eddy_cross_visual_MW_m,45,'LineStyle','none');
caxis(clim); colormap(ax2,balance_cmap);
m_contour(lon_plot,lat,bathy_m,[-200 -500 -1000 -2000 -3000], ...
    'Color',[0.35 0.35 0.35],'LineWidth',0.55);
m_contour(lon_plot,lat,bathy_m,[-200 -1000], ...
    'Color',[0.05 0.05 0.05],'LineWidth',0.90);
m_gshhs_l('patch',[0.78 0.78 0.74],'EdgeColor',[0.25 0.25 0.25]);
m_grid('box','fancy','tickdir','out','fontsize',20, ...
    'xtick',140:20:240,'ytick',69:3:81);
m_text(162,81,'(b) Divergent eddy-stirring cross-slope heat transport', ...
    'fontsize',24,'fontweight','bold','fontname','Times New Roman','Color','k');

cb=colorbar(ax2,'southoutside');
cb.Position=[0.27 0.10 0.46 0.025];
cb.Label.String='Cross-slope heat transport (MW m^{-1})';
cb.Label.FontSize=20;
cb.Ticks=-20:5:20;
set(fig,'PaperPositionMode','auto');
print(fig,out_file,'-dpng','-r220');
close(fig);

