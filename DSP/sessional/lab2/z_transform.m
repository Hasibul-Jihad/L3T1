clear all;
close all;
clc;

pkg load control
% Define numerator and denominator for first transfer function
Num = poly([(0 - (i*(pi/2))), (0 + (i*(pi/2)))]);
Den = poly([-1, -1]);

% Define numerator and denominator for second transfer function
Num1 = poly([j, -j]);
Den1 = poly([exp(-1), exp(-1)]);

% Create discrete-time transfer function with sample time 1
sys1 = tf(Num1, Den1, 1);

% Plot pole-zero map
figure;
subplot(3,1,1);
pzmap(sys1);
xlim([-2 2]);
ylim([-4 4]);

% Plot magnitude response (Bode plot)
subplot(3,1,2);
[mag, phase, w] = bode(sys1);
mag = squeeze(mag);
plot(w, mag);
xlabel('Frequency (rad/s)');
ylabel('Magnitude');
xlim([0 100]);

% Plot impulse response
subplot(3,1,3);
impulse(sys1);

% Check if FIR filter (Octave doesn't have dfilt, so manual check)
% A filter is FIR if all poles are at the origin
disp('Is the system FIR?');
roots_Den = roots(Den);
A = all(abs(roots_Den) == 0);  % Check if all poles at origin
disp(A);

% Additional pole-zero plot
figure;
pzmap(sys1);
grid on;


