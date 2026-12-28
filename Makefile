
VENV = .venv
PYTHON = $(VENV)/bin/python
UV = uv

all: install run

venv:
	$(UV) venv --allow-existing $(VENV)

install: venv
	$(UV) pip install --python $(PYTHON) numpy flake8 mypy

run:
	$(PYTHON) main.py

debug:
	$(PYTHON) -m pdb main.py

clean:
	rm -rf $(VENV) __pycache__ .mypy_cache .pytest_cache
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete

lint:
	$(VENV)/bin/flake8 .
	$(VENV)/bin/mypy . --warn-return-any --warn-unused-ignores --ignore-missing-imports --disallow-untyped-defs --check-untyped-defs

lint-strict:
	$(VENV)/bin/flake8 .
	$(VENV)/bin/mypy . --strict

.PHONY: all venv install run debug clean lint lint-strict

