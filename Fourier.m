close all
clear
clc
[x, Fs] = audioread('audio.mp3');
n = length(x);
omega = Fs/n*(-n/2:n/2-1);
psd = fftshift(fft(x));
plot(omega, abs(psd));
xlabel("Frequency (Hz)");
ylabel("Amplitude")
grid on;