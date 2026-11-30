# Arquitetura

## Visão geral

```
┌──────────────────────┐   HTTP/JSON    ┌───────────────────────────┐   SQL + pgvector   ┌─────────────────────┐
│  Frontend (Nuxt 4)   │ ─────────────▶ │  Backend (FastAPI)        │ ─────────────────▶ │ Postgres 17         │
│  SSR + Nuxt UI       │                │  api/v1 → services → repo │                    │ + extensão vector   │
│  tabelas, forms,     │ ◀───────────── │  ml/ (TensorFlow/Keras)   │ ◀───────────────── │ users, games,       │
│  gráficos (ECharts)  │                │  jobs de treino           │                    │ interactions,       │
└──────────────────────┘                └───────────┬───────────────┘                    │ embeddings          │
                                                    │ salva/carrega                       └─────────────────────┘
                                                    ▼
                                          artifacts/models/<versão>/
                                          (model.keras + tfjs/)
```

- Em **dev**, só o Postgres roda no Docker. Backend (`uv run`) e frontend (`npm run dev`) rodam nativos no Windows, o que deixa o hot reload rápido.
- Na **Fase 6**, backend e frontend entram no compose. Na **Fase 7**, tudo vai para Kubernetes.

## Backend: camadas

| Camada | Pasta | Responsabilidade |
|---|---|---|
| API | `app/api/v1/` | Routers FastAPI: validação de entrada/saída (schemas), status HTTP. Não tem regra de negócio |
| Schemas | `app/schemas/` | DTOs Pydantic (Create/Update/Read, paginação) |
| Services | `app/services/` | Regras de negócio e orquestração (ex.: disparar treino) |
| Repositories | `app/repositories/` | Acesso a dados (SQLAlchemy), incluindo as queries KNN |
| Models | `app/models/` | Tabelas ORM |
| ML | `app/ml/` | Features, rede neural, treino e recomendação (port do exemplo 1) |
| Core | `app/core/` | Config (env), logging, erros |

> Para quem vem de Laravel: routers ≈ controllers, schemas ≈ FormRequest/Resource, models ≈ Eloquent, Alembic ≈ migrations, `Depends()` ≈ container de DI.

## Modelo de dados (inicial)

```
users          (id, steam_user_id, name, products_count, reviews_count, embedding vector(D) NULL)
games          (id, app_id, title, release_date, price_final, positive_ratio, user_reviews,
                win, mac, linux, embedding vector(D) NULL)
tags           (id, name)
game_tags      (game_id, tag_id)
interactions   (id, user_id, game_id, is_recommended, hours, reviewed_at)
model_versions (id, created_at, params jsonb, metrics jsonb, history jsonb, is_active)   ← Fase 4
```

`D` é a dimensão do vetor de features. O valor é definido na Fase 4 (depende do número de tags).

## Fluxo de treino (Fase 4)
1. Carrega jogos, usuários e interações do banco.
2. `make_context`: mín/máx, índice de tags e médias (igual ao `makeContext` do exemplo 1).
3. `encode_game` para cada jogo e `encode_user` para cada usuário (média dos jogos recomendados).
4. Monta os pares `[user ‖ game]` com label 1/0 (negative sampling).
5. `model.fit` e gravação do histórico por época (os gráficos usam isso).
6. Salva os embeddings no pgvector e o modelo em disco, e registra em `model_versions`.

## Fluxo de recomendação (Fase 5)
1. Lê `users.embedding` do usuário.
2. `SELECT ... FROM users ORDER BY embedding <=> :v LIMIT 100`: os 100 vizinhos mais próximos.
3. Candidatos: jogos dos vizinhos ∪ jogos mais próximos do vetor do usuário, menos os que ele já tem.
4. `model.predict` em lote nos pares `[user ‖ game]`.
5. Ordena por score e devolve os top N (com o score).

Assim o modelo não precisa rodar sobre **todos** os jogos, como acontecia no exemplo 1. Este é o ponto "como em produção" do desafio.
