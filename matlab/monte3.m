% Target frequency
target_frequency = 49.97;  % Hz

% Find the closest index to the target frequency
[~, idx_target] = min(abs(frequencies - target_frequency));

% Extract gain at f0 from the response matrix
gain_at_f0 = responses(:, idx_target);  % Gain values at f0 in dB

% Compute mean and standard deviation of gain
mean_gain = mean(gain_at_f0);
std_gain = std(gain_at_f0);

% Plot histogram of gain with probability normalization
figure;
histogram(gain_at_f0, 30, 'Normalization', 'probability', 'FaceColor', [0.7, 0.7, 0.7]);  % Normalize to probability
hold on;

% Add mean line, +std and -std lines
xline(mean_gain, '--r', 'LineWidth', 2, 'Label', 'Mean');
xline(mean_gain + std_gain, '--b', 'LineWidth', 1.5, 'Label', '+1 Std');
xline(mean_gain - std_gain, '--b', 'LineWidth', 1.5, 'Label', '-1 Std');

% Configure plot settings
title(['Histogram of Gain at f_0 = ' num2str(target_frequency) ' Hz (Normalized Probability)']);
xlabel('Gain [dB]');
ylabel('Probability');
legend('Histogram', 'Mean', '+1 Std', '-1 Std', 'Location', 'Best');
grid on;
hold off;
