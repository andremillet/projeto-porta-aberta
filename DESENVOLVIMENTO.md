# Diário de Desenvolvimento - Comrades

Este arquivo documenta o processo de desenvolvimento, testes e decisões tomadas ao longo do projeto.

## Fase 1: Prova de Conceito (PoC)

**Objetivo:** Validar a lógica do túnel reverso SSH em um ambiente controlado usando contêineres.

**Ferramentas:**
*   Podman (emulando Docker)

**Passos:**
*   [ ] Criar um contêiner para o "servidor".
*   [ ] Criar um contêiner para o "cliente".
*   [ ] Gerar chaves SSH para a conexão.
*   [ ] Configurar o servidor para aceitar a chave pública do cliente.
*   [ ] Executar o comando de túnel reverso no cliente.
*   [ ] Validar a conexão do servidor de volta para o cliente através do túnel.
