%% .......Problem3.......
Ui1 = rand(3, 10000);   % 3 random variable with 10000 samples
Gamma3 = -(log(Ui1(1, :)) + log(Ui1(2, :)) + log(Ui1(3, :)));   % Gamma3 ~ Gamma(3,1)
Gamma0_51 = zeros(1, 10000);
% Gamma0_51 ~ Gamma(0.5,1)
for n = 1:10000
    while true
        U = rand(1);
        V = rand(1);
        W = rand(1);
        if U <= (exp(1) / (exp(1) + 0.5))
            Gamma0_51(n) = V^2;
            eta = W*Gamma0_51(n)^(-0.5);
        else
            Gamma0_51(n) = 1 - log(V);
            eta = W*exp(-Gamma0_51(n));
        end
        if eta <= Gamma0_51(n)^(-0.5)*exp(-Gamma0_51(n))
            break;
        end
    end
end
Gamma3_5 = Gamma3 + Gamma0_51;  % Gamma3_5 ~ Gamma(3.5,1) => lambda is 1

Ui2 = rand(2, 10000);   % 2 random variable with 10000 samples
Gamma2 = -(log(Ui2(1, :)) + log(Ui2(2, :)));    % Gamma3 ~ Gamma(2,1)
Gamma0_52 = zeros(1, 10000);
% Gamma0_52 ~ Gamma(0.5,1)
for n = 1:10000
    while true
        U = rand(1);
        V = rand(1);
        W = rand(1);
        if U <= (exp(1) / (exp(1) + 0.5))
            Gamma0_52(n) = V^2;
            eta = W*Gamma0_52(n)^(-0.5);
        else
            Gamma0_52(n) = 1 - log(V);
            eta = W*exp(-Gamma0_52(n));
        end
        if eta <= Gamma0_52(n)^(-0.5)*exp(-Gamma0_52(n))
            break;
        end
    end
end
Gamma2_5 = Gamma2 + Gamma0_52;  % Gamma3_5 ~ Gamma(3.5,1) => lambda is 1

f_Z = Gamma3_5 ./ (Gamma3_5 + Gamma2_5);    % Z ~ Beta(3.5,2.5)
%% .......Problem4.......
alpha1 = 3.5;
beta1 = 2.5;
x = linspace(0, 1, 200);    % x vector(axis) with 200 sampls
gamma_alpha = 15/8 * sqrt(pi);  % Gamma(3.5)
gamma_beta = 3/4 * sqrt(pi);    % Gamma(2.5)
gamma_alpha_beta = 120; % Gamma(6)
[countsZ, binsZ] = hist(f_Z, 200);  % deviding x vector to 200 equal parts and attributing beta samples to them
BetaPDF = gamma_alpha_beta/(gamma_alpha * gamma_beta) * x.^(alpha1 - 1) .* (1 - x).^(beta1 - 1);    % theoric probablity disribution function of beta
bar(binsZ, 0.02*countsZ);   % plot beta distribiution(scaled number of samples) by bars
hold on
plot(x, BetaPDF);   % plot cotinues beta distribiution(theoric solve)
legend('Sampled base', 'Theoric');
title('Bar gragh of beta distributed numbers & PDF of beta');
xlabel('Value');
ylabel('Count(scaled)');
%% .......Problem5.......
countsD = BetaPDF - 0.02*countsZ;   % number of different samples in theoric solve and sampled
bar(binsZ, countsD);    % plot error by bars
title('Bar gragh of difference between sampled base & theoric solve');
xlabel('Value');
ylabel('Count(scaled)');
%% .......Problem6.......
F_Z = zeros(1,200);
BetaCDF = zeros(1,200);
% cumulutive distribution function of sampled base data
for i=1:199
    F_Z(i+1) = F_Z(i) + (countsZ(i+1)*0.02) * 0.005;
end
% cumulutive distribution function of beta
for i=1:199
    BetaCDF(i+1) = BetaCDF(i) + BetaPDF(i+1)*0.005;
end
plot(x, F_Z);   % plot CDF of sampled base data
hold on
plot(x, BetaCDF);   % plot CDF of beta
title('Plot of CDF of sampled base & theoric solve');
xlabel('Value');
%% .......Problem7.......
M = 0;
Va = 0;
% mean(theoric solve)
BetaMean = alpha1 / (alpha1 + beta1);
% variance(theoric solve)
BetaVar = alpha1 * beta1 / ((alpha1 + beta1)^2 * (alpha1 + beta1 + 1));
% mean(sample based solve)
for i = 1:10000
    M = M + f_Z(i);
end
ZMean = M / 10000;
% variance(sample based solve)
for i = 1:10000
    Va = Va + (f_Z(i) - BetaMean)^2;
end
ZVar = Va / 9999;