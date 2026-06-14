// Questão 5 - Polos, zeros e estabilidade de um filtro IIR


clear;
clc;
clf();

// ========================================
// Filtro IIR passa-baixa
// ========================================

// Coeficientes de um filtro Butterworth de 2ª ordem
b = [0.0675 0.1349 0.0675];
a = [1 -1.1430 0.4128];

// ========================================
// Cálculo dos polos e zeros
// ========================================

// Zeros do numerador
zeros_filtro = roots(b);

// Polos do denominador
polos_filtro = roots(a);

// ========================================
// Circunferência unitária
// ========================================

theta = linspace(0, 2*%pi, 400);

xc = cos(theta);
yc = sin(theta);

// ========================================
// Gráfico polos e zeros
// ========================================

figure(1);
clf();

plot(xc, yc, "k"); // círculo unitário

// Zeros (círculos)
plot(real(zeros_filtro), imag(zeros_filtro), "bo");

// Polos (xis)
plot(real(polos_filtro), imag(polos_filtro), "rx");

xgrid();

title("Diagrama de Polos e Zeros");
xlabel("Parte Real");
ylabel("Parte Imaginária");

legend("Círculo Unitário", "Zeros", "Polos");

// Ajuste dos limites
a = gca();
a.data_bounds = [-1.2 -1.2; 1.2 1.2];
