from typing import Union

from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()


class Addition(BaseModel):
    a: int
    b: int


@app.get("/ping")
def ping():
    st
    return {"message": "pong"}


@app.post("/add")
def add(addition: Addition):
    return {"value": addition.a + addition.b}
