close all
clear
clc
P0 = 0.95;
Q0 = 0.05;
V1 = 1.2;
V2 = 1;
y11 = 1i*1.296;
y22 = 1i*0.92;
y12 = -1i*0.72;
for i = 1:10
    P2 = real(conj(V2)*(V1*y12+V2*y22));
    Q2 = -imag(conj(V2)*(V1*y12+V2*y22));
    dP = P0-P2;
    dQ = Q0-Q2;
    J1 = -abs(V2)*cos(angle(V2))*abs(y12);
    J2 = 0;
    J3 = abs(V2)*abs(y12)*sin(angle(V2));
    J4 = 2*abs(y22)*abs(V2);
    V_2 = [J1, J2; J3, J4]\[dP; dQ];
    V2 = (V_2(2)+abs(V2))*exp(1i*(V_2(1)+angle(V2)));
end