# Makefile for OCaml implementation

OCAMLOPT = ocamlopt
OCAMLC = ocamlc
TARGET = statistics
SRC = statistics.ml

all: $(TARGET)

$(TARGET): $(SRC)
	@if command -v $(OCAMLOPT) > /dev/null 2>&1; then \
		echo "Compiling with ocamlopt (native code)..."; \
		$(OCAMLOPT) -o $(TARGET) $(SRC); \
	elif command -v $(OCAMLC) > /dev/null 2>&1; then \
		echo "Compiling with ocamlc (bytecode)..."; \
		$(OCAMLC) -o $(TARGET) $(SRC); \
	else \
		echo "Error: OCaml compiler not found"; \
		exit 1; \
	fi

clean:
	rm -f $(TARGET) *.cmi *.cmx *.cmo *.o

test: $(TARGET)
	@echo "=== Test 1: Default Dataset ==="
	./$(TARGET)
	@echo ""
	@echo "=== Test 2: Even-sized Dataset ==="
	./$(TARGET) 1 2 3 4 5 6 7 8 9 10
	@echo ""
	@echo "=== Test 3: Multiple Modes ==="
	./$(TARGET) 10 10 20 20 30 30

.PHONY: all clean test
