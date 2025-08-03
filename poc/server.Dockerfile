# Dockerfile para o Servidor da PoC
FROM alpine:latest

# Instala o servidor OpenSSH e o sudo
RUN apk update && apk add --no-cache openssh-server sudo openssh-client

# Cria um usuário 'serveruser' para testes
RUN adduser -D serveruser && \
    echo "serveruser:password" | chpasswd && \
    echo "serveruser ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

# Gera as chaves do host SSH
RUN ssh-keygen -A

# Cria o diretório do SSH e ajusta as permissões
RUN mkdir /home/serveruser/.ssh && \
    chown -R serveruser:serveruser /home/serveruser/.ssh && \
    chmod 700 /home/serveruser/.ssh

# Configura o SSH para rodar na porta 2222
RUN sed -i 's/#Port 22/Port 2222/' /etc/ssh/sshd_config

# Habilita o GatewayPorts para permitir que o túnel reverso seja acessível externamente
RUN sed -i 's/GatewayPorts no/GatewayPorts yes/' /etc/ssh/sshd_config
RUN echo "AllowTcpForwarding yes" >> /etc/ssh/sshd_config



# Expõe a porta 2222
EXPOSE 2222

# Inicia o servidor SSH
CMD ["/usr/sbin/sshd", "-D", "-e"]
