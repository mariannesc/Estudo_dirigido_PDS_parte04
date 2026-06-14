// Questão 2 - Redução de ruído branco usando filtro FIR passa-baixa

clear;
clc;
clf;

// Parâmetros do sinal
fs = 600;              // Frequência de amostragem (Hz)
t = 0:1/fs:0.50;       // Vetor de tempo de 0 a 0,50 s

// Sinal original
f_sinal = 23;          // Frequência do sinal útil (Hz)
x_original = 2*sin(2*%pi*f_sinal*t);

// Geração de ruído branco aditivo
rand("seed", 12);      // Define uma semente para repetir o mesmo ruído
ruido = 1.1*rand(1, length(t), "normal");

// Sinal contaminado por ruído
x_ruidoso = x_original + ruido;

// Projeto do filtro FIR passa-baixa
fc = 65;               // Frequência de corte do filtro (Hz)
ordem = 52;            // Ordem do filtro FIR

// Normalização da frequência de corte pela frequência de Nyquist
fc_norm = fc/(fs/2);

// Filtro FIR passa-baixa com janela de Hamming
h = wfir("lp", ordem + 1, fc_norm, "hm", [0 0]);

// Aplicação do filtro FIR ao sinal ruidoso
x_filtrado = filter(h, 1, x_ruidoso);

// Cálculo dos espectros
N = length(t);
f = (0:N-1)*(fs/N);

X_ruidoso = abs(fft(x_ruidoso));
X_filtrado = abs(fft(x_filtrado));

// Considera apenas metade do espectro
metade = 1:floor(N/2);
f_plot = f(metade);
XR_plot = X_ruidoso(metade);
XF_plot = X_filtrado(metade);

// Gráfico 1 - Comparação no domínio do tempo
figure(1);
plot(t, x_ruidoso, "b");
plot(t, x_filtrado, "r");
plot(t, x_original, "g--");
xgrid();

title("Filtragem FIR passa-baixa de sinal com ruído branco");
xlabel("Tempo (s)");
ylabel("Amplitude");
legend("Sinal com ruído", "Sinal filtrado", "Sinal original");

// Gráfico 2 - Comparação no domínio da frequência
figure(2);
plot(f_plot, XR_plot, "b");
plot(f_plot, XF_plot, "r");
xgrid();

title("Espectro do sinal antes e depois da filtragem FIR");
xlabel("Frequência (Hz)");
ylabel("Magnitude");
legend("Sinal com ruído", "Sinal filtrado");
