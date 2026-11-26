clc; clear; close all;

% Circuit parameters
R3_mean = 15.925e3;  
R4_mean = 10;       
R5_mean = 220;      
C1_mean = 200e-9;    

% Set gain for feedback (based on NE5532P)
A = 7;  

% Dependent relationships:
R1_mean = 2 * R3_mean;  
R2_mean = 2 * R3_mean;  
C2_mean = C1_mean / 2;  
C3_mean = C1_mean / 2;  

% Tolerance value of 1.8%
tolerance = 0.018;  

% Frequency range
frequencies = linspace(10, 100, 1000);  
omega = 2 * pi * frequencies;  

% Number of Monte Carlo samples
num_samples = 10000;  

% Store results
gain_at_50Hz = zeros(num_samples, 1);

for i = 1:num_samples
    % Generate random values with a normal distribution
    R3 = normrnd(R3_mean, tolerance * R3_mean);
    R4 = normrnd(R4_mean, tolerance * R4_mean);
    R5 = normrnd(R5_mean, tolerance * R5_mean);
    C1 = normrnd(C1_mean, tolerance * C1_mean);

    % Dependent relationships
    R1 = 2 * R3;
    R2 = 2 * R3;
    C2 = C1 / 2;
    C3 = C1 / 2;

    % Calculate f0 and Q
    f0 = 1 / (2 * pi * R3 * C1);
    Q = R5 / (4 * R4);
    omega_0 = 2 * pi * f0;

    % Transfer function with feedback gain
    num = [A, 0, A * omega_0^2];
    den = [1, omega_0 / Q, A * omega_0^2];
    sys = tf(num, den);

    % Compute frequency response
    [mag, ~] = bode(sys, omega);
    mag = squeeze(mag);
    mag_dB = 20 * log10(mag);

    % Store gain at 50Hz
    [~, idx_50Hz] = min(abs(frequencies - 50));
    gain_at_50Hz(i) = mag_dB(idx_50Hz);
end

% Compute mean and standard deviation of gain
mean_gain = mean(gain_at_50Hz);
std_gain = std(gain_at_50Hz);

% Plot histogram of gain at 50Hz
figure;
histogram(gain_at_50Hz, 30, 'Normalization', 'probability', 'FaceColor', [0.7, 0.7, 0.7]);  
hold on;

% Add lines for mean, +std, and -std
xline(mean_gain, '--r', 'LineWidth', 2, 'Label', 'Mean');
xline(mean_gain + std_gain, '--b', 'LineWidth', 1.5, 'Label', '+1 Std');
xline(mean_gain - std_gain, '--b', 'LineWidth', 1.5, 'Label', '-1 Std');

% Chart settings
title('Histogram of Gain at 50Hz (Tolerance = 1.8%)');
xlabel('Gain [dB]');
ylabel('Probability');
legend('Histogram', 'Mean', '+1 Std', '-1 Std', 'Location', 'Best');
grid on;
hold off;
