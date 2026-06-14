// Questão 1 - Filtro passa-baixa aplicado a sinal com duas senoides

clear;
clc;
clf;

// Parâmetros do sinal
fs = 800;              // Frequência de amostragem (Hz)
t = 0:1/fs:0.20;       // Vetor de tempo de 0 a 0,20 s

// Frequências escolhidas
f1 = 37;               // Frequência mais baixa (Hz)
f2 = 185;              // Frequência mais alta (Hz)

// Sinal composto por duas senoides
x1 = sin(2*%pi*f1*t);          // Componente de baixa frequência
x2 = 0.7*sin(2*%pi*f2*t);      // Componente de alta frequência
x = x1 + x2;                   // Sinal original composto

// Projeto do filtro passa-baixa FIR
fc = 90;               // Frequência de corte do filtro (Hz)
ordem = 48;            // Ordem do filtro FIR

// Normalização da frequência de corte em relação à frequência de Nyquist
fc_norm = fc/(fs/2);

// Criação do filtro FIR passa-baixa usando janela de Hamming
h = wfir("lp", ordem + 1, fc_norm, "hm", [0 0]);

// Aplicação do filtro ao sinal
y = filter(h, 1, x);

// Cálculo dos espectros
N = length(x);
f = (0:N-1)*(fs/N);

X = abs(fft(x));
Y = abs(fft(y));

// Considera apenas metade do espectro, até a frequência de Nyquist
metade = 1:floor(N/2);
f_plot = f(metade);
X_plot = X(metade);
Y_plot = Y(metade);

// Gráfico 1 - Sinal no domínio do tempo
figure(1);
plot(t, x, "b");
plot(t, y, "r");
xgrid();

title("Sinal original e sinal após filtro passa-baixa");
xlabel("Tempo (s)");
ylabel("Amplitude");
legend("Sinal original", "Sinal filtrado");

// Gráfico 2 - Espectro antes e depois da filtragem
figure(2);
plot(f_plot, X_plot, "b");
plot(f_plot, Y_plot, "r");
xgrid();

title("Espectro do sinal antes e depois da filtragem");
xlabel("Frequência (Hz)");
ylabel("Magnitude");
legend("Sinal original", "Sinal filtrado");
