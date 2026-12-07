# Imagem do Codex para o Archestra da RADNET: a imagem oficial + o MCP do dotcontext.
# Base fixada pelo digest da versão do Archestra em uso (1.4.46). Ao atualizar o Archestra,
# troque a tag e o digest aqui (o mesmo que aparece em Agents → Runtime → Image).
FROM ghcr.io/archestra-ai/agent-codex:1.4.46@sha256:3459d39d5dbb6a1653a759c90e9c734daf3a21c90dce3f644e61fd5b1f1eafd4

USER root
# dotcontext instalado na imagem: sobe rápido e sem baixar nada a cada execução.
RUN pnpm add --global @dotcontext/mcp@1.1.1 \
 && command -v dotcontext-mcp
COPY bin/codex /opt/radnet/bin/codex
COPY bin/archestra-codex-radnet /usr/local/bin/archestra-codex-radnet
RUN chmod 0755 /opt/radnet/bin/codex /usr/local/bin/archestra-codex-radnet \
 && /usr/local/bin/archestra-codex-radnet --verificar
USER 1000:1000
