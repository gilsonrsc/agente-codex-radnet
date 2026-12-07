# Imagem do Codex para o Archestra da RADNET: a imagem oficial + o MCP do dotcontext.
# Base fixada pelo digest da versão do Archestra em uso (1.4.46). Ao atualizar o Archestra,
# troque a tag e o digest aqui (o mesmo que aparece em Agents → Runtime → Image).
FROM ghcr.io/archestra-ai/agent-codex:1.4.46@sha256:3459d39d5dbb6a1653a759c90e9c734daf3a21c90dce3f644e61fd5b1f1eafd4

USER root
# dotcontext instalado na imagem: sobe rápido e sem baixar nada a cada execução.
RUN npm install --prefix /opt/radnet/dotcontext --omit=dev @dotcontext/mcp@1.1.1 \
 && test -f /opt/radnet/dotcontext/node_modules/@dotcontext/mcp/dist/mcp/bin.js
COPY bin/codex /opt/radnet/bin/codex
COPY bin/dotcontext-mcp /opt/radnet/bin/dotcontext-mcp
COPY bin/archestra-codex-radnet /usr/local/bin/archestra-codex-radnet
RUN chmod 0755 /opt/radnet/bin/codex /opt/radnet/bin/dotcontext-mcp /usr/local/bin/archestra-codex-radnet \
 && /usr/local/bin/archestra-codex-radnet --verificar
USER 1000:1000
