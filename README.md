# Shadow Tech Docker

Modern Baccarat prediction app containerized with Docker.

## About

Shadow Tech is an intelligent baccarat prediction tool designed to help players make informed betting decisions. The app analyzes game patterns and historical data to provide real-time predictions for Player, Banker, or Tie outcomes. With its intuitive mobile-first interface and smart algorithm, Shadow Tech tracks your gaming session statistics and offers strategic insights to enhance your baccarat gameplay experience.

## Quick Start

### Using Docker Compose (Recommended)
```bash
docker-compose up -d
```

### Using Docker directly
```bash
# Build the image
docker build -t regie-algo .

# Run the container
docker run -d -p 8080:80 --name regie-algo regie-algo
```

## Access the App

Open your browser and navigate to:
- http://localhost:8812

## Commands

```bash
# Stop the app
docker-compose down

# View logs
docker-compose logs -f

# Rebuild and restart
docker-compose up -d --build
```

## Features

- ✨ Modern mobile-first design
- 🎯 Smart baccarat prediction algorithm
- 📱 Native app-inspired interface
- 🎨 Contemporary blue gradient theme
- 🔄 Real-time statistics tracking