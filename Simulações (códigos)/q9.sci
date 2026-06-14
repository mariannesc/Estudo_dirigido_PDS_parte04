// Questão 9 - Comparação do atraso de grupo de filtros digitais

clear;
clc;
clf();

// ========================================
// Parâmetros
// ========================================

fs = 850;              // Frequência de amostragem (Hz)
fc = 105;              // Frequência de corte aproximada (Hz)
N = 1024;              // Número de pontos da FFT

fc_norm = fc/(fs/2);

// ========================================
// Filtro FIR passa-baixa
// ========================================

ordem_fir = 44;

// Projeto FIR com janela de Hamming
h_fir = wfir("lp", ordem_fir + 1, fc_norm, "hm", [0 0]);

// ========================================
// Filtro IIR passa-baixa
// Butterworth aproximado de 2ª ordem
// ========================================

b_iir = [0.0675 0.1349 0.0675];
a_iir = [1 -1.1430 0.4128];

// ========================================
// Respostas ao impulso
// ========================================

imp = zeros(1, N);
imp(1) = 1;

// Resposta ao impulso do FIR
resp_fir = filter(h_fir, 1, imp);

// Resposta ao impulso do IIR
resp_iir = filter(b_iir, a_iir, imp);

// ========================================
// Resposta em frequência
// ========================================

H_fir = fft(resp_fir);
H_iir = fft(resp_iir);

// Fase dos filtros
fase_fir = atan(imag(H_fir), real(H_fir));
fase_iir = atan(imag(H_iir), real(H_iir));

// ========================================
// Correção simples da descontinuidade da fase
// ========================================

for k = 2:N
    if fase_fir(k) - fase_fir(k-1) > %pi then
        fase_fir(k:$) = fase_fir(k:$) - 2*%pi;
    elseif fase_fir(k) - fase_fir(k-1) < -%pi then
        fase_fir(k:$) = fase_fir(k:$) + 2*%pi;
    end

    if fase_iir(k) - fase_iir(k-1) > %pi then
        fase_iir(k:$) = fase_iir(k:$) - 2*%pi;
    elseif fase_iir(k) - fase_iir(k-1) < -%pi then
        fase_iir(k:$) = fase_iir(k:$) + 2*%pi;
    end
end

// ========================================
// Cálculo do atraso de grupo
// atraso = - d(fase) / d(omega)
// ========================================

omega = 2*%pi*(0:N-1)/N;

atraso_fir = -diff(fase_fir)./diff(omega);
atraso_iir = -diff(fase_iir)./diff(omega);

// Eixo de frequência em Hz
f = (0:N-1)*(fs/N);
f_atraso = f(1:N-1);

// Apenas metade positiva do espectro
metade = 1:N/2;

// ========================================
// Gráfico comparativo único
// ========================================

figure(1);
clf();

plot(f_atraso(metade), atraso_fir(metade), "b");
plot(f_atraso(metade), atraso_iir(metade), "r");

xgrid();

title("Comparação do atraso de grupo: FIR x IIR");
xlabel("Frequência (Hz)");
ylabel("Atraso de grupo (amostras)");

legend("Filtro FIR", "Filtro IIR Butterworth aproximado");
