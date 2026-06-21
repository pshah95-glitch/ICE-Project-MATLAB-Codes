clc
clear
close all

A = 1.8e14;         
Ea_Ru = 38370;      

%T_peak[K]==>(Otto,Atkinson,Dual,Diesel)
T_peak = [2907.2,2907.2,2495.2,2324.3];
Cycles = {'Otto','Atkinson','Dual','Diesel'};

NOx_rate = A.*exp(-Ea_Ru./T_peak);

figure
bar(NOx_rate)
ylabel('NOx Formation Rate')
title('NOx Emissions Comparison')
grid on
%Parsa Shahrestani_40226059_Part5