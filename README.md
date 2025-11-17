#### Build the Docker image (from the directory containing Dockerfile)
```
docker build --platform linux/amd64,linux/arm64 \
-f Dockerfile.dev \
-t your-docker-id/parcel-tracker:v1 .
```


#### Run the container
```
docker run -it --rm your-docker-id/parcel-tracker:v1
```

#### Push the image to Docker Hub
```
docker push your-docker-id/parcel-tracker:v1
```
