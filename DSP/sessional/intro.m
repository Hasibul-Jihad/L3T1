x = linspace(0, 2*pi, 1000);  % Create 1000 points from 0 to 2π
y = sin(x);                   % Compute the sine of each point
plot(x, y);                   % Plot the sine wave
xlabel('x');                   % Label for x-axis
ylabel('sin(x)');              % Label for y-axis
title('Sine Wave');            % Title of the plot
grid on;                       % Turn the grid on
Den = poly([-1,-1]);
Num1 = poly([j,-j]);
Den1 = poly([exp(-1),exp(-1)]);
sys1=tf(Num1,Den1,1)
figure;
subplot(3,1,1);
pzmap(sys1);
xlim([-2 2]);
ylim([-4 4]);
subplot(3,1,2);
[mag phase w]=bode(sys1);
mag=squeeze(mag);
plot(w,mag);
xlim([0 100])
subplot(3,1,3);
impulse(sys1);
H=dfilt.df1(Num,Den);
A=isfir(H)
figure;
pzmap(sys1)
grid on;
