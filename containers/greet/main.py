from typing import Union

from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()


class Entity(BaseModel):
    name: str


@app.get("/ping")
def ping():
    st
    return {"message": "pong"}


@app.post("/greet")
def greet(entity: Entity):
    return {"message": f"we extend our greetings, {entity.name}"}
