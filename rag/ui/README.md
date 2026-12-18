# UI

## nginx.conf

```sh
(
  cd rag/ui
  envsubst '$UNSLOTH_TOKEN $UNSLOTH_IP' < nginx.conf.template > nginx.conf
)
```

## Web Server

```sh
docker run -it --rm -p 8000:80 \
  -v "$(pwd)/rag/ui/index.html:/usr/share/nginx/html/index.html:ro" \
  -v "$(pwd)/rag/ui/bg.jpg:/usr/share/nginx/html/bg.jpg:ro" \
  -v "$(pwd)/rag/mac/system-prompt.md:/usr/share/nginx/html/system-prompt.md:ro" \
  -v "$(pwd)/rag/ui/nginx.conf:/etc/nginx/conf.d/default.conf:ro" \
  nginx:alpine


container run --rm -it --name adder-ui \
  -p 8000:80 \
  -v "$(pwd)/rag/ui/index.html:/usr/share/nginx/html/index.html:ro" \
  -v "$(pwd)/rag/ui/bg.jpg:/usr/share/nginx/html/bg.jpg:ro" \
  -v "$(pwd)/rag/ui/professor.jpg:/usr/share/nginx/html/professor.jpg:ro" \
  -v "$(pwd)/rag/mac/system-prompt.md:/usr/share/nginx/html/system-prompt.md:ro" \
  -v "$(pwd)/rag/ui/nginx.conf:/etc/nginx/conf.d/default.conf:ro" \
  nginx:alpine
```
