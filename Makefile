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
