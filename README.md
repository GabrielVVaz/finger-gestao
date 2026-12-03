# Finger Gestão

Sistema web de gestão financeira e de alunos para o CT Finger (Canela/RS),
centro de treinamento de Muay Thai que mantém uma iniciativa social de treinos
gratuitos para crianças e adolescentes em situação de vulnerabilidade.

O sistema controla mensalidades, vendas de materiais, aulas particulares e
despesas, permitindo que o CT saiba quanto do seu resultado financeiro
sustenta as bolsas sociais.

Projeto desenvolvido no Projeto Integrador Extensionista (PIE I, II e III).

## Tecnologias
Node.js, Express, Sequelize, MySQL, React

## Estrutura
- /docs: Documento de Visão e diagramas
- /backend: API REST (Node + Express)
- /frontend: interface web (React)
- /database: scripts SQL

## Instalação (a partir do PIE II)
1. Clone o repositório: `git clone https://github.com/GabrielVVaz/finger-gestao.git`
2. Crie o banco executando `database/schema.sql` no MySQL
3. Copie `.env.example` para `.env` e preencha as variáveis
4. Backend: `cd backend && npm install && npm run dev`
5. Frontend: `cd frontend && npm install && npm start`

## Status
PIE I concluído: documentação e modelagem.
