// Questão 10 - Aplicação prática: filtragem de vibrações mecânicas

clear;
clc;
clf();

// ========================================
// 1. Parâmetros da simulação
// ========================================

fs = 1234;              // Frequência de amostragem (Hz)
t = 0:1/fs:0.8;         // Tempo de aquisição: 0,8 s

// Frequências do sinal
f_vib = 13;             // Vibração fundamental do motor (Hz)
f_ruido = 456;          // Ruído de alta frequência (Hz)

// ========================================
// 2. Geração do sinal do sensor
// ========================================

// Sinal útil: vibração principal da máquina
sinal_puro = sin(2*%pi*f_vib*t);

// Ruído de alta frequência
ruido = 0.6*sin(2*%pi*f_ruido*t);

// Sinal medido pelo sensor
sinal_contaminado = sinal_puro + ruido;

// ========================================
// 3. Projeto do filtro FIR passa-baixa
// ========================================

ordem = 64;             // Ordem do filtro FIR
fc = 55;                // Frequência de corte (Hz)

// Frequência normalizada em relação à frequência de Nyquist
fc_norm = fc/(fs/2);

// Filtro FIR passa-baixa com janela de Hamming
h = wfir("lp", ordem + 1, fc_norm, "hm", [0 0]);

// ========================================
// 4. Aplicação do filtro
// ========================================

// Filtragem do sinal contaminado
sinal_filtrado = filter(h, 1, sinal_contaminado);

// ========================================
// 5. Análise espectral
// ========================================

N = length(t);
f = (0:N-1)*(fs/N);

espectro_original = abs(fft(sinal_contaminado));
espectro_filtrado = abs(fft(sinal_filtrado));

metade = 1:floor(N/2);

// ========================================
// 6. Visualização dos resultados
// ========================================

figure(1);
clf();

// Gráfico no domínio do tempo
subplot(2,1,1);

plot(t, sinal_contaminado, "r");
plot(t, sinal_filtrado, "b");

xgrid();
title("Domínio do tempo: vibração medida pelo sensor");
xlabel("Tempo (s)");
ylabel("Amplitude");
legend("Sinal contaminado", "Sinal filtrado");

// Gráfico no domínio da frequência
subplot(2,1,2);

plot(f(metade), espectro_original(metade), "r");
plot(f(metade), espectro_filtrado(metade), "b");

xgrid();
title("Domínio da frequência: espectro do sinal");
xlabel("Frequência (Hz)");
ylabel("Magnitude");
legend("Espectro original", "Espectro filtrado");
