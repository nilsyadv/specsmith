# Adapter: Python

## Detect
`pyproject.toml`, `requirements.txt`, `setup.py`, `*.py`.

## Tooling
| Purpose | Command |
|---|---|
| Format | `ruff format .` or `black .` |
| Lint / static analysis | `ruff check .`; types: `mypy .` or `pyright` |
| Test | `pytest` |
| Test with coverage | `pytest --cov` |
| Build | `python -m build` |
| Dependency audit | `pip-audit` |

Use the project's virtualenv/uv/poetry setup; never install globally.

## Style and naming
- PEP 8: `snake_case` functions/vars, `PascalCase` classes, `UPPER_CASE` constants.
- Type hints on public functions; `dataclass`/`pydantic` for structured data.
- Docstrings on public APIs. Import order: stdlib, third-party, local.

## Errors
- Raise specific exceptions; define domain exception classes. Never bare `except:`; catch narrow types.
- Chain with `raise NewError("context") from err`. No `except Exception: pass`.
- Use `with` for files, locks, connections.

## Testing
- `pytest` with fixtures and `@pytest.mark.parametrize`. `tmp_path`, `monkeypatch`, `freezegun`/injected clock.
- Fakes over `unittest.mock` where practical; `autospec=True` when mocking.

## Concurrency
- `asyncio` for I/O-bound (never block the event loop), processes for CPU-bound (GIL).
- Use `asyncio.timeout`, cancel tasks properly, `gather` with care for exceptions.

## Security
- Parameterized queries; never `eval`/`exec` on input; no `pickle` on untrusted data; `yaml.safe_load`.
- `subprocess` with list args, `shell=False`. `secrets` module for tokens.

## Common pitfalls
- Mutable default arguments. Late-binding closures in loops. Naive vs aware datetimes (use UTC aware).
- Catching too broadly. Implicit string/bytes mixing. Circular imports.
