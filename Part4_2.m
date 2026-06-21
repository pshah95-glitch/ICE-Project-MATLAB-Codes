clc
clear
close all

k = 1.4;
R = 287;
Tu = 300;
Pt = 105;
Pt = Pt*1000;
Cd_At = 0.001;

Pu_kPa = 105:1:300;       
Pu = Pu_kPa*1000;

r_c = (2/(k+1))^(k/(k-1));%Critical pressure ratio
Pu_crit = Pt/r_c;%Transition pressure(~198.7 kPa)

Vt = zeros(size(Pu));
m_dot = zeros(size(Pu));

for i = 1:length(Pu)
    PR = Pt/Pu(i);
    
    if PR>r_c
        %Subsonic
        Vt(i) = sqrt(2*k/(k-1)*R*Tu*(1-PR^((k-1)/k)));
        m_dot(i) = Cd_At*Pu(i)/sqrt(R*Tu)*PR^(1/k)* ...
                   sqrt(2*k/(k-1)*(1-PR^((k-1)/k)));
    else
        %Sonic(Choked)
        Tt_sonic = Tu*(2/(k+1)); 
        Vt(i) = sqrt(k*R*Tt_sonic);
        m_dot(i) = Cd_At*Pu(i)/sqrt(R*Tu) * ...
                   sqrt(k*(2/(k+1))^((k+1)/(k-1)));
    end
end

figure

%Throat velocity
subplot(2,1,1)
plot(Pu_kPa,Vt)
hold on
xline(Pu_crit/1000,'--');
title('Throat Velocity vs Upstream Pressure')
xlabel('Upstream Pressure (kPa)')
ylabel('Velocity (m/s)')
text(140,200,'Subsonic')
text(240,200,'Sonic')
grid on

%Mass flow rate
subplot(2,1,2)
plot(Pu_kPa, m_dot)
hold on
xline(Pu_crit/1000,'--');
title('Mass Flow Rate vs Upstream Pressure')
xlabel('Upstream Pressure (kPa)')
ylabel('Mass Flow Rate (kg/s)')
text(140,max(m_dot)*0.3,'Subsonic')
text(240,max(m_dot)*0.6,'Sonic')
grid on
%Parsa Shahrestani_40226059_Part4.2