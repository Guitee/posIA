# ADR-0004: Frontend Nuxt 4 + Nuxt UI (SSR)

**Status:** Aceito · **Data:** 2026-11-29

## Contexto
Queremos um painel "de produção", com menu lateral, cadastros, tabelas e gráficos, usando Vue com SSR.

## Decisão
- **Nuxt 4 + Vue 3.5 na última versão estável** (não usamos canal beta/edge), com TypeScript.
- **Nuxt UI:** componentes de dashboard (sidebar, tabela, form, modal), sobre Tailwind.
- **Zod:** validação dos forms.
- **ECharts (vue-echarts):** gráficos de treino e do dashboard.
- Chamadas à API via `useFetch`/`$fetch`, com a URL do backend em `runtimeConfig`.

## Consequências
- Com SSR, as listagens já chegam renderizadas (melhor TTFB e SEO). Os gráficos de treino em tempo real rodam só no client (`<ClientOnly>`).
- Usar versões estáveis garante compatibilidade com o Nuxt UI e outros módulos.
