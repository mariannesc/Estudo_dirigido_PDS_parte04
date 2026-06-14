// Questão 3 - Comparação entre filtro FIR e IIR Butterworth

clear;
clc;
clf;

// Parâmetros do sinal
fs = 600;
t = 0:1/fs:0.50;

// Sinal original
f_sinal = 23;
x_original = 2*sin(2*%pi*f_sinal*t);

// Ruído branco aditivo
rand("seed", 12);
ruido = 1.1*rand(1, length(t), "normal");

// Sinal contaminado
x_ruidoso = x_original + ruido;

// Frequência de corte
fc = 65;
fc_norm = fc/(fs/2);

// =============================
// Filtro FIR passa-baixa
// =============================

ordem_fir = 52;
h_fir = wfir("lp", ordem_fir + 1, fc_norm, "hm", [0 0]);
y_fir = filter(h_fir, 1, x_ruidoso);

// =============================
// Filtro IIR Butterworth
// =============================

ordem_iir = 4;

// Projeto do filtro IIR Butterworth passa-baixa
// "lp" = passa-baixa
// "butt" = aproximação Butterworth
hz_iir = iir(ordem_iir, "lp", "butt", fc_norm, []);

// Aplicação do filtro IIR
y_iir = flts(x_ruidoso, hz_iir);

// =============================
// Espectros
// =============================

N = length(t);
f = (0:N-1)*(fs/N);

X_ruidoso = abs(fft(x_ruidoso));
Y_fir = abs(fft(y_fir));
Y_iir = abs(fft(y_iir));

metade = 1:floor(N/2);

f_plot = f(metade);
XR_plot = X_ruidoso(metade);
YF_plot = Y_fir(metade);
YI_plot = Y_iir(metade);

// =============================
// Gráfico 1 - Tempo
// =============================

figure(1);
clf();

plot(t, x_ruidoso, "b");
plot(t, y_fir, "r");
plot(t, y_iir, "g");
plot(t, x_original, "k--");

xgrid();
title("Comparação entre filtros FIR e IIR Butterworth");
xlabel("Tempo (s)");
ylabel("Amplitude");
legend("Sinal com ruído", "Filtrado FIR", "Filtrado IIR Butterworth", "Sinal original");

// =============================
// Gráfico 2 - Frequência
// =============================

figure(2);
clf();

plot(f_plot, XR_plot, "b");
plot(f_plot, YF_plot, "r");
plot(f_plot, YI_plot, "g");

xgrid();
title("Espectro comparativo: sinal ruidoso, FIR e IIR Butterworth");
xlabel("Frequência (Hz)");
ylabel("Magnitude");
legend("Sinal com ruído", "Filtrado FIR", "Filtrado IIR Butterworth");
