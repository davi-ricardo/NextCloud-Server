# Instruções de Uso

## Pré-requisitos

- Docker instalado
- Docker Compose plugin instalado

## Problema de Permissão

Se você receber um erro como:
```
permission denied while trying to connect to the docker API at unix:///var/run/docker.sock
```

Siga estes passos na **sua máquina local (fora do Trae IDE)**:

1. **Adicione seu usuário ao grupo docker**:
   ```bash
   sudo usermod -aG docker $USER
   ```

2. **Feche e abra novamente o terminal** (ou faça logout/login)

3. **Ou use `sudo`** (não recomendado para uso contínuo):
   ```bash
   sudo docker compose up -d
   ```

## Como Usar

1. **Edite o arquivo .env** com as suas senhas e configurações:

```bash
nano .env
```

Altere as senhas para valores seguros:
- `MYSQL_ROOT_PASSWORD`
- `MYSQL_PASSWORD`
- `NEXTCLOUD_ADMIN_PASSWORD`
- `NEXTCLOUD_TRUSTED_DOMAINS` (adicione o seu domínio)

2. **Inicie os containers**:

```bash
docker compose up -d
```

3. **Aguarde alguns minutos** para que tudo seja configurado

4. **Acesse o Nextcloud** no navegador:
   - Local: http://localhost:8080
   - VPS: http://seu-ip:8080 ou seu-dominio.com (se configurado)

## Comandos Úteis

- Verificar status dos containers: `docker compose ps`
- Ver logs: `docker compose logs -f`
- Parar os containers: `docker compose down`
- Parar e remover volumes: `docker compose down -v`

## Modificando o Código

Para modificar o FrontEnd e BackEnd, edite os arquivos no diretório `server/`.

