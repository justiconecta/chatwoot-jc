# Chatwoot oficial + customizações JustiConecta (só o frontend muda)
ARG CW_VERSION=v4.20.3

# Node completo (com npm), mesma versão usada pelo Chatwoot v4.20.3
FROM node:24.22.1-alpine AS node

# 1) Recompila o frontend com os arquivos de patches/
FROM chatwoot/chatwoot:${CW_VERSION} AS build
ENV HUSKY=0 \
    NODE_OPTIONS="--max-old-space-size=4096 --openssl-legacy-provider"
WORKDIR /app
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /usr/local/lib/node_modules /usr/local/lib/node_modules
RUN apk add --no-cache build-base python3 \
  && ln -sf /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
  && ln -sf /usr/local/lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx \
  && npm install -g pnpm@10.2.0
RUN pnpm i --frozen-lockfile
COPY patches/ /app/
RUN SECRET_KEY_BASE=precompile_placeholder RAILS_LOG_TO_STDOUT=enabled bundle exec rake assets:precompile

# 2) Imagem final: a oficial com os assets novos por cima
FROM chatwoot/chatwoot:${CW_VERSION}
ARG CW_VERSION
COPY --from=build /app/public/vite /app/public/vite
COPY patches/ /app/
LABEL org.opencontainers.image.title="chatwoot-jc" \
      org.opencontainers.image.description="Chatwoot ${CW_VERSION} com customizações JustiConecta" \
      org.opencontainers.image.vendor="JustiConecta"
