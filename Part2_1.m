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
qin = 1455.6;

v1 = R*T1/P1;
v2 = v1/r;

%Noghte 2
T2 = T1*(r^(k-1));
P2 = P1*(r^k);

%Charkhe Otto
%2-3(Constant Volume Heat Addition)
T3_otto = T2+(qin/Cv);
P3_otto = P2*(T3_otto/T2);
v3_otto = v2;

%3-4(Isentropic Expansion)
v4_otto = v1;
T4_otto = T3_otto/(r^(k-1));
P4_otto = P3_otto*((v3_otto/v4_otto)^k);

%Charkhe Diesel
%2-3(Constant Pressure Heat Addition)
P3_diesel = P2;
T3_diesel = T2+(qin/Cp);
v3_diesel = v2*(T3_diesel/T2);

%3-4(Isentropic Expansion)
v4_diesel = v1;
T4_diesel = T3_diesel*((v3_diesel/v4_diesel)^(k-1));
P4_diesel = P3_diesel*((v3_diesel/v4_diesel)^k);

%P-v baraye Otto va Diesel
figure
hold on

%1-2(Compression)_baraye ham Otto ham Diesel yeksan ast
v_comp = linspace(v2,v1,100);
P_comp = P1*(v1./v_comp).^k;
plot(v_comp,P_comp,'k','LineWidth',2)

%Charkhe Otto
plot([v2, v3_otto],[P2, P3_otto],'r','LineWidth',2)%2-3
v_exp_otto = linspace(v3_otto,v4_otto,100);
P_exp_otto = P3_otto*(v3_otto./v_exp_otto).^k;
plot(v_exp_otto,P_exp_otto,'r','LineWidth',2)%3-4
plot([v4_otto,v1],[P4_otto,P1],'r','LineWidth',2)%4-1

%Charkhe Diesel
plot([v2,v3_diesel],[P2,P3_diesel],'b','LineWidth',2);%2-3
v_exp_diesel = linspace(v3_diesel,v4_diesel,100);
P_exp_diesel = P3_diesel*(v3_diesel./v_exp_diesel).^k;
plot(v_exp_diesel,P_exp_diesel,'b','LineWidth',2)%3-4
plot([v4_diesel,v1],[P4_diesel,P1],'b','LineWidth',2)%4-1

xlabel('Specific Volume (m^3/kg)')
ylabel('Pressure (kPa)')
title('P-v Diagram Comparison: Otto vs Diesel')
legend('Compression (1-2)','Otto Cycle','','','Diesel Cycle','','')
grid on
hold off
%Parsa Shahrestani_40226059_Part2.1