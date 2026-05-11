#include <iostream>
#include "../src/bib.hpp"   // vamos criar este header em breve

int main() {
    int falhas = 0;

    if (fatorial(0) != 1) {
        std::cerr << "Teste falhou: fatorial(0) deveria ser 1" << std::endl;
        falhas++;
    }
    if (fatorial(1) != 1) {
        std::cerr << "Teste falhou: fatorial(1) deveria ser 1" << std::endl;
        falhas++;
    }
    if (fatorial(5) != 120) {
        std::cerr << "Teste falhou: fatorial(5) deveria ser 120" << std::endl;
        falhas++;
    }
    if (fatorial(-3) != -1) {
        std::cerr << "Teste falhou: fatorial(-3) deveria ser -1 (erro)" << std::endl;
        falhas++;
    }

    if (falhas == 0) {
        std::cout << "Todos os testes de fatorial passaram!" << std::endl;
        return 0;
    } else {
        std::cerr << falhas << " teste(s) falhou(aram)." << std::endl;
        return 1;
    }
}