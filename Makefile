export SHELL=/bin/bash

TOP := test

BUILD_DIR := $(CURDIR)/build
LOG_DIR := $(CURDIR)/log

FILELIST += $(shell find $(CURDIR)/interface -name "*.sv")
FILELIST += $(shell find $(CURDIR)/source -name "*.sv")
FILELIST += $(shell find $(CURDIR)/testbench -name "*.sv")

$(BUILD_DIR) $(LOG_DIR):
	@echo -e "\033[1;33m>\033[0m Creating $@ directory..."
	@mkdir -p $@
	@echo "*" > $@/.gitignore

$(BUILD_DIR)/simulation.out:
	@make -s $(BUILD_DIR)
	@make -s $(LOG_DIR)
	@echo -e "\033[1;33m>\033[0m Compiling $(TOP)..."
	@iverilog -g2012 -s $(TOP) -o $(BUILD_DIR)/simulation.out $(FILELIST) \
		-log $(LOG_DIR)/iverilog_$(shell date +%Y%m%d_%H%M%S).log

.PHONY: run
run:
	@make -s $(BUILD_DIR)/simulation.out
	@echo -e "\033[1;33m>\033[0m Running $(TOP)..."
	@vvp $(BUILD_DIR)/simulation.out

.PHONY: clean
clean:
	@rm -rf $(BUILD_DIR) $(LOG_DIR)
	@echo -e "\033[1;33m>\033[0m Cleaned $(BUILD_DIR) and $(LOG_DIR) directories.