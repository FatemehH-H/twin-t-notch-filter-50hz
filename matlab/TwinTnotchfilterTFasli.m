% Given component values
R1 = 31.85e3;   % in Ohms (31.85kΩ)
R2 = 31.85e3;   % in Ohms (31.85kΩ)
R3 = 15.925e3;  % in Ohms (15.925kΩ)
R4 = 10;        % in Ohms (10Ω)
R5 = 220;       % in Ohms (220Ω)
C1 = 200e-9;    % in Farads (200nF)
C2 = 100e-9;    % in Farads (100nF)

f0 = 1 / (2 * pi * R1 * C2);   % in Hz
omega_0 = 2 * pi * f0;         % Angular frequency (rad/s)

Q = R5 / (4 * R4);

% H(s) = (s^2 + omega_0^2) / (s^2 + (omega_0/Q)*s + omega_0^2)
num = [1, 0, omega_0^2];  % Numerator coefficients (s^2 + omega_0^2)
den = [1, omega_0/Q, omega_0^2];  % Denominator coefficients (s^2 + (omega_0/Q)*s + omega_0^2)

% Create a transfer function system
sys = tf(num, den);

frequencies = linspace(10, 100, 1000);  % Frequencies from 10 Hz to 100 Hz

% Compute the frequency response (magnitude and phase)
[mag, ~, w] = bode(sys, 2 * pi * frequencies);  % Bode plot


mag_dB = 20 * log10(squeeze(mag));  % Convert magnitude to dB


figure;
plot(frequencies, mag_dB, 'LineWidth', 2);
xlabel('Frequency [Hz]');
ylabel('Magnitude [dB]');
title('Magnitude of the 50Hz Notch Filter');
grid on;
set(gca, 'XScale', 'linear');
set(gca, 'YScale', 'log');     
