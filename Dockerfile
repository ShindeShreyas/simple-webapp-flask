FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install -y python3-flask && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY app.py /opt/app.py

ENV FLASK_APP=/opt/app.py

EXPOSE 5000

ENTRYPOINT ["python3", "-m", "flask", "run", "--host=0.0.0.0", "--port=5000"]
