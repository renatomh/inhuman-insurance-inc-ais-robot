# Cross-platform environment variable setting
ifeq ($(OS),Windows_NT)
    # Windows Command Prompt syntax
    SET_ENV = set RC_WORKITEM_INPUT_PATH=./output/work-items-out/workitems.json &&
else
    # Unix-like systems (Linux, macOS, Git Bash on Windows)
    SET_ENV = RC_WORKITEM_INPUT_PATH=./output/work-items-out/workitems.json
endif

produce:
	rcc run -t "Produce data"

consume:
	$(SET_ENV) rcc run -t "Consume data"

.PHONY: produce consume
