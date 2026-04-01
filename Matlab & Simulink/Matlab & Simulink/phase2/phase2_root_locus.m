
J = 0.56;
b = 0.188;
K = 0.062;
R = 0.56;
L = 0.97;
x = tf('s');
sys_motor = K/((J*x+b)*(L*x+R)+K^2);
Kp =17.5;
ki=1.72;
kd=8;
Cb = pid(Kp);
C2 = pid(Kp,ki,kd);
sys1 = feedback(Cb*sys_motor,1);
t = 0:0.01:5;
figure(1)
step(sys1,t);
grid
title('Step Response with Proportional Control no saturation')
sys2 = feedback(C2*sys_motor,1);
figure(2)
grid
title('Step Response with pid Control no saturation')
step(sys2,t);
figure(3)
grid
rlocus(tf(0.062,[0.5432 0.496 0.1091]));
title('root locus for motor')