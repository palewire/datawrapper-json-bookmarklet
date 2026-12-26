UV := uv run
PYTHON := python -W ignore -m

serve:
	@rm -rf docs/_build
	@cd docs && $(UV) make livehtml

.PHONY: serve

install:
	uv sync --all-groups

lint:
	uv run pre-commit run --all-files

build:
	uv run sphinx-build -W --keep-going -b html docs docs/_build

check: lint build

.PHONY: install lint build check
