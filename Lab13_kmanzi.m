%%LAB 13 Assignment
% Filename: lab13_kmanzi.m
% File author(s):  MANZI ALAIN KEVIN
% Date last updated:  02/12/2026
% Primary purpose: 
%% EXRCISE 1
%
%%

r = roots([-9.81, 1596.2]);
tmax = ceil(r(r > 20)); % Round up to the nearest whole number (163 s)

% Create time vector from 0 to tmax in increments of 0.1 s
t = 0:0.1:tmax;

% Preallocate velocity and altitude vectors
v = zeros(size(t));
s = zeros(size(t));


v(t<=20) = 70 * t(t<=20);
v(t>20) = 1596.2 - 9.81 * t(t>20);

s(t<=20) = 35 * t(t<=20).^2 + 7620;
s(t>20) = 1596.2 * t(t>20) - 4.905 * t(t>20).^2 - 8342;

% Figure 1: Velocity vs. Time
figure(1)
plot(t, v, 'b-', 'LineWidth', 1.5)
title('SpaceShipOne Velocity vs. Time')
xlabel('Time (s)')
ylabel('Velocity (m/s)')
grid on

% Figure 2: Altitude vs. Time
figure(2)
plot(t, s, 'r-', 'LineWidth', 1.5)
title('SpaceShipOne Altitude vs. Time')
xlabel('Time (s)')
ylabel('Altitude (m)')
grid on

%% EXERCISE 2: Numerical Differentiation
% Approximate velocity as ds/dt using gradient() so vector length matches t
v_approx = gradient(s, t);

% Figure 3: Exact Velocity vs. Numerical Derivative Approximation
figure(3)
plot(t, v, 'b-', 'LineWidth', 1.5)
hold on
plot(t, v_approx, 'ro', 'MarkerIndices', 1:10:length(t), 'MarkerSize', 6)
hold off
title('Velocity Comparison: Analytical Equation vs. Numerical Derivative')
xlabel('Time (s)')
ylabel('Velocity (m/s)')
legend('Velocity Equation v(t)', 'Derivative Approximation (ds/dt)', 'Location', 'best')
grid on

% Approximate acceleration as dv/dt
a_approx = gradient(v, t);

% Figure 4: Acceleration vs. Time
figure(4)
plot(t, a_approx, 'k-', 'LineWidth', 1.5)
title('SpaceShipOne Acceleration vs. Time')
xlabel('Time (s)')
ylabel('Acceleration (m/s^2)')
grid on

%% EXERCISE 3: Numerical Integration & Maximum Altitude
% Indefinite integral approximation of altitude from velocity using cumtrapz()
s_approx = cumtrapz(t, v);

% Figure 5: Exact Altitude vs. Numerical Integral Approximation
figure(5)
plot(t, s, 'r-', 'LineWidth', 1.5)
hold on
plot(t, s_approx, 'g--', 'LineWidth', 1.5)
hold off
title('Altitude Comparison: Analytical Equation vs. Numerical Integral')
xlabel('Time (s)')
ylabel('Altitude (m)')
legend('Altitude Equation s(t)', 'Integral Approximation (\int v dt)', 'Location', 'best')
grid on

% Determine maximum height hmax and display ONLY tmax and hmax with units
hmax = max(s);
fprintf('tmax = %d s\n', tmax);
fprintf('hmax = %.5g m\n', hmax);

%% ANALYSIS QUESTIONS
% Analysis question 1. Look at Figure 4. What is the piecewise equation for
% acceleration as a function of time?
% Answer:
% a(t) = 70 m/s^2       for 0 <= t <= 20 s
% a(t) = -9.81 m/s^2    for 20 < t <= tmax (163 s)
%
% Analysis question 2. Notice that the two curves in Figure 5 do not overlap.
% Why do you think that is and how could you correct it?
% Answer:
% Numerical integration (cumtrapz) computes the definite integral starting
% from zero at t = 0, so it omits the initial constant of integration
% (the initial launch/drop altitude s(0) = 7620 m). As a result, the
% approximated curve is shifted downward by a constant 7620 meters. You
% can correct this by adding the initial altitude condition s(0) = 7620
% to the integrated vector (i.e., s_corrected = cumtrapz(t, v) + 7620).

