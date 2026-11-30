# ADR-0003: Postgres + pgvector

**Status:** Aceito · **Data:** 2026-11-29

## Contexto
O desafio pede um banco vetorial (ChromaDB ou a extensão do Postgres) para guardar os vetores de jogos e usuários e buscar os vizinhos mais próximos. Também precisamos de um banco relacional para os cadastros.

## Decisão
**Postgres 17 com a extensão pgvector** (imagem `pgvector/pgvector:pg17`), usado ao mesmo tempo como banco relacional e vetorial.
- Colunas `embedding vector(D)` em `users` e `games`.
- Busca KNN por distância de cosseno: `ORDER BY embedding <=> :v LIMIT 100`.
- Índice HNSW (`vector_cosine_ops`) quando o volume justificar.

## Alternativas consideradas
- **ChromaDB:** é um vector DB dedicado, mas teríamos dois bancos para manter sincronizados (IDs, deleções), além de mais infraestrutura.

## Consequências
- Uma única fonte de verdade, com transações cobrindo dados e vetores.
- Queries KNN podem ser combinadas com filtros SQL (ex.: excluir jogos que o usuário já tem).
- É um padrão comum em produção, que escala bem até milhões de vetores.
