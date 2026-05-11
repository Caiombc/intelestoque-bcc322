# Compilador
CXX = g++

# Flags de compilação
CXXFLAGS = -Wall -Wextra -Iinclude -I.

# Diretórios
SRC_DIR = src
BIN_DIR = bin

# Lista todos os arquivos .cpp dentro de SRC_DIR
SOURCES = $(wildcard $(SRC_DIR)/*.cpp)
# Converte cada .cpp em um .o dentro de BIN_DIR
OBJECTS = $(SOURCES:$(SRC_DIR)/%.cpp=$(BIN_DIR)/%.o)

# Nome do executável principal
TARGET = $(BIN_DIR)/main

# Alvo padrão
all: $(BIN_DIR) $(TARGET)

# Cria a pasta bin/ se não existir
$(BIN_DIR):
	mkdir -p $(BIN_DIR)

# Linkagem: gera o executável a partir de todos os .o
$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) $^ -o $@

# Compilação: cada .cpp vira um .o dentro de bin/
$(BIN_DIR)/%.o: $(SRC_DIR)/%.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Limpeza: remove a pasta bin/ inteira
clean:
	rm -rf $(BIN_DIR)

# Declara alvos que não são arquivos
.PHONY: all clean

# Configuração para os testes
TEST_SRC   = test/test_regressivo.cpp
TEST_OBJ   = $(BIN_DIR)/test_fatorial.o
TEST_TARGET = $(BIN_DIR)/testeRegressivo
BIB_OBJ    = $(BIN_DIR)/bib.o

# Adiciona BIB_OBJ à lista de objetos do programa principal (se main.cpp usar bib)
# Por enquanto, main.cpp não usa bib, mas vamos deixar preparado
OBJECTS += $(BIB_OBJ)

# Regra para compilar bib.cpp (se existir)
$(BIB_OBJ): $(SRC_DIR)/bib.cpp $(SRC_DIR)/bib.hpp
	$(CXX) $(CXXFLAGS) -c $(SRC_DIR)/bib.cpp -o $@

# Regra para compilar o teste
$(TEST_OBJ): $(TEST_SRC) $(SRC_DIR)/bib.hpp
	$(CXX) $(CXXFLAGS) -c $(TEST_SRC) -o $@

# Linkagem do executável de teste
$(TEST_TARGET): $(TEST_OBJ) $(BIB_OBJ)
	$(CXX) $(CXXFLAGS) $^ -o $@

# Atualiza o alvo all para gerar também o teste
all: $(BIN_DIR) $(TARGET) $(TEST_TARGET)

