clc; clear; close all;

% Mean values of circuit elements
R3_mean = 15.925e3;  % Mean value of R3
R4_mean = 10;        % Nominal value of R4
R5_mean = 220;       % Nominal value of R5
C1_mean = 200e-9;    % New C1 value to maintain f0

% Set gain for feedback (based on NE5532P)
A = 7;  % Final gain value

% Dependent relationships:
R1_mean = 2 * R3_mean;  
R2_mean = 2 * R3_mean;  
C2_mean = C1_mean / 2;  
C3_mean = C1_mean / 2;  

% Tolerance value of 2%
tolerance = 0.02;

% Frequency range
frequencies = linspace(10, 100, 1000);  % Frequency range from 10 Hz to 100 Hz
omega = 2 * pi * frequencies;  

% Monte Carlo analysis
num_samples = 10000;  % Number of Monte Carlo samples
responses = zeros(num_samples, length(frequencies));  % Store frequency responses
gain_at_50Hz = zeros(num_samples, 1);  % Store gain values at 50 Hz
f0_values = zeros(num_samples, 1);  % Store notch frequencies
bw_values = zeros(num_samples, 1);  % Store -3dB bandwidth values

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

    % Store results
    responses(i, :) = mag_dB;
    gain_at_50Hz(i) = mag_dB(find(abs(frequencies - 50) == min(abs(frequencies - 50))));
    gain_peak = max(mag_dB);
    idx_bw = find(mag_dB >= (gain_peak - 3));
    bw_values(i) = frequencies(idx_bw(end)) - frequencies(idx_bw(1));
    f0_values(i) = f0;
end

% Compute mean values and probability of gain at 50Hz being less than -20 dB
mean_f0 = mean(f0_values);
mean_bw = mean(bw_values);
prob_gain_50Hz = sum(gain_at_50Hz < -20) / num_samples;

% Display results
disp(['New Mean Notch Frequency (f0): ', num2str(mean_f0), ' Hz']);
disp(['New Mean -3dB Bandwidth: ', num2str(mean_bw), ' Hz']);
disp(['P(Gain at 50Hz < -20 dB): ', num2str(prob_gain_50Hz)]);
