% Callback functions
function Call_Back_plot(Mw, VS30, RJB, FM, ax, Params_ASB14, Params_KAAH15, fig)
    format long g
        % predict net
    Inputs = [FM;Mw;RJB;VS30];

%ASB14
Pre_Output_ASB14=zeros(20,1);
for i=1:10
    Pre_Output_ASB14_0  = model(Params_ASB14{i},dlarray(Inputs ,'CB'));
    Pre_Output_ASB14_0  = double(gather(extractdata(Pre_Output_ASB14_0)));
    Pre_Output_ASB14    = Pre_Output_ASB14+Pre_Output_ASB14_0/10;
end
    PGA_ASB14       = round(exp(Pre_Output_ASB14(1))*986,2);
    PGV_ASB14       = round(exp(Pre_Output_ASB14(2)),2);
% plot ASB14
% plotData(ax,exp(Pre_Output_ASB14)*986)
uieditfield(fig, 'numeric', 'Position', [380 465 60 20],'Value',PGA_ASB14,'FontSize',14);
uieditfield(fig, 'numeric', 'Position', [380 440 60 20], 'Value', PGV_ASB14,'FontSize',14);

%ASB14
Pre_Output_KAAH15 = zeros(20,1);
for i=1:10
    Pre_Output_AKAAH15_0  = model(Params_KAAH15{i},dlarray(Inputs ,'CB'));
    Pre_Output_AKAAH15_0  = double(gather(extractdata(Pre_Output_AKAAH15_0)));
    Pre_Output_KAAH15     = Pre_Output_KAAH15 + Pre_Output_AKAAH15_0/10;
end
    PGA_KAAH15       = round(exp(Pre_Output_KAAH15(1))*986,2);
    PGV_KAAH15       = round(exp(Pre_Output_KAAH15(2)),2);
% plot ASB14
uieditfield(fig, 'numeric', 'Position', [580 465 60 20],'Value',PGA_KAAH15,'FontSize',14);
uieditfield(fig, 'numeric', 'Position', [580 440 60 20], 'Value', PGV_KAAH15,'FontSize',14);

plotData(ax,exp(Pre_Output_ASB14)*986,exp(Pre_Output_KAAH15)*986)


end
