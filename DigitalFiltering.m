close all
clear
clc
[signal, fs] = audioread('WhiteNoise.wav');
%load('FilterBank.mat');
load('Elliptic.mat');
N = length(signal);
omega = fs/N*(-(N-1)/2:(N-1)/2);
signal1 = filter(H0, signal);
DFT = fftshift(fft(signal));
DFT1 = fftshift(fft(signal1));
figure
plot(omega, abs(DFT));
figure
plot(omega, abs(DFT1));
audiowrite('WhiteNoise1.wav', signal1, fs);