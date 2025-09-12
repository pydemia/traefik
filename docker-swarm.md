# Swarm mode

```bash
docker swarm init
```


```bash
docker service create --name httpbin httpbin
docker service rm httpbin
```


```bash
docker stack deploy --compose-file docker-compose.yaml httpbin #httpbin
docker stack rm httpbin
```