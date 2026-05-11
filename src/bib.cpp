#include "bib.hpp"

int fatorial(int n) {
    if (n < 0) return -1;
    int resultado = 1;
    for (int i = 2; i <= n; ++i) resultado *= i;
    return resultado;
}

int potencia(int base, int expoente) {
    if (expoente < 0) return -1;
    int resultado = 1;
    for (int i = 0; i < expoente; ++i) {
        resultado *= base;
    }
    return resultado;
}