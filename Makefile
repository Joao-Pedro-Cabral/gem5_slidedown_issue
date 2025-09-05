
# Compiler
CXX := riscv64-unknown-linux-musl-gcc
CXXFLAGS := -O2 -static -Wall -Wextra
BUILD_PATH := build
APP_BIN := app_bin

APP_PATH := $(BUILD_PATH)/$(APP_BIN)

# gem5
GEM5 := gem5.opt
GEM5_CONFIG := gem5_core.py

.PHONY: compile_without_segfault compile_with_segfault

compile_without_segfault:
	mkdir -p build
	$(CXX) $(CXXFLAGS) -o $(APP_PATH) main_without_segfault.c
	$(GEM5) -d $(BUILD_PATH) $(GEM5_CONFIG) $(APP_PATH)

compile_with_segfault:
	mkdir -p build
	$(CXX) $(CXXFLAGS) -o $(APP_PATH) main_with_segfault.c
	$(GEM5) -d $(BUILD_PATH) $(GEM5_CONFIG) $(APP_PATH)

