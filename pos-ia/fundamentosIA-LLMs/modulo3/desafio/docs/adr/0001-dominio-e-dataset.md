# ADR-0001: Domínio jogos Steam (Kaggle)

**Status:** Aceito · **Data:** 2026-11-29

## Contexto
O desafio pede um dataset real do Kaggle. O professor sugeriu filmes, mas a ideia é fazer algo diferente. Precisamos de usuários, itens com features (categóricas e numéricas) e interações, para encaixar no modelo do exemplo 1.

## Decisão
Usar o **"Game Recommendations on Steam"** (antonkozyriev), importando uma amostra (cerca de 2k jogos e 5k usuários, configurável).

## Alternativas consideradas
- **Olist (e-commerce BR):** encaixe direto, mas é praticamente o mesmo domínio do exemplo 1.
- **Book-Crossing / Goodreads:** tem idade do usuário, porém poucas features dos itens.
- **MyAnimeList:** rico, mas parecido com filmes.

## Consequências
- O dataset traz features boas: tags (multi-hot), preço, plataformas, nota e ano.
- `is_recommended` serve de label positivo direto.
- O volume é grande e exige amostragem e leitura em chunks (ver [DATASET.md](../DATASET.md)).
