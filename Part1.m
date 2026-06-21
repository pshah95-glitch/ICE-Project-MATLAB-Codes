%Dual Cycle Analysis
clc
clear
close all

P1 = 100;
T1 = 300;
rp = 1.7;
k = 1.4;
R = 0.287;
Cv = 0.718;

r = 14.57;
beta = 1+0.05*(r-1);

%P-v

%Noghte 1
v1 = R*T1/P1;
%Noghte 2(Isentropic Compression)
v2 = v1/r;
P2 = P1*(r^k);
T2 = T1*(r^(k-1));
%Noghte 3(Constant Volume Heat Addition)
v3 = v2;
P3 = P2*rp;
T3 = T2*rp;
%Noghte 4(Constant Pressure Heat Addition)
P4 = P3;
v4 = v3*beta;
T4 = T3*beta;
%Noghte 5(Isentropic Expansion)
v5 = v1;
P5 = P4*((v4/v5)^k);
T5 = T4*((v4/v5)^(k-1));

%1-2
V_12 = linspace(v2,v1,100);
P_12 = P1.*(v1./V_12).^k;
%3-4(Constant P)
V_34 = linspace(v3,v4,100);
P_34 = P3*ones(1,100);
%4-5
V_45 = linspace(v4,v5,100);
P_45 = P4.*(v4./V_45).^k;

figure
hold on
plot(V_12,P_12,'b','LineWidth',2)%1-2
plot([v2,v3],[P2,P3],'r','LineWidth',2)%2-3
plot(V_34,P_34,'g','LineWidth',2)%3-4
plot(V_45,P_45,'m','LineWidth',2)%4-5
plot([v5,v1],[P5,P1],'k','LineWidth',2)%5-1

text(v1,P1,' 1','FontSize',12)
text(v2,P2,' 2','FontSize',12)
text(v3,P3,' 3','FontSize',12,'VerticalAlignment','top')
text(v4,P4,' 4','FontSize',12)
text(v5,P5,' 5','FontSize',12,'VerticalAlignment','bottom')

xlabel('Specific Volume (m^3/kg)')
ylabel('Pressure (kPa)')
title('P-v Diagram of Dual Cycle')
grid on

%T-s

Cp = k*Cv;
%Enthropy marjaa
s1 = 0;
%Noghte 2(Isentropic)
s2 = s1;
%Noghte 3(Constant Volume)
s3 = s2+Cv*log(T3/T2);
%Noghte 4(Constant Pressure)
s4 = s3+Cp*log(T4/T3);
%Noghte 5(Isentropic)
s5 = s4;

%2-3(Constant V)
T_23 = linspace(T2,T3,100);
s_23 = s2+Cv.*log(T_23./T2);
%3-4(Constant P)
T_34 = linspace(T3,T4,100);
s_34 = s3+Cp.*log(T_34./T3);
%5-1(Constant V)
T_51 = linspace(T5,T1,100);
s_51 = s5+Cv.*log(T_51./T5);

figure
hold on
plot([s1,s2],[T1,T2],'b','LineWidth',2)%1-2(Isentropic)
plot(s_23,T_23,'r','LineWidth',2)%2-3(Constant V)
plot(s_34,T_34,'g','LineWidth',2)%3-4(Constant P)
plot([s4,s5],[T4,T5],'m','LineWidth',2)%4-5(Isentropic)
plot(s_51,T_51,'k','LineWidth',2)%5-1(Constant V)

text(s1,T1,' 1','FontSize',12,'VerticalAlignment','top')
text(s2,T2,' 2','FontSize',12,'VerticalAlignment','top')
text(s3,T3,' 3','FontSize',12,'VerticalAlignment','top')
text(s4,T4,' 4','FontSize',12,'VerticalAlignment','top')
text(s5,T5,' 5','FontSize',12)

xlabel('Entropy (kJ/kg.K)')
ylabel('Temperature (K)')
title('T-s Diagram of Dual Cycle')
grid on
hold off
%Parsa Shahrestani_40226059_Part1