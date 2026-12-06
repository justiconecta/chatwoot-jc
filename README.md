# chatwoot-jc

Imagem do Chatwoot com as customizações da JustiConecta. Parte da imagem oficial
e recompila só o frontend com os arquivos da pasta `patches/` (mesmo caminho do repositório do Chatwoot).

## Customizações

| Arquivo | O que muda |
|---|---|
| `widgets/conversation/ConversationCard.vue` | Selo de status (Aberta, Pendente, Adiada, Resolvida) e agente sempre visível com cor própria por agente. Adiciona `data-conversation-id` e `data-status` no card. |

## Gerar a imagem

Push na `main` (ou Actions → Build chatwoot-jc → Run workflow). Sai em
`ghcr.io/<dono>/chatwoot-jc:v4.20.3-jcN` e `ghcr.io/<dono>/chatwoot-jc:v4.20.3`.

## Atualizar a versão do Chatwoot

1. Trocar `CW_VERSION` no `Dockerfile`.
2. Conferir se o `ConversationCard.vue` original mudou na nova versão e reaplicar o patch (`card.diff`).
3. Push. A tag nova sai automaticamente.
