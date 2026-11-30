# Roadmap — Steam Game Recommender

Executamos **uma fase por vez**. Cada fase termina com um commit e uma revisão antes de seguir para a próxima.

Legenda: `[ ]` pendente · `[~]` em andamento · `[x]` concluído

---

## Fase 0 — Organização e infraestrutura base `[~]`
- [x] Estrutura de pastas (`backend/`, `frontend/`, `data/`, `infra/`, `docs/`)
- [x] Documentação: ROADMAP, ARCHITECTURE, DATASET, ADRs
- [x] `docker-compose.yml` com Postgres 17 + pgvector
- [x] `.env.example` e `.gitignore`
- [x] **Verificar:** `docker compose up -d db` + extensão `vector` criada (pgvector 0.8.7 OK)

## Fase 1 — Backend base (FastAPI) `[ ]`
- [ ] Projeto com `uv` (pyproject, ruff, pytest)
- [ ] `core/config.py` (pydantic-settings, lê `.env`) e logging
- [ ] Sessão async com SQLAlchemy 2 + asyncpg
- [ ] Alembic + migration inicial: `users`, `games`, `tags`, `game_tags`, `interactions`
      (as colunas `embedding vector(D)` já existem, mas ficam nulas)
- [ ] Camadas: `models` → `repositories` → `services` → `api/v1` (routers) + `schemas`
- [ ] CRUD paginado e filtrável de games, users e interactions
- [ ] `/health`, erros padronizados e CORS para o Nuxt
- [ ] Testes (pytest + httpx AsyncClient, banco de teste)
- [ ] **Verificar:** `uv run pytest` verde e Swagger em `/docs`

## Fase 2 — Dataset (Kaggle → Postgres) `[ ]`
- [ ] Baixar o "Game Recommendations on Steam" para `data/raw/` (ver [DATASET.md](DATASET.md))
- [ ] `scripts/seed_steam.py`: amostragem configurável (ex.: 2k jogos, 5k usuários), idempotente e em lote
- [ ] **Verificar:** contagens no banco batem com a amostra

## Fase 3 — Frontend base (Nuxt 4) `[ ]`
- [ ] Nuxt 4 + Vue 3.5 + Nuxt UI + TypeScript + ESLint
- [ ] Layout de dashboard com sidebar: Dashboard, Jogos, Usuários, Interações, Treinamento, Recomendações
- [ ] Camada de API (`composables/useApi.ts`, URL via `runtimeConfig`)
- [ ] Tabelas SSR com paginação, busca e ordenação
- [ ] Telas de cadastro e edição com validação (Zod)
- [ ] **Verificar:** navegar pelas telas; o "view source" mostra HTML renderizado (SSR)

## Fase 4 — Treinamento (port do exemplo 1) `[ ]`
- [ ] `app/ml/features.py`: `normalize`, `make_context`, `encode_game`, `encode_user` (port 1:1)
- [ ] `app/ml/model.py`: Dense 128 → 64 → 32 → sigmoid, adam(0.01), binary_crossentropy
- [ ] `app/ml/trainer.py`: dados de treino com negative sampling (ver ADR-0005)
- [ ] Salvar vetores em `games.embedding` / `users.embedding` (pgvector)
- [ ] Salvar o modelo (`.keras` + export TF.js) e a tabela `model_versions` (params, métricas, histórico por época)
- [ ] `POST /training` (job em background) + status/progresso + `GET /model-versions`
- [ ] Tela de Treinamento: botão, progresso, gráficos de loss/accuracy e histórico
- [ ] **Verificar:** treino pela tela e `embedding IS NOT NULL` no banco

## Fase 5 — Recomendação (KNN + predict) `[ ]`
- [ ] `app/ml/recommender.py`:
  1. vetor do usuário
  2. KNN no pgvector com os 100 usuários mais próximos
  3. candidatos = jogos dos vizinhos + jogos mais próximos do vetor do usuário, menos os que ele já tem
  4. `model.predict` nos pares `[user ‖ game]`
  5. ranking por score
- [ ] `GET /users/{id}/recommendations`
- [ ] Tela: perfil, jogos do usuário, recomendações com score e usuários vizinhos
- [ ] **Verificar:** recomendações coerentes com as tags e tempo de resposta medido

## Fase 6 — Dashboard e acabamento `[ ]`
- [ ] KPIs e gráficos: top tags, distribuição de preço, interações por período
- [ ] Testes dos fluxos críticos (treino e recomendação)
- [ ] Backend e frontend containerizados no compose (perfil `app`)
- [ ] README final e revisão de boas práticas

## Fase 7 — Deploy em Kubernetes local (opcional) `[ ]`
- [ ] Cluster local: kind, k3d ou o Kubernetes do Docker Desktop
- [ ] Manifests: Namespace, Deployment (backend/frontend), Service, StatefulSet + PVC (Postgres), ConfigMap, Secret, Ingress
- [ ] Probes (liveness/readiness em `/health`) e resources
- [ ] Job do Kubernetes para seed/treino
- [ ] (extra) Helm chart
