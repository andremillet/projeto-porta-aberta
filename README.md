# Projeto Porta Aberta

Um sistema operacional minimalista, baseado em Linux, que pode ser iniciado a partir de um pendrive. O sistema é projetado para se conectar automaticamente a um servidor remoto via SSH, criando um túnel reverso para permitir o acesso seguro à máquina host.

## Conceito

O "Projeto Porta Aberta" é um "appliance" de software: um sistema operacional altamente especializado, pré-configurado para executar uma única função. Neste caso, a função é:

1.  Iniciar (boot) em uma máquina desconhecida a partir de um pendrive.
2.  Detectar e configurar a rede automaticamente (via DHCP).
3.  Estabelecer uma conexão SSH reversa (um "túnel reverso") para um servidor pré-definido na internet, usando autenticação baseada em chaves.

Uma vez que o túnel reverso é estabelecido, o administrador pode se conectar do servidor de volta à máquina cliente através do túnel, obtendo acesso de linha de comando (shell).

## Plano de Desenvolvimento

O projeto será desenvolvido em quatro fases principais:

### Fase 1: Prova de Conceito (PoC) em Ambiente Controlado

-   **Objetivo:** Validar a lógica do túnel reverso sem a complexidade de criar um SO.
-   **Ação:** Usar duas máquinas virtuais (ou contêineres Docker) para simular o "cliente" e o "servidor". Configurar chaves SSH e executar manualmente o comando de túnel reverso para provar que o conceito funciona.

### Fase 2: Criação do Sistema de Base Mínimo

-   **Objetivo:** Construir uma imagem inicial inicializável do Alpine Linux.
-   **Ação:** Usar as ferramentas do Alpine para gerar uma imagem `.iso` customizada que contenha apenas os pacotes essenciais (Kernel, BusyBox, OpenSSH, cliente DHCP).

### Fase 3: Automação e Integração

-   **Objetivo:** Integrar o script de inicialização e a chave SSH na imagem.
-   **Ação:** Criar um script de automação que será executado no boot para configurar a rede e estabelecer o túnel. Adicionar a chave SSH privada à imagem de forma segura.

### Fase 4: Testes e Refinamento

-   **Objetivo:** Testar o pendrive em hardware real e torná-lo mais robusto.
-   **Ação:** Testar o boot em diferentes máquinas, adicionar mais drivers de rede se necessário e refinar o script para lidar com cenários de falha (ex: sem conexão com a internet).

---

*Este projeto está sendo desenvolvido com a assistência do Goose, uma IA da Block.*
