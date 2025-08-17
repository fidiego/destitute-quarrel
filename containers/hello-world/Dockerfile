FROM python:3.13

RUN apt update

WORKDIR /app
COPY . /app
RUN pip install uv
RUN uv sync
CMD ["uv", "run", "fastapi", "run"]
