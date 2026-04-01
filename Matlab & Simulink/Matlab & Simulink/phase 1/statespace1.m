v=12.8 %rpm
theta=pi/4 %45 deg
L=16 %cm
a=[0 0 -v*sin(theta) 0 0 0;0 0 v*cos(theta) 0 0 0;0 0 0 0 0 0;0 0 0 0 0 0;0 0 0 0 0 0;0 0 0 0 0 0]
b=[0; 0; 1/L; 0; 0; 0]
c=[-1 0 0 -1 0 0;0 -1 0 0 -1 0;0 0 -1 0 0 -1]
d=zeros(3,1)

sys=ss(a,b,c,d)
step(sys)
pzmap(sys)
bode(sys)