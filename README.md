# Projeto Base n8n com Docker, PostgreSQL, Redis e PgAdmin

Este repositório contém a infraestrutura completa para rodar o **n8n** acoplado a um banco de dados **PostgreSQL**, servidor **Redis** para filas/cache e **PgAdmin** para gerenciamento visual do banco no Ubuntu.

---

## 📂 Estrutura do Projeto

```text
n8n-base-project/
├── entrypoints/
│   └── init-database.sql   # Script SQL executado na inicialização do Postgres
├── .env                    # Variáveis de ambiente (não comitado)
├── .env.example            # Modelo de variáveis de ambiente
├── .gitignore              # Ignora arquivos de dados e credenciais
├── docker-compose.yml      # Configuração de containers e redes
├── Makefile                # Atalhos de comandos do projeto
└── README.md               # Documentação da infraestrutura
```

---

## 📋 Pré-requisitos

* Um sistema operacional **Ubuntu** (instalação limpa).
* Acesso root (`sudo`).

---

## 🚀 Guia Passo a Passo

### 1. Inicializar o Repositório Git
```bash
git init
```

### 2. Instalar as Dependências do Docker
Caso a máquina esteja zerada, execute o comando automatizado pelo Makefile:
```bash
make install-docker
```
> **Nota:** Feche e abra o terminal novamente (ou rode `newgrp docker`) para aplicar as permissões do grupo Docker.

### 3. Iniciar (Start) a Stack Completa
Para subir todos os serviços (`n8n`, `postgres`, `redis` e `pgadmin`) em segundo plano:
```bash
make up
```

---

## 🌐 Endereços e Acesso aos Serviços

| Serviço | URL / Porta | Credenciais Padrão (.env) |
| :--- | :--- | :--- |
| **n8n** | `http://localhost:5678` | Criado no primeiro acesso na web |
| **PgAdmin** | `http://localhost:5050` | `PGADMIN_DEFAULT_EMAIL` / `PGADMIN_DEFAULT_PASSWORD` |
| **PostgreSQL** | `localhost:5432` | `N8N_DB_NON_ROOT_USER` / `N8N_NON_ROOT_PASSWORD` |
| **Redis** | `localhost:6379` | Acesso interno via rede `n8n-net` |

---

## 🗄️ Conectando o PgAdmin ao PostgreSQL

1. Acesse `http://localhost:5050` e faça login com as credenciais do seu `.env`.
2. Clique em **Add New Server**.
3. Na aba **General**, informe o nome `PostgreSQL n8n`.
4. Na aba **Connection**:
   * **Host name/address:** `postgres`
   * **Port:** `5432`
   * **Maintenance database:** `n8n` *(ou o valor da sua variável `N8N_DB`)*
   * **Username:** `n8n_user` *(ou o valor de `N8N_DB_NON_ROOT_USER`)*
   * **Password:** *(valor definido em `N8N_NON_ROOT_PASSWORD`)*
5. Clique em **Save**. Suas tabelas criadas via `entrypoints/init-database.sql` estarão visíveis em `Databases > n8n > Schemas > public > Tables`.

---

## 🛠️ Comandos do Makefile

| Comando | Descrição |
| :--- | :--- |
| `make install-docker` | Instala a suíte oficial do Docker e Docker Compose |
| `make up` | Inicia todos os serviços da stack em segundo plano |
| `make down` | Parar e remover todos os containers da stack |
| `make logs` | Exibe os logs de todos os containers em tempo real |
| `make restart` | Reinicia todos os containers |
| `make clean` | **ATENÇÃO:** Para os containers e apaga todos os volumes de dados |