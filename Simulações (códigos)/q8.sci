// Questão 8 - Comparação da resposta de fase de filtros FIR e IIR

clear;
clc;
clf();

// ========================================
// Parâmetros
// ========================================

fs = 900;              // Frequência de amostragem (Hz)
fc = 112;              // Frequência de corte (Hz)

fc_norm = fc/(fs/2);

// ========================================
// Filtro FIR
// ========================================

ordem_fir = 50;

h_fir = wfir("lp", ordem_fir + 1, fc_norm, "hm", [0 0]);

// ========================================
// Filtro IIR
// ========================================

// Butterworth de 2ª ordem
b_iir = [0.0675 0.1349 0.0675];
a_iir = [1 -1.1430 0.4128];

// ========================================
// Respostas ao impulso
// ========================================

N = 1024;

imp = zeros(1, N);
imp(1) = 1;

resp_fir = filter(h_fir, 1, imp);
resp_iir = filter(b_iir, a_iir, imp);

// ========================================
// Respostas em frequência
// ========================================

H_fir = fft(resp_fir);
H_iir = fft(resp_iir);

// Fase
fase_fir = atan(imag(H_fir), real(H_fir));
fase_iir = atan(imag(H_iir), real(H_iir));

// Eixo de frequência
f = (0:N-1)*(fs/N);

metade = 1:N/2;

// ========================================
// Gráfico comparativo
// ========================================

figure(1);
clf();

plot(f(metade), fase_fir(metade), "b");
plot(f(metade), fase_iir(metade), "r");

xgrid();

title("Resposta de fase: FIR x IIR");
xlabel("Frequência (Hz)");
ylabel("Fase (rad)");

legend("Filtro FIR", "Filtro IIR Butterworth");
