import os

from fastapi import FastAPI

app = FastAPI()


@app.get("/")
def root():
    return {"msg": "py-toml-hatch"}


if __name__ == "__main__":
    import uvicorn

    uvicorn.run(app, host="0.0.0.0", port=int(os.environ.get("PORT", 8000)))
