clc
clear
close all

theta = -360:1:360;

IVO = -20;%Intake Valve Opens (20 deg before TDC)
IVC = 180+50;%Intake Valve Closes (50 deg after BDC)
EVO = -180-50;%Exhaust Valve Opens (50 deg before BDC)
EVC = 20;%Exhaust Valve Closes (20 deg after TDC)

L_max = 10;%Lift max e valve
L_in = zeros(size(theta));
L_ex = zeros(size(theta));

%Sinus function approximation baraye valve lift
for i = 1:length(theta)
    %intake lift
    if theta(i) >= IVO && theta(i) <= IVC
        L_in(i) = L_max*sin(pi*(theta(i)-IVO)/(IVC-IVO));
    end
    %exhaust lift
    if theta(i) >= EVO && theta(i) <= EVC
        L_ex(i) = L_max*sin(pi*(theta(i)-EVO)/(EVC-EVO));
    end
end

figure
plot(theta,L_in,'b','LineWidth',2);
hold on
grid on
plot(theta,L_ex,'g','LineWidth',2);
xline(0,'k--','TDC');
xline(-180,'k--','BDC')
xline(180,'k--','BDC')
title('Intake and Exhaust Valve Lift Profiles')
xlabel('Crank Angle (degrees)')
ylabel('Valve Lift (mm)')
legend('Intake Valve','Exhaust Valve','Location','best')
xlim([-360 360])
%Parsa Shahrestani_40226059_Part4.1