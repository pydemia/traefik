# Resiliency for docker

* health-check and restart: docker-compose
* monitoring
* logging


Test Image: kennethreitz/httpbin

```bash
docker pull kennethreitz/httpbin
```

```dockerfile
RUN apt-get update && apt-get install curl && rm -rf /var/cache/apt/archives /var/lib/apt/lists/*.
```

```bash
docker build . -t httpbin
```

```bash
docker run -p 80:80 kennethreitz/httpbin
```


## health-check and restart

> restart: "no"
> restart: always
> restart: on-failure
> restart: on-failure:3
> restart: unless-stopped
> no: The default restart policy. It does not restart the container under any circumstances.
> always: The policy always restarts the container until its removal.
> on-failure[:max-retries]: The policy restarts the container if the exit code indicates an error. Optionally, limit the number of restart retries the Docker daemon attempts.
> unless-stopped: The policy restarts the container irrespective of the exit code but stops restarting when the service is stopped or removed.



docker-compose.yaml:

```yaml
version: '3.8'
name: model
services:
  app1:
    image: kennethreitz/httpbin
    ports:
      - "1111:80"
    restart: always
    healthcheck:
      test: curl -f http://localhost:80 || exit 1
  app2:
    image: kennethreitz/httpbin
    ports:
      - "1112:80"
    restart: always
    healthcheck:
      test: curl -f http://localhost:80 || exit 1
```

```bash
docker compose up -d
docker compose down
```

* http://localhost:1111
* http://localhost:1112


test: healthcheck

`test: curl -f http://localhost:80 || kill 1` -> `test: curl -f http://localhost:81 || kill 1`

![healthcheck-and-restart](healthcheck-and-restart.png)
![healthcheck-without-restart](healthcheck-without-restart.png)



```bash
docker run -d --restart unless-stopped redis
```


```bash
docker exec -it 07d7bfa6c675 bash
kill 1
```

# 

```bash
docker pull --platform linux/amd64 fluent/fluent-bit
docker pull --platform linux/amd64 cr.fluentbit.io/fluent/fluent-bit
docker pull --platform linux/amd64 elasticsearch:7.6.2

```

```bash
brew install fluent-bit

fluent-bit -c fluent-bit-cmd.conf
```
