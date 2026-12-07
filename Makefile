SKILLS_DIR ?= $(HOME)/.agents/skills
SKILLS := $(patsubst %/SKILL.md,%,$(wildcard */SKILL.md))

.PHONY: check format test lint install

install:
	@set -e; for skill in $(SKILLS); do \
		mkdir -p "$(SKILLS_DIR)/$$skill"; \
		cp -R "$$skill/." "$(SKILLS_DIR)/$$skill/"; \
	done

check: lint test
	uv run ty check .

lint:
	uv run ruff check .
	uv run ruff format --check .

format:
	uv run ruff format .

test:
	uv run pytest
