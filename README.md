# py-toml-hatch ⚠️

`pyproject.toml` using the **Hatch / hatchling** build backend, declaring
**fastapi**.

## Expected on deploy
**Framework=FastAPI** (the `.toml` is sniffed and contains `fastapi`). The ⚠️
is for the build side: observe whether the buildpack is compatible with the
**`hatchling` build backend** (wheel target configured for the single `main.py`
module). Served via the committed `Procfile`.

## Run
```bash
python -m venv .venv && . .venv/bin/activate
pip install fastapi==0.138.0 uvicorn==0.49.0   # or: pip install .
python main.py
```
