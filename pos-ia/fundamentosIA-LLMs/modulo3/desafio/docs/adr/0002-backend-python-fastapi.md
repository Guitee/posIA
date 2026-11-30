# ADR-0002: Backend em Python + FastAPI

**Status:** Aceito · **Data:** 2026-11-29

## Contexto
O autor trabalha com PHP/Laravel e quer aprender uma linguagem de mercado usada por quem trabalha com IA, LLMs e treinamento de modelos. As candidatas eram Python, Node, Go e Java.

## Decisão
**Python 3.12+ com FastAPI.** Stack:
- `uv`: gerenciador de pacotes e ambientes, rápido, substitui pip/poetry;
- **SQLAlchemy 2 (async) + asyncpg + Alembic:** ORM e migrations;
- **Pydantic v2 / pydantic-settings:** schemas e configuração;
- **pytest + httpx:** testes;
- **ruff:** lint e format.

## Alternativas consideradas
- **Node/TypeScript (NestJS):** reaproveitaria o TF.js do exemplo 1 sem tradução, mas Python tem mais valor no mercado de IA.
- **Go:** ótimo para serviços, mas o ecossistema de ML é fraco.
- **Java:** mercado enterprise forte, mas pouco usado em ML aplicado.

## Consequências
- O código de treino do exemplo 1 precisa ser portado de TF.js para Keras (ver ADR-0005).
- Python é a linguagem dominante em ML, no SDK do Claude/Anthropic e em notebooks, então o aprendizado vale para os próximos módulos.
- Frontend e backend ficam em linguagens diferentes: o contrato entre eles é o OpenAPI gerado pelo FastAPI.
