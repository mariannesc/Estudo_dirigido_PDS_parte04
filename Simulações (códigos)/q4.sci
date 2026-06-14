// Questão 4 - Resposta em frequência de filtros FIR e IIR passa-baixa


clear;
clc;
clf;

// Parâmetros
fs = 720;              // Frequência de amostragem
fc = 83;               // Frequência de corte aproximada
N = 1024;              // Pontos da FFT

// =============================
// Filtro FIR passa-baixa
// =============================

ordem_fir = 58;
fc_norm = fc/(fs/2);

// Projeto FIR com janela de Hamming
h_fir = wfir("lp", ordem_fir + 1, fc_norm, "hm", [0 0]);

// =============================
// Filtro IIR passa-baixa simples
// Coeficientes aproximados de Butterworth de 2ª ordem
// =============================

b_iir = [0.0675 0.1349 0.0675];
a_iir = [1 -1.1430 0.4128];

// =============================
// Respostas ao impulso
// =============================

imp = zeros(1, N);
imp(1) = 1;

// Resposta ao impulso FIR
h_fir_resp = filter(h_fir, 1, imp);

// Resposta ao impulso IIR
h_iir_resp = filter(b_iir, a_iir, imp);

// =============================
// Resposta em frequência
// =============================

H_fir = abs(fft(h_fir_resp));
H_iir = abs(fft(h_iir_resp));

// Conversão para dB
H_fir_db = 20*log10(H_fir + 0.000001);
H_iir_db = 20*log10(H_iir + 0.000001);

// Eixo de frequência
f = (0:N-1)*(fs/N);

// Apenas metade do espectro
metade = 1:N/2;

// =============================
// Gráfico comparativo único
// =============================

figure(1);
clf();

plot(f(metade), H_fir_db(metade), "b");
plot(f(metade), H_iir_db(metade), "r");

xgrid();
title("Resposta em frequência: FIR x IIR passa-baixa");
xlabel("Frequência (Hz)");
ylabel("Magnitude (dB)");
legend("Filtro FIR", "Filtro IIR Butterworth aproximado");
