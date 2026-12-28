%% Plot only; all scientific quantities are prepared in the adjacent data file.
clear; close all; clc;
here=fileparts(mfilename('fullpath'));
load(fullfile(here,'Figure02_data.mat'));

fig=figure('Color','w','Position',[80 80 1420 780]);
tiledlayout(2,3,'TileSpacing','compact','Padding','compact');
F={F_cyclone_temp,F_cyclone_qcross,F_cyclone_qdiv;F_anticyclone_temp,F_anticyclone_qcross,F_anticyclone_qdiv};
C={C_cyclone_temp,C_cyclone_qcross,C_cyclone_qdiv;C_anticyclone_temp,C_anticyclone_qcross,C_anticyclone_qdiv};
U={Uq_cyclone,Uq_anticyclone}; V={Vq_cyclone,Vq_anticyclone};
titles={'(a) Cyclone: T'' with velocity anomaly','(b) Cyclone: total q_{cross}','(c) Cyclone: divergent q_{cross}^{div}';'(d) Anticyclone: T'' with velocity anomaly','(e) Anticyclone: total q_{cross}','(f) Anticyclone: divergent q_{cross}^{div}'};
labels={'Temperature anomaly (^\circC)','Total cross-slope heat transport (MW m^{-1})','Divergent cross-slope heat transport (MW m^{-1})'};
ax=gobjects(2,3);
for i=1:2
 for j=1:3
  ax(i,j)=nexttile; contourf(X,Y,F{i,j},32,'LineStyle','none'); hold on;
  contour(X,Y,C{i,j},[5 10 25 50 100],'k-','LineWidth',0.28);
  plot([-3 3],[0 0],'k-','LineWidth',0.45); plot([0 0],[-3 3],'k-','LineWidth',0.45);
  if j==1, quiver(Xq,Yq,U{i},V{i},1.6,'k','LineWidth',0.7,'MaxHeadSize',1.8); end
  axis equal tight; xlim([min(x) max(x)]); ylim([min(y) max(y)]);
  caxis([-clim(j) clim(j)]); colormap(ax(i,j),balance_cmap);
  set(ax(i,j),'FontName','Times New Roman','FontSize',16,'LineWidth',0.8);
  xlabel('along-slope x/R'); ylabel('cross-slope y/R'); title(titles{i,j},'FontWeight','bold','FontSize',17);
 end
end
for j=1:3
 cb=colorbar(ax(2,j),'southoutside'); cb.Label.String=labels{j}; cb.FontName='Times New Roman'; cb.FontSize=14;
end
set(fig,'PaperPositionMode','auto');
print(fig,fullfile(here,'Figure02.png'),'-dpng','-r300');
