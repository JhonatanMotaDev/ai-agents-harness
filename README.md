# ai-config

Configuração pessoal de agentes de código, mantida em um único repositório: regras globais, skills e servidores MCP.

Uma edição aqui vale para todas as ferramentas e para os dois sistemas operacionais.

| | Suportado |
|---|---|
| Ferramentas | OpenCode, AGY (Antigravity), Claude Code |
| Sistemas | Windows, Linux |

## Estrutura

```
ai-config/
├── AGENTS.md              # Regras globais: qualidade de código, estilo de escrita, comportamento
├── skills/                # Skills reutilizáveis (um SKILL.md por skill)
├── mcp/
│   └── mcp-servers.json   # Referência central dos servidores MCP
├── setup.ps1              # Vinculação no Windows (PowerShell)
└── setup.sh               # Vinculação no Linux (Bash)
```

| Item | Função |
|---|---|
| `AGENTS.md` | Contexto e regras que todas as ferramentas devem seguir |
| `skills/` | Instruções reutilizáveis no formato `SKILL.md` |
| `mcp/mcp-servers.json` | Lista única dos seus servidores MCP, usada como referência |
| `setup.ps1`, `setup.sh` | Vinculam os arquivos acima às ferramentas, um script por sistema |

## Instalação

Clone o repositório e execute o script do seu sistema.

**Windows (PowerShell)**

```powershell
.\setup.ps1
```

**Linux (Bash)**

```bash
chmod +x setup.sh
./setup.sh
```

## Fluxo de trabalho

1. Edite `AGENTS.md`, `skills/` ou `mcp/mcp-servers.json` neste repositório.
2. Versione com Git.
3. Em outra máquina, faça `git pull` e rode o script correspondente, se necessário.

Versionar esta pasta é o que mantém regras e skills sincronizadas entre Windows e Linux.
