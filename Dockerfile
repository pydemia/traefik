FROM kennethreitz/httpbin

RUN apt-get update && apt-get install curl -y && apt-get clean && rm -rf /var/lib/apt/lists/*
