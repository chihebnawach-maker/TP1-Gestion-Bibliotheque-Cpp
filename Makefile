
# ==========================================
# Makefile - TP1 Gestion Bibliotheque
# ==========================================

# 1. Compilateur
CXX = g++

# 2. Options de compilation
CXXFLAGS = -std=c++17 -Wall -Wextra -Wpedantic -Iinclude

# 3. Dossiers
BUILD_DIR = build

# 4. Application principale
TARGET = $(BUILD_DIR)/bibliotheque.exe

APP_SOURCES = app/main.cpp $(wildcard src/*.cpp)

# 5. Classes a tester
TEST_CLASSES = Date Auteur Livre Lecteur Emprunt Bibliotheque

TEST_TARGETS = $(addprefix test_,$(TEST_CLASSES))

CLASS_SOURCES = $(wildcard src/*.cpp)


# ==========================================
# APPLICATION PRINCIPALE
# ==========================================

all: $(TARGET)

$(TARGET): $(APP_SOURCES)
	$(CXX) $(CXXFLAGS) $^ -o $@


# ==========================================
# TESTS UNITAIRES
# ==========================================

# Compilation d'un test individuel
$(BUILD_DIR)/test_%.exe: tests/test_%.cpp $(CLASS_SOURCES)
	$(CXX) $(CXXFLAGS) $^ -o $@

# Compilation et execution d'un test individuel
test_%: $(BUILD_DIR)/test_%.exe
	./$<

# Execution de tous les tests
tests: $(TEST_TARGETS)


# ==========================================
# NETTOYAGE
# ==========================================

clean:
	$(RM) $(TARGET) $(BUILD_DIR)/*.exe


# Cibles qui ne sont pas des fichiers
.PHONY: all clean tests $(TEST_TARGETS)
