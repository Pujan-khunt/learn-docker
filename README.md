## Serves static files from the public directory

## Prequistes
1. Install docker from [docker.com](https://docs.docker.com/engine/install)

## How to run?
```bash
docker run --name static-files-server \
-p 3000:12345 \
pujankhunt/static-files-server
```

Now visit http://localhost:3000/public/index.html
It will serve the index.html from the public directory
