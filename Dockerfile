FROM python:3.10

WORKDIR /app

RUN apt-get update && apt-get install -y git-lfs \
    && git lfs install

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN git lfs pull

CMD ["python", "app.py"]