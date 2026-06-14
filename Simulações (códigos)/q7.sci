// Questão 7 - Filtro passa-faixa para selecionar uma frequência específica

clear;
clc;
clf();

// ========================================
// Parâmetros do sinal
// ========================================

fs = 700;              // Frequência de amostragem (Hz)
t = 0:1/fs:0.60;       // Vetor de tempo

// Frequências do sinal composto
f1 = 34;
f2 = 91;               // Frequência que se deseja selecionar
f3 = 168;

// Sinal composto por três senoides
x = 1.0*sin(2*%pi*f1*t) + ...
    0.9*sin(2*%pi*f2*t) + ...
    0.7*sin(2*%pi*f3*t);

// ========================================
// Projeto do filtro passa-faixa FIR
// ========================================

ordem = 70;

// Faixa de passagem escolhida em torno de 91 Hz
fc1 = 76;              // Limite inferior da faixa de passagem
fc2 = 106;             // Limite superior da faixa de passagem

// Normalização das frequências pela frequência de Nyquist
fc1_norm = fc1/(fs/2);
fc2_norm = fc2/(fs/2);

// Filtro FIR passa-faixa com janela de Hamming
h = wfir("bp", ordem + 1, [fc1_norm fc2_norm], "hm", [0 0]);

// Aplicação do filtro
y = filter(h, 1, x);

// ========================================
// Cálculo dos espectros
// ========================================

N = length(t);
f = (0:N-1)*(fs/N);

X = abs(fft(x));
Y = abs(fft(y));

// Metade positiva do espectro
metade = 1:floor(N/2);

f_plot = f(metade);
X_plot = X(metade);
Y_plot = Y(metade);

// ========================================
// Gráfico comparativo no domínio da frequência
// ========================================

figure(1);
clf();

plot(f_plot, X_plot, "b");
plot(f_plot, Y_plot, "r");

xgrid();

title("Filtro passa-faixa: seleção da componente de 91 Hz");
xlabel("Frequência (Hz)");
ylabel("Magnitude");

legend("Espectro do sinal original", "Espectro do sinal filtrado");
