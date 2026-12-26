CC       ?= cc
CPPFLAGS += -Isrc -D_POSIX_C_SOURCE=200809L -MMD -MP
CFLAGS   ?= -std=c11 -Wall -Wextra -g
CFLAGS   += -pthread
LDFLAGS  += -pthread
LDLIBS   += -lcrypto

BIN   := build/observer
SRC   := $(shell find src -name '*.c')
OBJ   := $(SRC:%.c=build/%.o)
LIB   := $(filter-out build/src/main.o,$(OBJ))
TESTS := $(patsubst %.c,build/%,$(wildcard tests/test_*.c))

.PHONY: all test run clean

all: $(BIN)

$(BIN): $(OBJ)
	$(CC) $(LDFLAGS) $^ $(LDLIBS) -o $@

build/%.o: %.c
	@mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

build/tests/%: build/tests/%.o $(LIB)
	$(CC) $(LDFLAGS) $^ $(LDLIBS) -o $@

test: $(TESTS)
	@for t in $(TESTS); do ./$$t || exit 1; done

run: $(BIN)
	./$(BIN) daemon

clean:
	rm -rf build

.SECONDARY:

-include $(OBJ:.o=.d) $(TESTS:=.d)