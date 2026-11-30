# Desafio do Módulo 3: Sistema de Recomendação

## Objetivo
Construir um sistema de recomendação com aprendizado de máquina. O treino deve partir do código do **exemplo 1** da aula (`exemplo-01-ecommerce-recommendations-template`) e o sistema deve funcionar como uma aplicação de **produção**.

## Requisitos

### 1. Dataset real
- Usar um dataset público do **Kaggle**, sem criar os dados à mão.
- Não usar filmes, o exemplo sugerido pelo professor. O domínio deve ser outro.

### 2. Treinamento
- Basear o treino no código do exemplo 1: encoding das features, vetor do usuário e rede neural.
- Depois do treino, **salvar os vetores** dos itens e dos usuários em um **banco de dados vetorial**, como ChromaDB ou Postgres com a extensão pgvector.

### 3. Recomendação "como em produção"
- Não rodar o modelo sobre todos os itens.
- Consultar o banco vetorial e pegar, por exemplo, os **100 usuários mais próximos** do usuário em contexto.
- Rodar o **`predict`** só nos candidatos vindos desses vizinhos e devolver os resultados ordenados por score.

### 4. Aplicação completa (back + front)
- **Frontend:** Vue na versão estável mais recente, com **Nuxt** e SSR.
- **Backend:** escolher uma linguagem de mercado usada por quem trabalha com IA, LLMs e treinamento de modelos. As opções consideradas eram Python, Node, Go e Java.
- Interface de produção com **menu lateral**, **telas de cadastro**, **tabelas** e **gráficos**.
- Organização e código seguindo **boas práticas**.

### 5. Forma de execução
- Avançar **devagar e de forma planejada**, uma fase por vez, montando a base antes do ML.

---

## Como cada requisito foi atendido

| Requisito | Decisão | Onde |
|---|---|---|
| Dataset Kaggle (não filmes) | Game Recommendations on Steam | [ADR-0001](adr/0001-dominio-e-dataset.md), [DATASET.md](DATASET.md) |
| Linguagem do backend | Python + FastAPI | [ADR-0002](adr/0002-backend-python-fastapi.md) |
| Banco vetorial | Postgres + pgvector | [ADR-0003](adr/0003-postgres-pgvector.md) |
| Nuxt + SSR | Nuxt 4 + Vue 3.5 + Nuxt UI | [ADR-0004](adr/0004-frontend-nuxt.md) |
| Treino baseado no exemplo 1 | Port 1:1 para Keras | [ADR-0005](adr/0005-ml-keras-port-exemplo1.md) |
| KNN (100 vizinhos) + predict | Fluxo de recomendação | [ARCHITECTURE.md](ARCHITECTURE.md#fluxo-de-recomendação-fase-5) |
| Execução em fases | Fases 0 a 7 | [ROADMAP.md](ROADMAP.md) |
