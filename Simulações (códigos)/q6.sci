// Questão 6 - Resposta ao impulso de filtros FIR e IIR

clear;
clc;
clf();

// ========================================
// Parâmetros
// ========================================

N = 120;               // Número de amostras analisadas
fs = 800;
fc = 95;

fc_norm = fc/(fs/2);

// ========================================
// Filtro FIR
// ========================================

ordem_fir = 30;

h_fir = wfir("lp", ordem_fir + 1, fc_norm, "hm", [0 0]);

// ========================================
// Filtro IIR
// ========================================

// Coeficientes de um Butterworth de 2ª ordem
b_iir = [0.0675 0.1349 0.0675];
a_iir = [1 -1.1430 0.4128];

// ========================================
// Entrada impulso
// ========================================

imp = zeros(1, N);
imp(1) = 1;

// ========================================
// Respostas ao impulso
// ========================================

// FIR
resp_fir = filter(h_fir, 1, imp);

// IIR
resp_iir = filter(b_iir, a_iir, imp);

// ========================================
// Gráfico comparativo
// ========================================

n = 0:N-1;

figure(1);
clf();

plot(n, resp_fir, "b");
plot(n, resp_iir, "r");

xgrid();

title("Resposta ao impulso: FIR x IIR");
xlabel("Amostra n");
ylabel("Amplitude");

legend("Filtro FIR", "Filtro IIR");
