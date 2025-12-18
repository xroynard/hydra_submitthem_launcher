# Modern Python development with uv
# For development: uv sync --all-groups && source .venv/bin/activate
# Or use: uv run <command>

.PHONY: help which test test_coverage format check_format mypy pylint lint pre_commit sync clean

help:
	@echo Available tasks:
	@echo "  which              - Show Python version"
	@echo "  test               - Run pytest"
	@echo "  test_coverage      - Run pytest with coverage"
	@echo "  format             - Format code with ruff"
	@echo "  check_format       - Check formatting without changes"
	@echo "  mypy               - Run type checking"
	@echo "  pylint             - Run linting"
	@echo "  lint               - Run mypy and pylint"
	@echo "  pre_commit         - Format and lint code"
	@echo "  sync               - Sync dependencies with uv"
	@echo "  clean              - Remove .venv"

which:
	uv run python --version

test:
	uv run pytest -n auto hydra_plugins tests

test_coverage:
	uv run pytest -v -n auto --cov=hydra_plugins --cov-report=html --cov-report=term --durations=10 hydra_plugins tests

format:
	uv run ruff format hydra_plugins tests example
	uv run ruff check --fix hydra_plugins tests example

check_format:
	uv run ruff format --check hydra_plugins tests example
	uv run ruff check hydra_plugins tests example

mypy:
	uv run mypy hydra_plugins

pylint:
	uv run pylint hydra_plugins

lint: mypy pylint

pre_commit: format lint

sync:
	uv sync --all-groups

clean:
	rm -rf .venv
