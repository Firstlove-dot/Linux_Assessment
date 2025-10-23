#!/bin/bash

# -----------------------------
# Docker Setup: MySQL + WordPress
# -----------------------------

# Pull Docker images
echo "Pulling MySQL and WordPress images..."
docker pull mysql:8.0
docker pull wordpress:latest

# Run MySQL container
echo "Running MySQL container..."
docker run -d \
  --name wordpress-db \
  -e MYSQL_ROOT_PASSWORD=MySecretPass123 \
  -e MYSQL_DATABASE=wordpress \
  -e MYSQL_USER=wpuser \
  -e MYSQL_PASSWORD=wpuserpass \
  -v wordpress-db-data:/var/lib/mysql \
  mysql:8.0

# Run WordPress container
echo "Running WordPress container..."
docker run -d \
  --name wordpress-app \
  --link wordpress-db:mysql \
  -p 80:80 \
  -e WORDPRESS_DB_HOST=wordpress-db:3306 \
  -e WORDPRESS_DB_USER=wpuser \
  -e WORDPRESS_DB_PASSWORD=wpuserpass \
  -e WORDPRESS_DB_NAME=wordpress \
  wordpress:latest

# Display running containers
echo "Currently running containers:"
docker ps

# Display info to access WordPress
echo "You can access WordPress at: http://<YOUR-EC2-PUBLIC-IP>/"
