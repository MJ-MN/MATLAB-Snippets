close all
clear
clc
Fs = 44100;
t = 0:1/Fs:5;
f = [12000; 13000; 14000; 15000; 17000];
x = 0.5*cos(2*pi*f*t);
audiowrite('12000.wav', x(1, :), Fs);
audiowrite('13000.wav', x(2, :), Fs);
audiowrite('14000.wav', x(3, :), Fs);
audiowrite('15000.wav', x(4, :), Fs);
audiowrite('17000.wav', x(5, :), Fs);