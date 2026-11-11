.PHONY: help install-docker up down logs restart clean

help:
	@echo "Comandos disponíveis:"
	@echo "  make install-docker  - Instala o Docker Engine e o Docker Compose no Ubuntu"
	@echo "  make up              - Sobe toda a stack (n8n, postgres, redis, pgadmin) em segundo plano"
	@echo "  make down            - Para e remove os containers"
	@echo "  make logs            - Exibe os logs de todos os serviços em tempo real"
	@echo "  make restart         - Reinicia os containers"
	@echo "  make clean           - Para os containers e remove todos os volumes de dados (CUIDADO)"

install-docker:
	@echo "==> Atualizando pacotes e instalando dependências..."
	sudo apt update && sudo apt install ca-certificates curl gnupg -y
	@echo "==> Adicionando chave GPG oficial do Docker..."
	sudo install -m 0755 -d /etc/apt/keyrings
	curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
	sudo chmod a+r /etc/apt/keyrings/docker.gpg
	@echo "==> Configurando repositório do Docker..."
	echo \
	  "deb [arch=$$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
	  $$(. /etc/os-release && echo "$$VERSION_CODENAME") stable" | \
	  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
	@echo "==> Instalando Docker e Docker Compose..."
	sudo apt update
	sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y
	@echo "==> Adicionando usuário atual ao grupo docker..."
	sudo usermod -aG docker $USER
	@echo "==> Instalação concluída! Por favor, abra um novo terminal ou execute 'newgrp docker'."

up:
	@echo "==> Subindo a stack completa via Docker Compose..."
	docker compose up -d

down:
	@echo "==> Parando os serviços..."
	docker compose down

logs:
	@echo "==> Exibindo logs dos containers (Ctrl+C para sair)..."
	docker compose logs -f

restart:
	@echo "==> Reiniciando os serviços..."
	docker compose restart

clean:
	@echo "==> ATENÇÃO: Isso removerá os containers e TODOS os dados do banco/n8n!"
	docker compose down -v

format:
	poetry run ruff format .

check:
	poetry run ruff check --fix .