# UI

## nginx.conf

```sh
envsubst '$UNSLOTH_TOKEN $UNSLOTH_IP' < nginx.conf.template > nginx.conf
```

## Web Server

```sh
docker run -it --rm -p 8000:80 \
  -v "$(pwd)/index.html:/usr/share/nginx/html/index.html:ro" \
  -v "$(pwd)/bg.jpg:/usr/share/nginx/html/bg.jpg:ro" \
  -v "$(pwd)/nginx.conf:/etc/nginx/conf.d/default.conf:ro" \
  nginx:alpine

container run -it --rm --name adder-ui \
  -p 8000:80 \
  -v "$(pwd)/index.html:/usr/share/nginx/html/index.html:ro" \
  -v "$(pwd)/bg.jpg:/usr/share/nginx/html/bg.jpg:ro" \
  -v "$(pwd)/nginx.conf:/etc/nginx/conf.d/default.conf:ro" \
  nginx:alpine
```
