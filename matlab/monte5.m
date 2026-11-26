clc; clear; close all;

% Mean values of circuit elements
R3_mean = 15.925e3;  
R4_mean = 10;       
R5_mean = 220;      
C1_mean = 200e-9;    

% Predefined feedback gain (based on NE5532P)
A = 7;  

% Dependent relationships:
R1_mean = 2 * R3_mean;  
R2_mean = 2 * R3_mean;  
C2_mean = C1_mean / 2;  
C3_mean = C1_mean / 2;  

% Frequency range
frequencies = linspace(10, 100, 1000);  
omega = 2 * pi * frequencies;  

% List of tolerance values to examine
tolerance_values = [0.05, 0.018, 0.019]; % 5%, 1.8%, 1.9%

% Number of Monte Carlo samples
num_samples = 10000;  

% Store results for each tolerance value
results = struct();

for tol_idx = 1:length(tolerance_values)
    tolerance = tolerance_values(tol_idx);
    
    % Arrays to store results
    responses = zeros(num_samples, length(frequencies));
    gain_at_50Hz = zeros(num_samples, 1);
    f0_values = zeros(num_samples, 1);
    bw_values = zeros(num_samples, 1);

    for i = 1:num_samples
        % Generate random values with normal distribution
        R3 = normrnd(R3_mean, tolerance * R3_mean);
        R4 = normrnd(R4_mean, tolerance * R4_mean);
        R5 = normrnd(R5_mean, tolerance * R5_mean);
        C1 = normrnd(C1_mean, tolerance * C1_mean);

        % Dependent relationships
        R1 = 2 * R3;
        R2 = 2 * R3;
        C2 = C1 / 2;
        C3 = C1 / 2;

        % Compute f0 and Q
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

        % Store data
        responses(i, :) = mag_dB;
        gain_at_50Hz(i) = mag_dB(find(abs(frequencies - 50) == min(abs(frequencies - 50))));
        gain_peak = max(mag_dB);
        idx_bw = find(mag_dB >= (gain_peak - 3));
        bw_values(i) = frequencies(idx_bw(end)) - frequencies(idx_bw(1));
        f0_values(i) = f0;
    end

    % Store results for the current tolerance value
    results(tol_idx).tolerance = tolerance;
    results(tol_idx).mean_f0 = mean(f0_values);
    results(tol_idx).mean_bw = mean(bw_values);
    results(tol_idx).prob_gain_50Hz = sum(gain_at_50Hz < -20) / num_samples;
end

% Display results for each tolerance value
disp('Results for different tolerance values:');
disp('-------------------------------------------------');
disp('Tolerance   | Mean f0 (Hz) | Mean BW (Hz) | P(Gain < -20 dB)');
disp('-------------------------------------------------');
for tol_idx = 1:length(tolerance_values)
    fprintf(' %.1f%%       | %.4f     | %.4f     | %.4f\n', ...
        results(tol_idx).tolerance * 100, ...
        results(tol_idx).mean_f0, ...
        results(tol_idx).mean_bw, ...
        results(tol_idx).prob_gain_50Hz);
end
disp('-------------------------------------------------');
