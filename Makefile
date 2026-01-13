DEVICE ?= fr165
KEY = ~/.Garmin/developer_key
APP_NAME = Watch01

.PHONY: clean build run fresh kill-simulator

kill-simulator:
	@echo "Killing simulator..."
	killall simulator || true

clean: kill-simulator
	@echo "Cleaning build artifacts..."
	rm -rf bin/ build/
	find . -name "*.prg" -delete
	find . -name "*.iq" -delete

build:
	@echo "Building..."
	monkeyc -o build/$(APP_NAME).prg -f monkey.jungle -y $(KEY) -d $(DEVICE) -w


run: build
	@echo "Running in simulator..."
	pgrep simulator >/dev/null || connectiq &
	sleep 2
	monkeydo build/$(APP_NAME).prg $(DEVICE)

clean-storage: clean
	@echo "Cleaning simulator storage..."
	rm -rf /tmp/com.garmin.connectiq/* 
	rm -rf ~/.Garmin/ConnectIQ/Devices/$(DEVICE)/APPS/*

fresh: clean clean-storage build run
	@echo "Fresh build complete!"