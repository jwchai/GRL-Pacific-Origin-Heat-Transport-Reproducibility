%% Figure S4 — T–S diagrams, from prepared observations and model data.
% December 2025 selection recovered from history; final workspace not retained.
% No external toolboxes, raw files, calculations or filtering needed.
clear; close all; clc;
here=fileparts(mfilename('fullpath'));
load(fullfile(here,'FigureS04_data.mat'));
fig=figure('Color','w','Position',[80 80 1300 560]);
positions=[.055 .085 .435 .875; .55 .085 .435 .875];
blue=[.14 .34 .98];
for k=1:2
 ax=axes('Parent',fig,'Position',positions(k,:)); hold(ax,'on');
 if k==1
  hB=scatter(ax,SB,TB,10,'r','filled');
  hA=scatter(ax,SA,TA,10,'k','filled');
 else
  hB=scatter(ax,model_B_S,model_B_T,10,'r','filled');
  hA=scatter(ax,model_A_S,model_A_T,10,'k','filled');
 end
 xlabel(ax,'Salinity'); ylabel(ax,'Temperature (°C)'); grid(ax,'on'); box(ax,'on');
 title(ax,'T–S comparison (WOD CTD, 0–300 m)','FontWeight','normal');
 xlim(ax,[21 40]); ylim(ax,[-5 12]);
 set(ax,'XTick',22:2:40,'YTick',-4:2:12,'FontSize',11,'Layer','top');
 [C,h]=contour(ax,Sg,Tg,sig0,12:1:35,'k','LineWidth',.5);
 clabel(C,h,'FontSize',8,'Color','k');
 % Water-mass annotations copied in plot coordinates from submitted layout.
 rectangle(ax,'Position',[29.9 .15 3.65 11.85],'EdgeColor',blue,'LineWidth',2.5);
 rectangle(ax,'Position',[31 -2 3.65 2.15],'EdgeColor',blue,'LineWidth',2.5);
 rectangle(ax,'Position',[33.55 -1.15 1.55 10.7],'EdgeColor',blue,'LineWidth',2.5);
 text(ax,31.7,4.5,'BSW','Color',blue,'FontWeight','bold','FontSize',15,'HorizontalAlignment','center');
 text(ax,32.3,-.92,'WW','Color',blue,'FontWeight','bold','FontSize',15,'HorizontalAlignment','center');
 text(ax,34.33,4.5,'AW','Color',blue,'FontWeight','bold','FontSize',15,'HorizontalAlignment','center');
 text(ax,27.0,2.05,'MW','Color',blue,'FontWeight','bold','FontSize',15,'HorizontalAlignment','center');
 text(ax,21.5,11.55,sprintf('(%c)',char('a'+k-1)),'VerticalAlignment','top','FontWeight','bold','FontSize',16);
 if k==1
  legend(ax,[hA hB],'Chukchi Sea','Bering Strait box','Location','east','FontSize',10);
 else
  legend(ax,[hA hB],'Chukchi Sea','Bering Strait box','Location','southwest','FontSize',10);
 end
end
exportgraphics(fig,fullfile(here,'FigureS04.png'),'Resolution',300);
