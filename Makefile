CC       ?= gcc
CFLAGS   ?= -std=c11 -Wall -Wextra -Wpedantic -Wconversion -Wshadow -O2
CPPFLAGS ?= -Isrc
DEPFLAGS  = -MMD -MP

SRC := $(wildcard src/*.c)
OBJ := $(SRC:.c=.o)
DEP := $(OBJ:.o=.d)
BIN := bin/eventos
TESTES := 01 02 03 04 05

.PHONY: all clean test

all: $(BIN)

$(BIN): $(OBJ) | bin
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(OBJ) $(LDLIBS)

bin:
	mkdir -p $@

src/%.o: src/%.c
	$(CC) $(CPPFLAGS) $(CFLAGS) $(DEPFLAGS) -c -o $@ $<

test: $(BIN)
	@set -e; for t in $(TESTES); do \
		./$(BIN) < testes/t$$t.in > /tmp/eventos-$$t.out; \
		if diff -u testes/t$$t.out /tmp/eventos-$$t.out; then \
			echo "t$$t: OK"; \
		else echo "t$$t: FALHOU"; exit 1; fi; \
	done

clean:
	rm -f $(OBJ) $(DEP) $(BIN)

-include $(DEP)
