.PHONY: help install run freeze upgrade clean

VENV    := .venv
PYTHON  := $(VENV)/bin/python
URL     ?=

help:
	@echo "Targets:"
	@echo "  make install                 Create .venv and install dependencies"
	@echo "  make run URL=<youtube-url>   Download the URL as MP3 to ./downloads/"
	@echo "  make freeze                  Refresh requirements.txt"
	@echo "  make upgrade                 Upgrade yt-dlp to the latest version"
	@echo "  make clean                   Remove .venv/ and downloads/"

$(VENV):
	uv venv $(VENV)

install: $(VENV)
	uv pip install --python $(PYTHON) -r requirements.txt

run: install
	@if [ -z "$(URL)" ]; then \
		echo "Usage: make run URL=<youtube-url>"; exit 2; \
	fi
	$(PYTHON) download.py "$(URL)"

freeze:
	uv pip freeze --python $(PYTHON) > requirements.txt

upgrade: $(VENV)
	uv pip install --python $(PYTHON) --upgrade yt-dlp
	$(MAKE) freeze

clean:
	rm -rf $(VENV) downloads
