# Project Template

Modern Python project template featuring FastAPI, pytest, ruff, and black. Uses the `src/` layout with configuration centralized in `pyproject.toml`.

## Getting Started

1. Create a virtual environment and activate it.
2. Install dependencies with extras for development and testing:
   ```bash
   pip install -e .[dev,test]
   ```
3. Run the API locally:
   ```bash
   uvicorn project_template.application:app --reload
   ```

## Testing

Run the test suite with:
```bash
pytest
```

## Code Quality

- Format code: `black .`
- Lint and import sort: `ruff check .` and `ruff check --fix .`
# python-project-template
