.PHONY: all

all:
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "## Project Information" >> README.md
	@echo "" >> README.md
	@echo "This project is a Bash guessing game." >> README.md
	@echo "" >> README.md
	@echo "## Date and Time" >> README.md
	@echo "" >> README.md
	@echo "$$(date)" >> README.md
	@echo "" >> README.md
	@echo "## Lines of Code" >> README.md
	@echo "" >> README.md
	@echo "Number of lines: $$(wc -l < guessinggame.sh)" >> README.md