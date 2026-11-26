# Encurtador de URLs

Aplicação simples em Node.js e Express que transforma endereços longos em links curtos, redireciona quem acessa o link curto e conta os cliques.

## Requisitos

- Node.js 20 ou superior
- npm
- Docker (opcional)

## Como rodar

npm install
npm start

Ou com Docker:

docker build -t encurtador-url .
docker run -p 3000:3000 encurtador-url

Acesse http://localhost:3000.

## Scripts

`npm start` -> Inicia o servidor;
`npm run dev` -> Inicia o servidor reiniciando a cada alteração;
`npm test` -> Roda os testes automatizados;
`npm run lint` -> Verifica o código com o ESLint;
`npm run docker:build` -> Constrói a imagem Docker;
`npm run docker:run` -> Roda o container na porta 3000.

## Configuração

As configurações vêm de variáveis de ambiente. Veja `.env.example`.

## Deploy

O deploy na AWS EC2 é feito pelo GitHub Actions a cada push na `main`. A infraestrutura fica em `IaC/ec2.yml` e o script de deploy em `scripts/deploy.sh`.

Secrets necessários no repositório: `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_SESSION_TOKEN` (para AWS Academy), `KEY_NAME` e `SSH_PRIVATE_KEY`.
