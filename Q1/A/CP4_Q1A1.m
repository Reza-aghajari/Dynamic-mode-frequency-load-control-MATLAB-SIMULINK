clear all

syms s;
t = -1:0.01:15;

Tt = 0.6;
Kt = 1;
Kg = 1;
H = 6;
R = 2.4;
Tg = 0.15;

Pr = 2000;
PD = 200;
f = 60;
dPD = 40;

Dpu = PD/(Pr*f);
beta = Dpu + 1/R;
Tp = 2*H/(f*Dpu);
Kp = 1/Dpu;

dF = -dPD*(R*Kp/(R+Kp))*(1/s - 1/(s + (R+Kp)/(R*Tp)));

df1 = ilaplace(dF);
df = eval(subs(df1));

plot(t,df)
xlabel('t');
ylabel('df(t)');
grid on