%% Plot only; all scientific quantities are prepared in the adjacent data file.
clear; close all; clc;
here=fileparts(mfilename('fullpath'));
load(fullfile(here,'FigureS02_data.mat'));

assert(exist('cmocean','file')==2,'Requires cmocean.');
fig=figure('Color','w','Position',[100 100 1500 650],'Visible','off','Renderer','painters');
layout=tiledlayout(fig,2,2,'TileSpacing','compact','Padding','compact');
fields={T_mer,T_zon,S_mer,S_zon};
names={'Temperature','Temperature','Salinity','Salinity'};
coords={lat_edges,lon_edges,lat_edges,lon_edges};
labels={'Latitude (°N)','Longitude (°E)','Latitude (°N)','Longitude (°E)'};
directions={'lat','lon','lat','lon'}; widths=[0.1 0.5 0.1 0.5]; letters='abcd';
for k=1:4
 ax=nexttile(layout,k);
 pcolor(ax,coords{k},z_plot,fields{k}); shading(ax,'flat');
 if mod(k,2)==1
  xlim(ax,[76 79]); xticks(ax,76:0.5:79);
 else
  xlim(ax,[-175 -145]); xticks(ax,-175:5:-145);
 end
 xlabel(ax,labels{k}); ylabel(ax,'Depth (m)');
 title(ax,sprintf('(%c) %s (%s-binned mean), d%s=%.2f°',letters(k),names{k},directions{k},directions{k},widths(k)));
 cb=colorbar(ax);
 if k<=2
  colormap(ax,cmocean('thermal')); clim(ax,[-2 3]); cb.Label.String='Temperature (°C)';
 else
  colormap(ax,cmocean('haline')); clim(ax,[32 34]); cb.Label.String='Salinity';
 end
 ylim(ax,[-1500 0]); yticks(ax,-1500:500:0); set(ax,'Color','w');
end
drawnow;
exportgraphics(fig,fullfile(here,'FigureS02.png'),'Resolution',300);
