# Finger Gestão

Sistema web para ajudar na gestão do CT Finger, centro de treinamento de
Muay Thai em Canela/RS. O CT tem um projeto social que oferece treinos de
graça para crianças e adolescentes em situação de vulnerabilidade.

Com o sistema o CT vai conseguir controlar mensalidades, vendas de
materiais, aulas particulares e despesas, e saber quanto do que entra
ajuda a manter as bolsas do projeto social.

Projeto feito para o Projeto Integrador Extensionista (PIE I, II e III).

## Tecnologias
Node.js, Express, Sequelize, MySQL e React

## Estrutura
- /docs: Documento de Visão, MER e wireframes
- /backend: API REST (Node + Express)
- /frontend: interface web (React)
- /database: scripts SQL

## Como rodar (a partir do PIE II)
1. Clone o repositório: `git clone https://github.com/GabrielVVaz/finger-gestao.git`
2. Crie o banco rodando o `database/schema.sql` no MySQL
3. Copie o `.env.example` para `.env` e preencha as variáveis
4. Backend: `cd backend && npm install && npm run dev`
5. Frontend: `cd frontend && npm install && npm start`

## Status
PIE I concluído (documentação e modelagem).
