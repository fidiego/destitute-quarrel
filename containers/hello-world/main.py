from typing import Union

from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()


@app.get("/ping")
def ping():
    st
    return {"message": "pong"}


@app.post("/hello-world")
def hello_world():
    return {"mesage": "hello-world"}
