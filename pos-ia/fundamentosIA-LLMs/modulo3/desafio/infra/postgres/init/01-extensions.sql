-- Habilita o pgvector (tipo `vector`, operadores <-> <=> <#>)
CREATE EXTENSION IF NOT EXISTS vector;

-- Banco separado para os testes automatizados (Fase 1)
CREATE DATABASE steam_recommender_test;
\connect steam_recommender_test
CREATE EXTENSION IF NOT EXISTS vector;
