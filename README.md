# agente-codex-radnet

Imagem do Codex usada pelos agentes do Archestra da RADNET (`codex-isphub-voice`, `codex-escala`,
`codex-atendimento-radnet`). É a imagem oficial do Archestra com o MCP do dotcontext já configurado.

## Por que existe

O Archestra reescreve a configuração do Codex a cada início e deixa só o gateway dele. Instalar o
dotcontext dentro da execução não funciona. Esta imagem põe um atalho do `codex` na frente do PATH:
quando o Archestra gera a configuração e chama o `codex`, o atalho acrescenta
`[mcp_servers.dotcontext]` e chama o codex original.

## Arquivos

| Arquivo | O quê |
|---|---|
| `Dockerfile` | Imagem oficial do Archestra (versão fixada por digest) + `@dotcontext/mcp@1.1.1` |
| `bin/archestra-codex-radnet` | Comando do agente: põe o atalho no PATH e chama o `archestra-codex` |
| `bin/dotcontext-mcp` | Inicia o MCP do dotcontext e grava erros em `~/workspace/.radnet-logs/dotcontext.log` |
| `bin/codex` | Atalho que acrescenta o dotcontext à configuração e chama o codex original |
| `.github/workflows/imagem.yml` | Constrói, testa o atalho e publica em `ghcr.io/gilsonrsc/agente-codex-radnet` |

## Configuração do agente no Archestra

- Image: `ghcr.io/gilsonrsc/agente-codex-radnet@sha256:<digest do último build>`
- Command: `archestra-codex-radnet`

## Atualizar o Archestra

Ao subir a versão do Archestra, troque a tag e o digest no `Dockerfile` pelos da nova imagem
`agent-codex` (aparece em Agents → Runtime → Image) e faça push. Depois atualize o digest nos agentes.
