%%LAB 8 SCRIPT WRITING
% Filename: Lab8_kmanzi.m
% File author(s): MANZI Alain Kevin
% Date last updated:14/10/2026
% Primary purpose: Plotting graph that are 2D
% 
%  
%% Exercise 1
% Microphone Directionality Curves
%%  
% Creating a vector theta with 65 equally spaced elements between 0 and 2*pi
theta=linspace(0,2*pi,65);
X1=cos(theta);
Y1=sin(theta);

X2=1/3*(2+cos(theta)).*cos(theta);
Y2=1/3*(2+cos(theta)).*sin(theta);

X3=0.5*(cos(theta)-1).*cos(theta);
Y3=0.5*(cos(theta)-1).*sin(theta);

figure();
plot(X1,Y1,'k--');
hold on;
plot(X2,Y2,'r-');
plot(X3,Y3,'b-');
hold off;

grid on;
axis square;
xlabel('x-axis','FontSize',16);
ylabel('Y-axis','FontSize',16);
title('Lab 8 Ecercise1','FontSize',18);
legend('Omnidirectional','Subcardioid','Cardioid');
xlim([-1.5 1.5]);
ylim([-1.5 .5]);





%% EXERCISE 2
%Drawing subplots of a particle in motion
%%
t = 0:0.1:10;  % Defining time vector from 0 to 10 seconds with a step size of 0.1
s = (3 .* (t.^3)) - t + 5;
v = (9 .* (t.^2)) - 1;
a = 18 .* t;

figure();

% Subplot 1: Position vs. Time
subplot(3,1,1);
plot(t, s);
title('Sub plot 1: Distance-time graph');
xlabel('Time(seconds)');
ylabel('position(meters)', 'FontSize', 9);
grid on;

% Subplot 2: Velocity vs. Time
subplot(3,1,2);
plot(t, v); 
title('Sub plot 2: Velocity-time graph');
ylabel('Velocity(m/s)', 'FontSize', 9);
xlabel('Time(seconds)');
grid on;

% Subplot 3: Acceleration vs. Time
subplot(3,1,3);
plot(t, a);
title('Sub plot 3: Acceleration graph');
ylabel('Acceleration(m/s^2)', 'FontSize', 9);
xlabel('Time(seconds)');
grid on;





