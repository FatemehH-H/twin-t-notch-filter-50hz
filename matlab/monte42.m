% Tolerance value
tolerance = 0.05;  

% Mean values of circuit elements
R3_mean = 15.925e3;  
R4_mean = 10;        
R5_mean = 220;       
C1_mean = 200e-9;    

% Based on given relationships:
R1_mean = 2 * R3_mean;  
R2_mean = 2 * R3_mean;  
C2_mean = C1_mean / 2;  
C3_mean = C1_mean / 2;  

% Frequency range
frequencies = linspace(10, 100, 1000);  
omega = 2 * pi * frequencies;  

% Function to analyze the impact of a circuit element
function plot_bode_variation(param_name, param_mean, R1, R2, C1, C2, R3, R4, R5, C3, omega, frequencies, tolerance)
    figure;
    hold on;
    title(['Impact of ', param_name, ' Variation on Bode Magnitude']);
    xlabel('Frequency [Hz]');
    ylabel('Magnitude [dB]');
    grid on;

    colors = ['g', 'r', 'b'];
    labels = {'-5%', 'Mean', '+5%'};
    param_values = [param_mean * (1 - tolerance), param_mean, param_mean * (1 + tolerance)];

    for i = 1:3
        param_value = param_values(i);

        % Assign the varying element
        if strcmp(param_name, 'R1')
            R1 = param_value;
            R2 = param_value; % Since R1 = R2
        elseif strcmp(param_name, 'R2')
            R2 = param_value;
            R1 = param_value; % Since R1 = R2
        elseif strcmp(param_name, 'R3')
            R3 = param_value;
            R1 = 2 * R3; % Dependency relation
            R2 = 2 * R3;
        elseif strcmp(param_name, 'C1')
            C1 = param_value;
            C2 = C1 / 2; % Dependency relation
            C3 = C1 / 2;
        elseif strcmp(param_name, 'C2')
            C2 = param_value;
            C3 = param_value; % Since C2 = C3
        elseif strcmp(param_name, 'R4')
            R4 = param_value;
        elseif strcmp(param_name, 'R5')
            R5 = param_value;
        end

        % Calculate new parameters
        f0 = 1 / (2 * pi * R1 * C2);  
        Q = R5 / (4 * R4);            
        omega_0 = 2 * pi * f0;

        % Define transfer function
        num = [1, 0, omega_0^2];  
        den = [1, omega_0 / Q, omega_0^2];  
        sys = tf(num, den);

        % Compute frequency response
        [mag, ~] = bode(sys, omega);
        mag = squeeze(mag);
        mag_dB = 20 * log10(mag);  

        % Plot the graph
        plot(frequencies, mag_dB, 'LineWidth', 2, 'Color', colors(i), 'DisplayName', [labels{i}, ' (', param_name, ' = ', num2str(param_value), ')']);
    end

    legend('show');
    hold off;
end

% Perform analysis for each of the 8 circuit elements
plot_bode_variation('R1', R1_mean, R1_mean, R2_mean, C1_mean, C2_mean, R3_mean, R4_mean, R5_mean, C3_mean, omega, frequencies, tolerance);
plot_bode_variation('R2', R2_mean, R1_mean, R2_mean, C1_mean, C2_mean, R3_mean, R4_mean, R5_mean, C3_mean, omega, frequencies, tolerance);
plot_bode_variation('R3', R3_mean, R1_mean, R2_mean, C1_mean, C2_mean, R3_mean, R4_mean, R5_mean, C3_mean, omega, frequencies, tolerance);
plot_bode_variation('R4', R4_mean, R1_mean, R2_mean, C1_mean, C2_mean, R3_mean, R4_mean, R5_mean, C3_mean, omega, frequencies, tolerance);
plot_bode_variation('R5', R5_mean, R1_mean, R2_mean, C1_mean, C2_mean, R3_mean, R4_mean, R5_mean, C3_mean, omega, frequencies, tolerance);
plot_bode_variation('C1', C1_mean, R1_mean, R2_mean, C1_mean, C2_mean, R3_mean, R4_mean, R5_mean, C3_mean, omega, frequencies, tolerance);
plot_bode_variation('C2', C2_mean, R1_mean, R2_mean, C1_mean, C2_mean, R3_mean, R4_mean, R5_mean, C3_mean, omega, frequencies, tolerance);
plot_bode_variation('C3', C3_mean, R1_mean, R2_mean, C1_mean, C2_mean, R3_mean, R4_mean, R5_mean, C3_mean, omega, frequencies, tolerance);
