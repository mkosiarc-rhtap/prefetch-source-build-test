FROM registry.access.redhat.com/ubi9/python-311:latest

WORKDIR /opt/app-root/src

COPY go.mod go.sum ./
COPY cmd ./cmd
COPY internal ./internal

COPY requirements.txt ./requirements.txt
COPY extra/requirements.txt ./extra/requirements.txt
COPY app.py ./app.py
COPY extra ./extra

RUN python3 -m pip install --no-cache-dir --only-binary=:all: -r requirements.txt -r extra/requirements.txt

CMD ["python3", "app.py"]
