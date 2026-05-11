#include <iostream>
#include "../src/bib.hpp"

// Testes para fatorial
int test_fatorial() {
    int falhas = 0;
    if (fatorial(0) != 1) {
        std::cerr << "ERRO: fatorial(0) deveria ser 1, retornou " << fatorial(0) << std::endl;
        falhas++;
    }
    if (fatorial(1) != 1) {
        std::cerr << "ERRO: fatorial(1) deveria ser 1, retornou " << fatorial(1) << std::endl;
        falhas++;
    }
    if (fatorial(5) != 120) {
        std::cerr << "ERRO: fatorial(5) deveria ser 120, retornou " << fatorial(5) << std::endl;
        falhas++;
    }
    if (fatorial(-3) != -1) {
        std::cerr << "ERRO: fatorial(-3) deveria ser -1, retornou " << fatorial(-3) << std::endl;
        falhas++;
    }
    return falhas;
}

// Testes para potência
int test_potencia() {
    int falhas = 0;
    if (potencia(2, 3) != 8) {
        std::cerr << "ERRO: potencia(2,3) deveria ser 8, retornou " << potencia(2, 3) << std::endl;
        falhas++;
    }
    if (potencia(5, 0) != 1) {
        std::cerr << "ERRO: potencia(5,0) deveria ser 1, retornou " << potencia(5, 0) << std::endl;
        falhas++;
    }
    if (potencia(0, 5) != 0) {
        std::cerr << "ERRO: potencia(0,5) deveria ser 0, retornou " << potencia(0, 5) << std::endl;
        falhas++;
    }
    if (potencia(2, -1) != -1) {
        std::cerr << "ERRO: potencia(2,-1) deveria ser -1, retornou " << potencia(2, -1) << std::endl;
        falhas++;
    }
    return falhas;
}

int main() {
    int total_falhas = test_fatorial() + test_potencia();
    if (total_falhas == 0) {
        std::cout << "Todos os testes (fatorial e potência) PASSARAM!" << std::endl;
        return 0;
    } else {
        std::cerr << "Total de falhas: " << total_falhas << std::endl;
        return 1;
    }
}