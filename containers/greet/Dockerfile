FROM python:3.13

RUN apt update

RUN pip install uv

RUN uv sync

CMD ["uv", "run", "python", "main"]

