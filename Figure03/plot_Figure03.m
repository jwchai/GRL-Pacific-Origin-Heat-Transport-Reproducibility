%% Plot only; all scientific quantities are prepared in the adjacent data file.
clear; close all; clc;
here=fileparts(mfilename('fullpath'));
load(fullfile(here,'Figure03_data.mat'));
polarity_order=["anticyclone","cyclone"];
group_names=["All","Cyclone","Anticyclone"];
a_x={a_x_anti,a_x_cyc}; a_y={a_y_anti,a_y_cyc}; a_line={a_line_anti,a_line_cyc};
c_x={c_x_anti,c_x_cyc}; c_y={c_y_anti,c_y_cyc}; c_line={c_line_anti,c_line_cyc};
%% Figure style
color_cyc = [39 91 190] ./ 255;
color_anti = [210 67 45] ./ 255;
light_cyc = 0.55 .* color_cyc + 0.45 .* [1 1 1];
light_anti = 0.55 .* color_anti + 0.45 .* [1 1 1];
gray = [0.45 0.45 0.45]; gray_light = [0.82 0.82 0.82];
fig = figure('Color','w','Position',[60 50 1000 600]);
tiledlayout(fig,2,2,'TileSpacing','compact','Padding','compact');

% (a) Absolute transport
ax1 = nexttile; hold(ax1,'on');
for ip = 1:2
    pol = polarity_order(ip);
    if pol == "cyclone"; cc=color_cyc; lc=light_cyc; label='Cyclone';
    else; cc=color_anti; lc=light_anti; label='Anticyclone'; end
    scatter(ax1,a_x{ip},a_y{ip},8, ...
        'MarkerFaceColor',lc,'MarkerEdgeColor','none','MarkerFaceAlpha',0.28, ...
        'DisplayName',label);
    P = a_line{ip};
    plot(ax1,P(:,1),P(:,2),'-','Color',cc, ...
        'LineWidth',2.4,'DisplayName',[label ' median']);
    plot(ax1,P(:,1),P(:,3),'--','Color',cc, ...
        'LineWidth',0.9,'HandleVisibility','off');
    plot(ax1,P(:,1),P(:,4),'--','Color',cc, ...
        'LineWidth',0.9,'HandleVisibility','off');
end
set(ax1,'XScale','log','YScale','log');
xlim(ax1,x_limits); ylim(ax1,[1e-4 35]);
xlabel(ax1,'|C_{BT}| (W m^{-2})'); ylabel(ax1,'Mean absolute heat transport (MW m^{-1})');
title(ax1, '(a) Absolute heat-transport strength', 'FontWeight', 'bold');
legend(ax1,'Location','northwest','Box','off','FontSize',9); grid(ax1,'on'); grid(ax1,'minor');

% (b) Hotspot occupancy
ax2 = nexttile; hold(ax2,'on'); xx=1:3; bw=0.34;
bar(ax2,xx-bw/2,strong_hit,bw,'FaceColor',color_cyc,'EdgeColor','none', ...
    'DisplayName','Strong top 10%');
bar(ax2,xx+bw/2,weak_hit,bw,'FaceColor',gray_light,'EdgeColor','none', ...
    'DisplayName','Weak bottom 10%');
for ig=1:3
    text(ax2,xx(ig),max(strong_hit(ig),weak_hit(ig))+4, ...
        sprintf('\\Delta = %.0f%%',delta_hit(ig)),'HorizontalAlignment','center','FontWeight','bold');
end
set(ax2,'XTick',xx,'XTickLabel',cellstr(group_names)); ylim(ax2,[0 100]);
ylabel(ax2, '|C_{BT}| hotspot occur rate (%)');
title(ax2, '(b) |C_{BT}| hotspot occupancy', 'FontWeight', 'bold');
legend(ax2,'Location','southoutside','Box','off','FontSize',9,'NumColumns',2); grid(ax2,'on');

% (c) Signed transport using the complete original method
ax3 = nexttile; hold(ax3,'on');
for ip = 1:2
    pol=polarity_order(ip);
    if pol=="cyclone"; cc=color_cyc; lc=light_cyc; label='Cyclone';
    else; cc=color_anti; lc=light_anti; label='Anticyclone'; end
    scatter(ax3,c_x{ip},c_y{ip},8, ...
        'MarkerFaceColor',lc,'MarkerEdgeColor','none','MarkerFaceAlpha',0.28,'DisplayName',label);
    P=c_line{ip};
    plot(ax3,P(:,1),P(:,2),'-','Color',cc, ...
        'LineWidth',2.4,'DisplayName',[label ' mean']);
    plot(ax3,P(:,1),P(:,3),'--','Color',cc,'LineWidth',0.9,'HandleVisibility','off');
    plot(ax3,P(:,1),P(:,4),'--','Color',cc,'LineWidth',0.9,'HandleVisibility','off');
end
yline(ax3,0,'-','Color',gray,'LineWidth',0.8,'HandleVisibility','off');
set(ax3,'XScale','log'); xlim(ax3,x_limits);

ylim(ax3,[-y_lim_signed y_lim_signed]); xlabel(ax3,'|C_{BT}| (W m^{-2})');
ylabel(ax3,'Signed mean heat transport (MW m^{-1})');
title(ax3, '(c) Signed heat transport', 'FontWeight', 'bold');
legend(ax3,'Location','northwest','Box','off','FontSize',9); grid(ax3,'on'); grid(ax3,'minor');

% (d) Positive-distance distribution
ax4=nexttile; hold(ax4,'on');
% patch(ax4,[0 300 300 0],[0 0 ymax ymax],[1.00 0.96 0.94], ...
%     'EdgeColor','none','HandleVisibility','off');
fill(ax4,[x_grid;flipud(x_grid)],[zeros(size(x_grid));flipud(f_cyc(:))], ...
    color_cyc,'FaceAlpha',0.16,'EdgeColor','none','HandleVisibility','off');
fill(ax4,[x_grid;flipud(x_grid)],[zeros(size(x_grid));flipud(f_anti(:))], ...
    color_anti,'FaceAlpha',0.16,'EdgeColor','none','HandleVisibility','off');
plot(ax4,x_grid,f_cyc,'-','Color',color_cyc,'LineWidth',2.3, ...
    'DisplayName',sprintf('Cyclone'));
plot(ax4,x_grid,f_anti,'-','Color',color_anti,'LineWidth',2.3, ...
    'DisplayName',sprintf('Anticyclone'));
xline(ax4,med_cyc,'-','Color',color_cyc,'LineWidth',1.1,'HandleVisibility','off');
xline(ax4,med_anti,'-','Color',color_anti,'LineWidth',1.1,'HandleVisibility','off');
text(ax4,med_cyc-1,ymax*0.88,sprintf('median %.0f km',med_cyc), ...
    'Color',color_cyc,'HorizontalAlignment','right');
text(ax4,med_anti+8,ymax*0.73,sprintf('median %.0f km',med_anti), ...
    'Color',color_anti,'HorizontalAlignment','left');
% text(ax4,285,ymax*0.08,'basin side only','Color',gray, ...
%     'HorizontalAlignment','right','VerticalAlignment','bottom');
xlim(ax4,[0 300]); ylim(ax4,[0 ymax]);
xlabel(ax4,'Positive median signed distance from mean-flow ridge (km)');
ylabel(ax4,'Probability density');
title(ax4, '(d) Strong heat-transport eddies relative to the mean-flow axis', ...
    'FontName', 'Arial','FontWeight', 'bold','FontName','Times New Roman');

legend(ax4,'Location','northeast','Box','off','FontSize',9); grid(ax4,'on');

%% Shared formatting and PNG-only export
axes_all=[ax1 ax2 ax3 ax4];
for ia=1:numel(axes_all)
    set(axes_all(ia),'Box','on','TickDir','out','LineWidth',0.9, ...
        'FontName','Times New Roman','FontSize',11,'Layer','top','GridAlpha',0.16);
end
set(findall(fig,'-property','FontName'),'FontName','Times New Roman');
out_png=fullfile(here,'Figure03.png');
exportgraphics(fig,out_png,'Resolution',350); close(fig);

