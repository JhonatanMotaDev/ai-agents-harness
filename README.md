# ai-config

Fonte única de verdade para contexto, regras, skills e MCPs entre **OpenCode**, **AGY (Antigravity)** e **Claude Code**, no **Windows** e no **Linux**.

## Estrutura

- `AGENTS.md` — Regras globais de qualidade de código, estilo de escrita e comportamento.
- `skills/` — Skills reutilizáveis no formato `SKILL.md`.
- `mcp/mcp-servers.json` — Referência central dos seus servidores MCP.
- `setup.ps1` — Script de vinculação para **Windows** (PowerShell).
- `setup.sh` — Script de vinculação para **Linux** (Bash).

## Como usar

### Windows (PowerShell)
```powershell
.\setup.ps1
```

### Linux (Bash)
```bash
chmod +x setup.sh
./setup.sh
```

> **Dica:** Versione esta pasta no Git para sincronizar suas regras e skills entre máquinas Windows e Linux.
