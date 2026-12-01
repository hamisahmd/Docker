clear
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
clear
sudo apt remove $(dpkg --get-selections docker.io docker-compose docker-compose-v2 docker-doc docker-buildx podman-docker containerd runc | cut -f1)
clear
# Add Docker's official GPG key:
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
# Add the repository to Apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
docker --version
docker ps
sudo docker ps
sudo usermod -aG docker
id ubuntu
id
newgrp docker
id
docker ps
newgrp docker
sudo passwd ubuntu
newgrp docker
sudo reboot
docker ps
sudo usermod -aG docker ubuntu
newgrp docker
clear
docker run -d --name zoople nginx-1 -p 8081:80 ngginx:latest
8081
clear
docker run -d --name nginx1 -p 8081:80 nginx:latest
docker run -d --name nginx2 -p 8082:80 nginx:latest
docker ps
docker exec -it nginx1 bash
clear
mkdir sneakers
cd sneakers
vim index.html
vim style.css
vim script.js
vim Dockerfile
docker build -t sneakers:v1 .
docker images
docker ps
docker run -d --name sneakers -p 8000:80
docker run
docker run -d --name sneakers -p 8000:80 sneakers:v1
docker ps
clear
vim index.html
vim style.css
clear
docker login -u hamisahmd
docker tag
docker tag sneakers:v1 hamisahmd/sneakers:v1
docker push hamisahmd/sneakers:v1
clear
docker volume s
docker volume ls
docker volume create mysql-vol
docker volume ls
MYSQL_ROOT_PASSWORD
docker run -d --name my-sql -v mysql-vol:/var/lib/mysql -e MYSQL_ROOT_PASSWORD
docker run -d --name my-sql -v mysql-vol:/var/lib/mysql -e MYSQL_ROOT_PASSWORD=Pass123 -e MYSQL_DATABASE=testdb my mysql:latest
docker run -d --name my-sql -v mysql-vol:/var/lib/mysql -e MYSQL_ROOT_PASSWORD=Pass123 -e MYSQL_DATABASE=testdb mysql:latest
docker ps
docker exec -it my-sql bash
sudo vim /var/lib/docker/volumes
docker ps
docker ps -a
docker run -d --name my-sql-replacement -v mysql-vol:/var/lib/mysql -e MYSQL_ROOT_PASSWORD=Pass123 -e MYSQL_DATABASE=testdb mysql:latest
docker ps
docker exec -it my-sql-replacement bash
clear
docker run -d --name mynginx -p 8000:80 -v /home/ubuntu/new:/usr/share/nginx/html nginx:latest
docker ps
sudo vim index.html
cd new
sudo vim index.html
clear
docker rm -f mynginx

docker rm -f mynginx
docker run -d --name mynginx -p 8000:80 --tmps /app/data  nginx:latest
docker run -d --name mynginx -p 8000:80 --tmpfs /app/data  nginx:latest
cd new
docker rm -f mynginx
docker run -d --name mynginx -p 8000:80 --tmpfs /app/data  nginx:latest
docker exec -it mynginx bash
docker stop mynginx
docker start mynginx
docker exec -it mynginx bash
clear
git clone https://github.com/Shibil-Basith/two-tier-todo.git
ls
cd two-tier-todo/
ls
rm Jenkinsfile docker-compose.yml 
clear
vim requirements.txt 
vim Dockerfile 
clear
pwd
ls
cd two-tier-todo/
docker build -t todo-app:v1 .
docker images
docker network create app-net
docker volume create postgres-vol
clear
pwd
ls
cd two-tier-todo/
ls
docker run -d --name postgres --network app-net

clear
ls
cd two-tier-todo/
docker run -d --name postgres --network app-net -v postgres-vol:/var/lib/postgresql -e POSTGRES_PASSWORD
docker run -d --name postgres --network app-net -v postgres-vol:/var/lib/postgresql -e POSTGRES_PASSWORD=postgres -e POSTGRES_USER=postgres POSTGRES_DB=todo_db postgres:latest
clear
pwd
ls
cd two-tier-todo/
docker run -d --name postgres --network app-net -v postgres-vol:/var/lib/postgresql -e POSTGRES_PASSWORD=postgres -e POSTGRES_USER=postgres -e POSTGRES_DB=todo_db postgres:latest
docker ps
docker run -d --name todoapp --network app-net -p 8010:8000 -e HOST=postgres todo-app:v1
docker ps
docker logs todoapp
docker exec -it todoapp bash
docker exec -it postgres bash
clear
mkdir devops
cd devops
touch index.html
vim index.html 
vim dockerfile
vim Dockerfile
vim docker-compose.yml
docker compose up -t
docker compose up -d
vim docker-compose.yml
docker compose up -d
clear
pwd
ls
cd devops/
ls
vim docker-compose.yml 
docker compose -d
docker-compose up
docker compose up -d
vim docker-compose.yml 
docker compose config
vim docker-compose.yml 
docker compose up -d
docker system -a --volumes
docker system -a --volume
docker system -a -v
docker system prune -a --volumes
docker compose up -d
docker ps
vim index.html 
docker compose up -d
docker compose ps
vim docker-compose.yml 
docker compose up --build
vim docker-compose.yml 
vim Dockerfile 
vim docker-compose.yml 
docker compose up --build -d
docker compose exec -it webapp bash
docker compose exec -it webapp sh
docker compose down -v
docker system prune -a --volumes
vim docker-compose.yml 
docker compose up --build -d
vim docker-compose.yml 
docker ps
vim docker-compose.yml 
curl webapp
curl webapp:80
docker inspect devops-webapp-1
curl 172.18.0.3
history
clear
git clone https://github.com/Shibil-Basith/two-tier-todo.git
rm * f
ls
rm two-tier-todo/
clear
rm -rf two-tier-todo/
ls
git clone https://github.com/Shibil-Basith/two-tier-todo.git
ls
cd two-tier-todo/
ls
rm -f docker-compose.yml 
vim docker-compose.yml
clear
pwd
ls
cd two-tier-todo/
ls
vim docker-compose.yml 
cat docker-compose.yml 
vim docker-compose.yml 
docker compose up -d
vim docker-compose.yml 
docker compose up -d
docker compose logs
docker rmi postgres:latest
docker volume ls
vim docker-compose.yml 
docker compose exec -it todoapp python manage.py migrate
