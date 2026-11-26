% Number of Monte Carlo samples
num_samples = 10000;  % Number of simulations

% Mean and standard deviation of components
R1_mean = 31.85e3;  % Mean value of R1 (31.85kΩ)
R2_mean = 31.85e3;  % Mean value of R2 (31.85kΩ)
C1_mean = 200e-9;   % Mean value of C1 (200nF)
C2_mean = 100e-9;   % Mean value of C2 (100nF)

R1_std = 0.05 * R1_mean;  % Standard deviation of R1 (5% tolerance)
R2_std = 0.05 * R2_mean;  % Standard deviation of R2 (5% tolerance)
C1_std = 0.05 * C1_mean;  % Standard deviation of C1 (5% tolerance)
C2_std = 0.05 * C2_mean;  % Standard deviation of C2 (5% tolerance)

% Fixed component values
R3 = 15.925e3;  % Feedback resistor (15.925kΩ)
R4 = 10;        % Resistor R4 (10Ω)
R5 = 220;       % Resistor R5 (220Ω)

% Define simulation frequencies
frequencies = linspace(10, 100, 1000);  % Frequencies from 10Hz to 100Hz
omega = 2 * pi * frequencies;          % Convert to angular frequency

% Store frequency responses
responses = zeros(num_samples, length(frequencies));  % Store dB values for all samples

% Monte Carlo simulation
for i = 1:num_samples
    % Generate random values from a normal distribution
    R1 = normrnd(R1_mean, R1_std);
    R2 = normrnd(R2_mean, R2_std);
    C1 = normrnd(C1_mean, C1_std);
    C2 = normrnd(C2_mean, C2_std);

    % Compute notch frequency and quality factor
    f0 = 1 / (2 * pi * R1 * C2);
    Q = R5 / (4 * R4);
    omega_0 = 2 * pi * f0;

    % Define transfer function
    num = [1, 0, omega_0^2];  % Numerator (s^2 + omega_0^2)
    den = [1, omega_0 / Q, omega_0^2];  % Denominator (s^2 + (omega_0/Q)*s + omega_0^2)
    sys = tf(num, den);

    % Compute frequency response
    [mag, ~] = bode(sys, omega);
    mag_dB = 20 * log10(squeeze(mag));  % Convert to dB

    % Store response
    responses(i, :) = mag_dB;
end

% Compute statistics
mean_response = mean(responses, 1);  % Mean
q1_response = quantile(responses, 0.25, 1);  % First quartile (Q1)
q3_response = quantile(responses, 0.75, 1);  % Third quartile (Q3)

% Plot results
figure;
hold on;
grid on;

% Plot mean response
plot(frequencies, mean_response, 'r', 'LineWidth', 2, 'DisplayName', 'Mean Response');

% Plot first and third quartiles
plot(frequencies, q1_response, '--b', 'LineWidth', 1.5, 'DisplayName', 'First Quartile (Q1)');
plot(frequencies, q3_response, '--g', 'LineWidth', 1.5, 'DisplayName', 'Third Quartile (Q3)');

% Configure plot settings
title('Monte Carlo Analysis: Mean, Q1, and Q3');
xlabel('Frequency [Hz]');
ylabel('Magnitude [dB]');
legend('Location', 'Best');
set(gca, 'XScale', 'linear');  % Linear x-axis
set(gca, 'YScale', 'log');     % Logarithmic y-axis
hold off;
