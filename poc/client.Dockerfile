# Dockerfile para o Cliente da PoC
FROM alpine:latest

# Instala o cliente OpenSSH
RUN apk update && apk add --no-cache openssh-client

# Cria um usuário 'clientuser' para testes
RUN adduser -D clientuser

# Define o usuário padrão
USER clientuser
WORKDIR /home/clientuser

# Comando padrão para manter o contêiner rodando
CMD ["sleep", "infinity"]
