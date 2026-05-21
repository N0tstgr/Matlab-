untitled;

function untitled
num = [1 2];
den = [5 6 7];
sys = tf(num,den);

figure(1);
impulse(sys);
title('Impulse Response');
xlabel("Time Seconds");
ylabel("Amplitude");
grid on;


% step response
figure(2);
step(sys);
title('Step Response');
xlabel("Time Seconds");
ylabel("Amplitude");
grid on;
end
