clc 
clear
close all
P1 = 100;
T1 = 300;
k = 1.4;
R = 0.287;
Cv = 0.718;
Cp = 1.005;
r = 14.57; 
re = 17;%Expansion ratio(Atkinson)
qin = 1455.6;

%Nghte 1 va 2( baraye Otto va Atkinson yeksan ast)
v1 = R*T1/P1;
v2 = v1/r;
T2 = T1*(r^(k-1));
P2 = P1*(r^k);

%Nghte 3( baraye Otto va Atkinson yeksan ast)
T3 = T2+(qin/Cv);
P3 = P2*(T3/T2);
v3 = v2;

%Noghte 4(Atkinson Expansion)
v4_atk = v3*re;
T4_atk = T3*((1/re)^(k-1));
P4_atk = P3*((v3/v4_atk)^k);

%Noghte 4(Otto Expansion)
v4_otto = v1;
P4_otto = P3*((v3/v4_otto)^k);

figure
hold on

%1-2
v_comp = linspace(v2,v1,100);
P_comp = P1*(v1./v_comp).^k;
plot(v_comp,P_comp,'k','LineWidth',2)

%2-3
plot([v2,v3],[P2,P3],'r','LineWidth',2)
%3-4
v_exp_atk = linspace(v3,v4_atk,100);
P_exp_atk = P3*(v3./v_exp_atk).^k;
plot(v_exp_atk,P_exp_atk,'b','LineWidth',2)

%4-1
plot([v4_atk,v1],[P4_atk,P1],'b--','LineWidth',2)

%Otto Expansion(baraye moghayese)
v_exp_otto = linspace(v3,v4_otto,100);
P_exp_otto = P3*(v3./v_exp_otto).^k;
plot(v_exp_otto,P_exp_otto,'r--','LineWidth',1.5)
plot([v4_otto,v1],[P4_otto,P1],'r--','LineWidth',1.5)

xlabel('Specific Volume (m^3/kg)')
ylabel('Pressure (kPa)')
title('P-v Diagram: Atkinson Cycle vs Otto Cycle')
legend('Compression','Heat Addition','Atkinson Expansion','Atkinson Rejection','Otto Cycle Limit')
grid on
hold off
%Parsa Shahrestani_40226059_Part2.2