#!/bin/bash
set -e

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
    -- Cria o banco de dados do n8n
    CREATE DATABASE "$N8N_DB_NAME";

    -- Cria o banco de dados do Langflow
    CREATE DATABASE "$LANGFLOW_DB_NAME";

    -- Conecta no banco principal para criar o schema
    \c "$POSTGRES_DB"

    -- Cria o schema usando a variável de ambiente
    CREATE SCHEMA IF NOT EXISTS "$POSTGRES_SCHEMA";
EOSQL