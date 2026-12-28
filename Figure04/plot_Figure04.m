%% Plot only; all scientific quantities are prepared in the adjacent data file.
clear; close all; clc;
here=fileparts(mfilename('fullpath'));
data_file=fullfile(here,'Figure04_data.csv');
out_file=fullfile(here,'Figure04.png');
S=readtable(data_file);
x=S.month; labels=cellstr(string(S.month_name));

fig=figure('Color','w','Position',[90 80 1450 860]);
tl=tiledlayout(fig,3,1,'TileSpacing','compact','Padding','compact');

ax1=nexttile(tl,1); yyaxis left;
h1=plot(x,S.mean_per_eddy_1e6_W_m,'-o','Color',[0.85 0.1 0.05], ...
    'MarkerFaceColor',[0.85 0.1 0.05],'LineWidth',1.8);
ylabel('[10^6 W m^{-1}]'); ax1.YAxis(1).Color=[0.85 0.1 0.05];
yyaxis right;
h2=plot(x,S.regional_total_1e9_W_m,'--s','Color',[0.45 0.05 0.02], ...
    'MarkerFaceColor',[0.45 0.05 0.02],'LineWidth',1.8);
ylabel('[10^9 W m^{-1}]'); ax1.YAxis(2).Color=[0.45 0.05 0.02];
set(ax1,'XTick',x,'XTickLabel',labels); xlim([0.5 12.5]); grid on; box on;
title('(a) Mean per-eddy and regional total eddy heat transport','FontWeight','bold');
legend([h1 h2],{'Mean per-eddy |EHT|','Regional monthly total |EHT|'}, ...
    'Location','northwest','Box','off');

ax2=nexttile(tl,2); yyaxis left;
h1=bar(x,S.active_eddy_count,0.55,'FaceColor',[0.25 0.45 0.85],'EdgeColor','none');
ylabel('Active eddy count'); ax2.YAxis(1).Color=[0.25 0.45 0.85];
yyaxis right;
h2=plot(x,S.upper100m_temperature_degC,'-o','Color',[0.95 0.45 0.05], ...
    'MarkerFaceColor',[0.95 0.45 0.05],'LineWidth',1.8);
ylabel('temperature [^{\circ}C]'); ax2.YAxis(2).Color=[0.95 0.45 0.05];
set(ax2,'XTick',x,'XTickLabel',labels); xlim([0.5 12.5]); grid on; box on;
title('(b) Eddy activity and upper-100 m temperature','FontWeight','bold');
legend([h1 h2],{'Active eddy count','Upper-100 m temperature'}, ...
    'Location','northwest','Box','off');

ax3=nexttile(tl,3); yyaxis left;
h1=plot(x,S.active_eddy_abs_cbt_W_m2,'-o','Color',[0 0.45 0.1], ...
    'MarkerFaceColor',[0 0.65 0.1],'LineWidth',1.8);
ylabel('|C_{BT}| [W m^{-2}]'); ax3.YAxis(1).Color=[0 0.45 0.1];
yyaxis right;
h2=plot(x,S.mean_flow_shear_1e6_s_1,'--s','Color',[0 0.25 0], ...
    'MarkerFaceColor',[0 0.25 0],'LineWidth',1.8);
ylabel('[10^{-6} s^{-1}]'); ax3.YAxis(2).Color=[0 0.25 0];
set(ax3,'XTick',x,'XTickLabel',labels); xlim([0.5 12.5]); xlabel('Month');
grid on; box on; title('(c) Mean-flow coupling index for active eddies','FontWeight','bold');
legend([h1 h2],{'Active-eddy |C_{BT}|','Mean-flow shear'}, ...
    'Location','northwest','Box','off');

for ax=[ax1 ax2 ax3]
    set(ax,'FontSize',20,'LineWidth',1.2,'FontName','Times New Roman');
end
exportgraphics(fig,out_file,'Resolution',300); close(fig);
fprintf('Read %s\nWrote %s\n',data_file,out_file);
