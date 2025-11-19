# Makefile for C implementation

CC = gcc
CFLAGS = -std=c99 -Wall -Wextra -O2
TARGET = statistics
SRC = statistics.c

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRC)

clean:
	rm -f $(TARGET)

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
