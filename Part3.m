clc
clear
close all

V_d = 0.002997;
eta_v = 0.9;
rho_air = 1.18;
N_target = 5600;

m_dot_air = (eta_v * rho_air * V_d * N_target) / 120;

i_g = [3.827, 2.360, 1.685, 1.312, 1.000, 0.793]; % Gear ratios 1 to 6
i_d = 3.266;
r_w = 0.318;

N = linspace(1000, 6800, 100);%RPM range(Az idle ta redline)
V = zeros(length(i_g), length(N));

figure
hold on
colors = {'b', 'r', 'g', 'm', 'c', 'k'};

for gear = 1:length(i_g)
    V(gear, :) = (0.377 * r_w .* N) ./ (i_g(gear) * i_d);
    
    plot(V(gear,:),N,'Color',colors{gear},'LineWidth',2)
   
    text(V(gear,end),N(end)+100,['Gear ',num2str(gear)],'HorizontalAlignment','center')
end

xlabel('Vehicle Speed (km/h)')
ylabel('Engine Speed (RPM)')
title('Traction Diagram: Vehicle Speed vs Engine RPM (Toyota 2JZ)')
grid on
hold off
%Parsa Shahrestani_40226059_Part3