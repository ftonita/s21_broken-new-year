FROM --platform=linux/amd64 python:3.11-slim

RUN apt-get update && apt-get install -y \
    default-jdk \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
RUN pip install jpype1

COPY s21_parrot.txt ./
COPY main.py ./
COPY src/s21_Decoder.java ./
COPY lib/libs21_hash.so ./

RUN mkdir -p build && javac -d build s21_Decoder.java

CMD ["python", "main.py"]
