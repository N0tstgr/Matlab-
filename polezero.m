%%EXPERIMENT 9A
%%
clc;
clear;
close all;
num =input('enter the numerator coefficients');
% Numerator coefficients [1 2 2]
den = input('enter the denominator coefficients');
% Denominator coefficients [1 5 6 7]
sys = tf(num, den);
transfer_function=sys
zeros_sys = zero(sys);
poles_sys = pole(sys);
disp('Zeros of the immittance function:');
disp(zeros_sys);
disp('Poles of the immittance function:');
disp(poles_sys);
figure;
pzmap(sys)
title('Pole-Zero Plot')
grid on
figure;
plot(real(zeros_sys), imag(zeros_sys), 'go', 'MarkerSize', 10, 'LineWidth', 2);
hold on;
plot(real(poles_sys), imag(poles_sys), 'rx', 'MarkerSize', 10, 'LineWidth', 2);
legend('Zeros', 'Poles');
title('Pole–Zero Plot of the Immittance Function');
grid on;
hold off;
