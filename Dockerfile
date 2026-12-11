FROM python:3.11-slim
WORKDIR /app
COPY main.py .
COPY server.py .
COPY demon .
RUN chmod +x demon || true
RUN pip install flask
CMD ["python3", "server.py"]
