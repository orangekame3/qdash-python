# QDash Client Makefile (Task wrapper)
# This provides familiar make commands that call Task internally

.PHONY: help setup generate regenerate regen clean format info update check

# Default target
help:
	@echo "QDash Client Generator (powered by Task)"
	@echo ""
	@echo "Available commands:"
	@echo "  make generate     - Generate/regenerate client"
	@echo "  make update      - Update client if API changed"
	@echo "  make clean       - Clean generated files"
	@echo "  make setup       - Install dependencies"
	@echo "  make info        - Show project information"
	@echo "  make check       - Check OpenAPI spec accessibility"
	@echo ""
	@echo "Task commands (recommended):"
	@echo "  task --list      - Show all available tasks"
	@echo "  task regenerate  - Generate client"
	@echo "  task update      - Update if changed"

setup:
	@task setup

generate: regenerate

regenerate:
	@task regenerate

regen:
	@task regenerate

clean:
	@task clean

format:
	@task format

info:
	@task info

update:
	@task update

check:
	@task check-spec

# Show Task list
list:
	@task --list