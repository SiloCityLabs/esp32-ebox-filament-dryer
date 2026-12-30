.PHONY: help setup config build flash config-c6 build-c6 flash-c6
SHELL := /bin/bash

# XIAO ESP32-C3
CONFIG_PATH = config.yaml
BUILD_NAME = esp32-ebox-lite

# XIAO ESP32-C6
CONFIG_PATH_C6 = config-c6.yaml
BUILD_NAME_C6 = esp32-ebox-lite-c6

# The default target will display help
help:
	@echo "Available targets:"
	@echo
	@grep -E '^[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'
	@echo

setup: ## Setup the environment
	rm -rf .venv && \
	python3 -m venv .venv && \
	source .venv/bin/activate && \
	pip install esphome

config: ## Generate the configuration (C3)
	source .venv/bin/activate && \
	esphome config $(CONFIG_PATH)

build: ## Build the firmware (C3)
	source .venv/bin/activate && \
	esphome compile $(CONFIG_PATH)
	cp .esphome/build/$(BUILD_NAME)/build/firmware.factory.bin firmware.bin

flash: ## Flash the firmware to test device (C3)
	source .venv/bin/activate && \
	esphome upload $(CONFIG_PATH) --device /dev/ttyACM0

config-c6: ## Generate the configuration (C6)
	source .venv/bin/activate && \
	esphome config $(CONFIG_PATH_C6)

build-c6: ## Build the firmware (C6)
	source .venv/bin/activate && \
	esphome compile $(CONFIG_PATH_C6)
	cp .esphome/build/$(BUILD_NAME_C6)/build/firmware.factory.bin firmware-c6.bin

flash-c6: ## Flash the firmware to test device (C6)
	source .venv/bin/activate && \
	esphome upload $(CONFIG_PATH_C6) --device /dev/ttyACM0
