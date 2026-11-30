# Dataset: Game Recommendations on Steam

- **Fonte:** Kaggle, "Game Recommendations on Steam" (autor: antonkozyriev)
- **URL:** https://www.kaggle.com/datasets/antonkozyriev/game-recommendations-on-steam
- **Destino local:** `data/raw/` (fica no `.gitignore` e nunca vai para o commit)

## Arquivos

| Arquivo | Conteúdo | Uso no projeto |
|---|---|---|
| `games.csv` | app_id, title, date_release, win/mac/linux, rating, positive_ratio, user_reviews, price_final, price_original, discount | tabela `games` |
| `games_metadata.json` | app_id, description, **tags** | tabelas `tags` / `game_tags` |
| `users.csv` | user_id, products, reviews | tabela `users` |
| `recommendations.csv` | app_id, user_id, is_recommended, hours, date, helpful, funny | tabela `interactions` |

O `recommendations.csv` tem dezenas de milhões de linhas, então **importamos uma amostra**.

## Como baixar

**Opção A: Kaggle CLI**
```powershell
pip install kaggle          # ou: uv tool install kaggle
# Gere o token em kaggle.com > Settings > API > "Create New Token"
# e salve em %USERPROFILE%\.kaggle\kaggle.json
kaggle datasets download -d antonkozyriev/game-recommendations-on-steam -p data/raw --unzip
```

**Opção B: manual.** Baixe o zip pela página do Kaggle e extraia em `data/raw/`.

## Estratégia de amostragem (Fase 2)
1. Os **N jogos** com mais `user_reviews` (padrão: 2.000).
2. Interações desses jogos, mantendo apenas usuários com pelo menos **K interações** (padrão: 5), para ter histórico suficiente para o vetor do usuário.
3. Os **M usuários** com mais interações nesse recorte (padrão: 5.000).
4. Os parâmetros são configuráveis via CLI: `uv run python -m scripts.seed_steam --games 2000 --users 5000 --min-interactions 5`.

O seed lê o `recommendations.csv` **em chunks** (pandas) para não estourar a memória.

## Mapeamento para o exemplo 1

| Exemplo 1 (e-commerce) | Steam |
|---|---|
| produto | jogo |
| `category` (one-hot) | `tags` (multi-hot, top-N tags) |
| `color` (one-hot) | plataformas win/mac/linux |
| `price` (normalizado) | `price_final` (normalizado) |
| idade média dos compradores | `positive_ratio` e ano de lançamento (normalizados) |
| compra | `is_recommended = true` |
