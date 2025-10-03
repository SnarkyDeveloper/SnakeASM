ASM_SRC := snake.asm
OUTPUT_DIR := build
OBJ := $(OUTPUT_DIR)/snake.o
BIN := $(OUTPUT_DIR)/snake
NASM := nasm
NASM_FLAGS := -f elf64
LD := ld
GLFW_LIB := -lglfw -lm -ldl -lpthread -lX11
GLFW_STATIC := -static

all: $(BIN)

$(OUTPUT_DIR):
	mkdir -p $(OUTPUT_DIR)

$(OBJ): $(ASM_SRC) | $(OUTPUT_DIR)
	$(NASM) $(NASM_FLAGS) -o $@ $<

$(BIN): $(OBJ)
	$(LD) -o $@ $^ -e _start -dynamic-linker /lib64/ld-linux-x86-64.so.2 $(GLFW_LIB)

clean:
	rm -f $(OBJ) $(BIN)
	rm -rf $(OUTPUT_DIR)