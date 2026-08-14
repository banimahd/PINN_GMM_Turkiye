function plotData(ax, Outputs_ASB14, Outputs_KAAH15)
clc
% Simple data to plot
x = [0.03 0.05 0.075 0.1 0.15 0.2 0.25 0.3 0.4 0.5 0.75 1 1.5 2 2.5 3 3.5 4];
y_ASB14  = Outputs_ASB14(3:20);
y_KAAH15 = Outputs_KAAH15(3:20);
% Clear previous plot and draw new one
cla(ax);
loglog(ax, x, y_ASB14,  'b-',x, y_KAAH15, 'r-', 'LineWidth', 2)

legend(ax,'PINN_{ASB14}','PINN_{KAAH15}')
legend(ax,'boxoff')
legend(ax,'Location','best'	)

xlabel(ax, '\it\bf{T} \rm(s)','FontSize',24);
ylabel(ax, '\it\bf{PSa} \rm(cm/s^2)','FontSize',24);


ax.YTick = [0.00001 0.0001 0.001 0.01 0.1 1 10 100 1000 10000];
ax.XTick = [0.03 0.1 1 4 ];
ax.XLim = [0.03 4];
%     ax.YLim = [min([y_ASB14;y_KAAH15]) max([y_ASB14;y_KAAH15])];

if  max([y_ASB14;y_KAAH15])>0 && max([y_ASB14;y_KAAH15])<=1
    MAX_YLIM = 1;
elseif max([y_ASB14;y_KAAH15])>1 && max([y_ASB14;y_KAAH15])<=10
    MAX_YLIM = 10;
elseif max([y_ASB14;y_KAAH15])>10 && max([y_ASB14;y_KAAH15])<100
    MAX_YLIM = 100;
elseif max([y_ASB14;y_KAAH15])>100 && max([y_ASB14;y_KAAH15])<1000
    MAX_YLIM = 1000;
elseif max([y_ASB14;y_KAAH15])>1000 && max([y_ASB14;y_KAAH15])<10000
    MAX_YLIM = 10000;
end

if  min([y_ASB14;y_KAAH15])>0.00001 && min([y_ASB14;y_KAAH15])<=0.0001
    MIN_YLIM = 0.00001;
elseif  min([y_ASB14;y_KAAH15])>0.0001 && min([y_ASB14;y_KAAH15])<=0.001
    MIN_YLIM = 0.0001;
elseif  min([y_ASB14;y_KAAH15])>0.001 && min([y_ASB14;y_KAAH15])<=0.01
    MIN_YLIM = 0.001;
elseif min([y_ASB14;y_KAAH15])>0.01 && min([y_ASB14;y_KAAH15])<=0.1
    MIN_YLIM = 0.01;
elseif min([y_ASB14;y_KAAH15])>0.1 && min([y_ASB14;y_KAAH15])<1
    MIN_YLIM = 0.1;
elseif min([y_ASB14;y_KAAH15])>1 && min([y_ASB14;y_KAAH15])<10
    MIN_YLIM = 1;
elseif min([y_ASB14;y_KAAH15])>10 && min([y_ASB14;y_KAAH15])<100
    MIN_YLIM = 10;
elseif min([y_ASB14;y_KAAH15])>100 && min([y_ASB14;y_KAAH15])<1000
    MIN_YLIM = 100;
elseif min([y_ASB14;y_KAAH15])>1000 && min([y_ASB14;y_KAAH15])<10000
    MIN_YLIM = 1000;
end

ax.YLim = [MIN_YLIM MAX_YLIM];
ax.XLimMode = 'manual';
ax.FontName='Times';
ax.FontSize=24;
ax.FontWeight='bold';
ax.Box = 'on';
grid(ax, 'on');


end
