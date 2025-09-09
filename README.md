# Traefik

See: https://github.com/traefik/traefik


Sample config: traefik_config.toml


```bash
# binary
./traefik --configFile=traefik_config.toml

# docker
docker run -d -p 8080:8080 -p 80:80 \
    -v $PWD/traefik_config.yml:/etc/traefik/traefik.yml \
    -v /var/run/docker.sock:/var/run/docker.sock \
    traefik

```