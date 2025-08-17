FROM python:3.13

RUN apt update
RUN pip install uv

WORKDIR /app
COPY . /app/
RUN uv sync
CMD ["uv", "run", "fastapi", "run"]
