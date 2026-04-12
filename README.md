# Docker_localhosted_website

## Dockerizing and Running the Project

This guide covers how to build a Docker image for this project, tag and push it to Docker Hub, and run it using Docker containers and volumes.

## 1. Build the Docker Image

```bash
docker build -t big-star-collectibles:app_version.
```

## 2. Tag the Image for Docker Hub

Replace `your-dockerhub-username` with your Docker Hub username:

```bash
docker tag big-star-collectibles:app_version your-dockerhub-username/big-star-collectibles:app_version
```

## 3. Push the Image to Docker Hub

```bash
docker push your-dockerhub-username/big-star-collectibles:app_version
```

## 4. Run the Container

```bash
docker run -it -d -p 5000:5000 your-dockerhub-username/big-star-collectibles:latest
```

---

## Docker Volume Commands

### Create a Docker Volume

```bash
docker volume create big-star-collectibles-vol
```

### List Docker Volumes

```bash
docker volume ls
```

### Inspect the Volume

```bash
docker volume inspect big-star-collectibles-vol
```

### Run Container with Volume Mounted

```bash
docker run -it -d -p 5000:5000 -v big-star-collectibles-vol:/app/data your-dockerhub-username/big-star-collectibles:app_version
```

### Remove the Volume

```bash
docker volume rm big-star-collectibles-vol
```

### Run Container with Local Directory Bind Mount

```bash
docker run -it -d -p 5000:5000 --mount type=bind,source="/home/zonzo/test",target=/app/data zonzoce/big-star-collectibles:v1.0
```

---

## Tags & Labels

When building your image, you can add labels for metadata:

```dockerfile
LABEL maintainer="Your Name <your.email@example.com>"
LABEL version="1.0"
LABEL description="Big Star Collectibles web app"
```

Add these to your `dockerfile` as needed.

---

**Replace `your-dockerhub-username` with your actual Docker Hub username throughout the commands.**
