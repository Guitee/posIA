# ADR-0005: ML com port do exemplo 1 para Keras + negative sampling

**Status:** Aceito · **Data:** 2026-11-29

## Contexto
O desafio exige usar o código do exemplo 1 (`exemplo-01-ecommerce-recommendations-template/src/workers/modelTrainingWorker.js`, em TF.js) como base do treino. O backend será Python (ADR-0002).

## Decisão
Portar **1:1** para TensorFlow/Keras em `backend/app/ml/`, mantendo:
- `normalize`, `makeContext`, `oneHotWeighted`, `encodeProduct` → `encode_game`, `encodeUser` → `encode_user`, com os pesos em `WEIGHTS`;
- o vetor do usuário como média dos vetores dos jogos que ele recomendou, com fallback quando ele não tem histórico;
- a mesma rede: `Dense(128, relu) → Dense(64, relu) → Dense(32, relu) → Dense(1, sigmoid)`, `Adam(0.01)` e `binary_crossentropy`, com a métrica accuracy;
- a entrada como concatenação `[user_vector ‖ game_vector]`.

**Mudanças necessárias:**
1. **Negative sampling.** O exemplo 1 gera todos os pares usuário×produto. Com 5k×2k seriam 10M pares, então geramos para cada positivo 4 negativos aleatórios (razão configurável).
2. **Validação.** Usamos `validation_split` para ter métricas honestas nos gráficos.
3. **Persistência.** O modelo é salvo em `.keras` e exportado para o formato **TF.js**, o que mantém a compatibilidade com o exemplo. Os embeddings vão para o pgvector.

## Consequências
- O comportamento é equivalente ao da aula, então dá para comparar os resultados.
- O treino roda no backend como job. Se o volume crescer, ele pode virar um worker separado (fila).
