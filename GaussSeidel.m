close all
clear
clc
V1 = 1.2;
V3 = 1;
y11 = -1i/1.196; %#ok
y22 = -1i/0.72;
y33 = -1i/0.3;
y12 = 1i/0.62;
y23 = 1i/0.1;
for i = 1:50
    V2 = 1/y22*(-y12*V1-y23*V3);
    V3 = 1/y33*((0.95-1i*0.05)/conj(V3)-y23*V2);
end
%%
close all
clear
clc
V1 = 1.2;
V2 = 1;
y11 = -1i/1.296;
y22 = -1i/0.92;
y12 = 1i/0.72;
for i = 1:100
    V2 = 1/y22*((0.95-1i*0.05)/conj(V2)-y12*V1);
end
%%
close all
clear
clc
V2 = 1;
V3 = 1;
V1 = 1;
y11 = -1i*18.8671;
y22 = -1i*18.8671;
y33 = -1i*2.857;
y12 = 1i*16;
y13 = 0;
y23 = 1i*2.857;
Psch1 = 0.8;
Qsch1 = 0.6;
Psch2 = 0;
Qsch2 = 0;
for i = 1:50
    V2 = 1/y22*((Psch2-1i*Qsch2)/conj(V2)-y12*V1-y23*V3);
    V2 = 1*exp(1i*angle(V2));
    %Qsch1 = -imag(conj(V1)*(y11*V1+y12*V2+y13*V3));
    V1 = 1/y11*((Psch1-1i*Qsch1)/conj(V1)-y12*V2-y13*V3);
    %V1 = 1*exp(1i*angle(V1));
end