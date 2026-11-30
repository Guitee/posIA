# Steam Game Recommender: Desafio Módulo 3

Sistema de recomendação de jogos da Steam. O treino é uma rede neural (TensorFlow/Keras) portada do exemplo 1 da aula, os vetores ficam no Postgres + pgvector e o painel é em Nuxt.

- Enunciado: [docs/DESAFIO.md](docs/DESAFIO.md)
- Plano e progresso: [docs/ROADMAP.md](docs/ROADMAP.md)
- Arquitetura: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- Dataset: [docs/DATASET.md](docs/DATASET.md)
- Decisões: [docs/adr/](docs/adr/README.md)

## Stack
| Camada | Tecnologia |
|---|---|
| Frontend | Nuxt 4 · Vue 3.5 · Nuxt UI · ECharts |
| Backend | Python 3.12 · FastAPI · SQLAlchemy 2 · Alembic · uv |
| ML | TensorFlow / Keras (port do exemplo 1) |
| Banco | Postgres 17 + pgvector |
| Infra | Docker Compose (dev) · Kubernetes (Fase 7, opcional) |

## Estrutura
```
desafio/
├── backend/        # FastAPI + ML              (Fase 1+)
├── frontend/       # Nuxt 4                    (Fase 3+)
├── data/raw/       # CSVs do Kaggle (no .gitignore)
├── infra/postgres/ # scripts de init do banco
├── docs/           # roadmap, arquitetura, ADRs
└── docker-compose.yml
```

## Como rodar (até agora)

Pré-requisito: **Docker Desktop** (backend WSL2).

```powershell
cd desafio
cp .env.example .env
docker compose up -d db
docker compose ps                     # status deve ficar "healthy"
docker compose exec db psql -U steam -d steam_recommender -c "\dx"   # deve listar 'vector'
```

Para resetar o banco (apaga os dados): `docker compose down -v`.
