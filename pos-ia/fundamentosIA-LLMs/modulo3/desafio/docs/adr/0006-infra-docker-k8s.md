# ADR-0006: Docker Compose em dev e Kubernetes como fase opcional

**Status:** Aceito · **Data:** 2026-11-29

## Contexto
O ambiente de desenvolvimento é Windows 11. O código fica em `C:\`, e bind mounts do Windows para containers deixam o hot reload lento. O autor já trabalha com Docker e quer praticar Kubernetes, que tem valor de mercado.

## Decisão
- **Docker Desktop** (backend WSL2).
- Em **dev**, o compose sobe **só o Postgres**. Backend e frontend rodam nativos (`uv run` / `npm run dev`).
- Na **Fase 6**, backend e frontend ganham Dockerfile e entram no compose (perfil `app`).
- Na **Fase 7 (opcional)**, fazemos o deploy em Kubernetes local (kind, k3d ou o do Docker Desktop) com manifests e, se der, Helm.

## Consequências
- O dev loop fica rápido no Windows.
- Kubernetes não substitui o Docker: ele orquestra os containers. Por isso entra depois, quando o sistema já estiver funcionando.
