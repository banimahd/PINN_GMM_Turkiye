% Callback functions
function [Output_ASB14, Output_KAAH15] = Call_Back_Excel(Mw, VS30, RJB, FM, Params_ASB14, Params_KAAH15)
    format long g
    
    Inputs = [FM;Mw;RJB;VS30];
    
    %% ASB14
    Pre_Output_ASB14=zeros(20,1);
    for i=1:10
        Pre_Output_ASB14_0  = model(Params_ASB14{i},dlarray(Inputs ,'CB'));
        Pre_Output_ASB14_0  = double(gather(extractdata(Pre_Output_ASB14_0)));
        Pre_Output_ASB14    = Pre_Output_ASB14+Pre_Output_ASB14_0/10;
    end
    
    PGA_ASB14         = round(exp(Pre_Output_ASB14(1))*986,2);
    PGV_ASB14         = round(exp(Pre_Output_ASB14(2)),2);
    PSa_003_ASB14  = round(exp(Pre_Output_ASB14(3))*986,2);
    PSa_005_ASB14  = round(exp(Pre_Output_ASB14(4))*986,2);
    PSa_0075_ASB14 = round(exp(Pre_Output_ASB14(5))*986,2);
    PSa_01_ASB14   = round(exp(Pre_Output_ASB14(6))*986,2);
    PSa_015_ASB14  = round(exp(Pre_Output_ASB14(7))*986,2);
    PSa_02_ASB14   = round(exp(Pre_Output_ASB14(8))*986,2);
    PSa_025_ASB14  = round(exp(Pre_Output_ASB14(9))*986,2);
    PSa_03_ASB14   = round(exp(Pre_Output_ASB14(10))*986,2);
    PSa_04_ASB14   = round(exp(Pre_Output_ASB14(11))*986,2);
    PSa_05_ASB14   = round(exp(Pre_Output_ASB14(12))*986,2);
    PSa_075_ASB14  = round(exp(Pre_Output_ASB14(13))*986,2);
    PSa_10_ASB14   = round(exp(Pre_Output_ASB14(14))*986,2);
    PSa_15_ASB14   = round(exp(Pre_Output_ASB14(15))*986,2);
    PSa_20_ASB14   = round(exp(Pre_Output_ASB14(16))*986,2);
    PSa_25_ASB14   = round(exp(Pre_Output_ASB14(17))*986,2);
    PSa_30_ASB14   = round(exp(Pre_Output_ASB14(18))*986,2);
    PSa_35_ASB14   = round(exp(Pre_Output_ASB14(19))*986,2);
    PSa_40_ASB14   = round(exp(Pre_Output_ASB14(20))*986,2);
    
    Output_ASB14 = [PGA_ASB14;PGV_ASB14;PSa_003_ASB14;PSa_005_ASB14;PSa_0075_ASB14;PSa_01_ASB14;...
        PSa_015_ASB14;PSa_02_ASB14;PSa_025_ASB14;PSa_03_ASB14;PSa_04_ASB14;PSa_05_ASB14;PSa_075_ASB14;PSa_10_ASB14;
        PSa_15_ASB14;PSa_20_ASB14;PSa_25_ASB14;PSa_30_ASB14;PSa_35_ASB14;PSa_40_ASB14];
    
    %% KAAH15
    Pre_Output_KAAH15=zeros(20,1);
    for i=1:10
        Pre_Output_KAAH15_0  = model(Params_KAAH15{i},dlarray(Inputs ,'CB'));
        Pre_Output_KAAH15_0  = double(gather(extractdata(Pre_Output_KAAH15_0)));
        Pre_Output_KAAH15    = Pre_Output_KAAH15+Pre_Output_KAAH15_0/10;
    end
    
    PGA_KAAH15         = round(exp(Pre_Output_KAAH15(1))*986,2);
    PGV_KAAH15         = round(exp(Pre_Output_KAAH15(2)),2);
    PSa_003_KAAH15  = round(exp(Pre_Output_KAAH15(3))*986,2);
    PSa_005_KAAH15  = round(exp(Pre_Output_KAAH15(4))*986,2);
    PSa_0075_KAAH15 = round(exp(Pre_Output_KAAH15(5))*986,2);
    PSa_01_KAAH15   = round(exp(Pre_Output_KAAH15(6))*986,2);
    PSa_015_KAAH15  = round(exp(Pre_Output_KAAH15(7))*986,2);
    PSa_02_KAAH15   = round(exp(Pre_Output_KAAH15(8))*986,2);
    PSa_025_KAAH15  = round(exp(Pre_Output_KAAH15(9))*986,2);
    PSa_03_KAAH15   = round(exp(Pre_Output_KAAH15(10))*986,2);
    PSa_04_KAAH15   = round(exp(Pre_Output_KAAH15(11))*986,2);
    PSa_05_KAAH15   = round(exp(Pre_Output_KAAH15(12))*986,2);
    PSa_075_KAAH15  = round(exp(Pre_Output_KAAH15(13))*986,2);
    PSa_10_KAAH15   = round(exp(Pre_Output_KAAH15(14))*986,2);
    PSa_15_KAAH15   = round(exp(Pre_Output_KAAH15(15))*986,2);
    PSa_20_KAAH15   = round(exp(Pre_Output_KAAH15(16))*986,2);
    PSa_25_KAAH15   = round(exp(Pre_Output_KAAH15(17))*986,2);
    PSa_30_KAAH15   = round(exp(Pre_Output_KAAH15(18))*986,2);
    PSa_35_KAAH15   = round(exp(Pre_Output_KAAH15(19))*986,2);
    PSa_40_KAAH15   = round(exp(Pre_Output_KAAH15(20))*986,2);
    
    Output_KAAH15 = [PGA_KAAH15;PGV_KAAH15;PSa_003_KAAH15;PSa_005_KAAH15;PSa_0075_KAAH15;PSa_01_KAAH15;...
        PSa_015_KAAH15;PSa_02_KAAH15;PSa_025_KAAH15;PSa_03_KAAH15;PSa_04_KAAH15;PSa_05_KAAH15;PSa_075_KAAH15;PSa_10_KAAH15;
        PSa_15_KAAH15;PSa_20_KAAH15;PSa_25_KAAH15;PSa_30_KAAH15;PSa_35_KAAH15;PSa_40_KAAH15];

end

