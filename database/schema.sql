CREATE DATABASE IF NOT EXISTS finger_gestao CHARACTER SET utf8mb4;
USE finger_gestao;

CREATE TABLE usuario (
  id_usuario   INT AUTO_INCREMENT PRIMARY KEY,
  nome         VARCHAR(150) NOT NULL,
  email        VARCHAR(100) UNIQUE NOT NULL,
  senha_hash   VARCHAR(255) NOT NULL,
  perfil       ENUM('admin','professor') NOT NULL DEFAULT 'professor',
  ativo        BOOLEAN DEFAULT TRUE,
  data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE aluno (
  id_aluno                  INT AUTO_INCREMENT PRIMARY KEY,
  nome                      VARCHAR(150) NOT NULL,
  data_nascimento           DATE NOT NULL,
  telefone                  VARCHAR(20),
  tipo                      ENUM('pagante','bolsista') NOT NULL,
  valor_mensalidade         DECIMAL(10,2) NOT NULL DEFAULT 0,
  dia_vencimento            TINYINT NOT NULL DEFAULT 10,
  nome_responsavel          VARCHAR(150),
  telefone_responsavel      VARCHAR(20),
  consentimento_responsavel BOOLEAN DEFAULT FALSE,
  data_matricula            DATE NOT NULL,
  ativo                     BOOLEAN DEFAULT TRUE
);

CREATE TABLE mensalidade (
  id_mensalidade  INT AUTO_INCREMENT PRIMARY KEY,
  id_aluno        INT NOT NULL,
  competencia     CHAR(7) NOT NULL,
  valor           DECIMAL(10,2) NOT NULL,
  data_vencimento DATE NOT NULL,
  data_pagamento  DATE,
  forma_pagamento ENUM('dinheiro','pix','cartao'),
  status          ENUM('pendente','paga') DEFAULT 'pendente',
  UNIQUE (id_aluno, competencia),
  FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno)
);

CREATE TABLE produto (
  id_produto  INT AUTO_INCREMENT PRIMARY KEY,
  nome        VARCHAR(100) NOT NULL,
  preco_venda DECIMAL(10,2) NOT NULL,
  custo       DECIMAL(10,2) NOT NULL DEFAULT 0,
  estoque     INT NOT NULL DEFAULT 0,
  ativo       BOOLEAN DEFAULT TRUE
);

CREATE TABLE venda (
  id_venda    INT AUTO_INCREMENT PRIMARY KEY,
  id_produto  INT NOT NULL,
  id_aluno    INT,
  id_usuario  INT NOT NULL,
  quantidade  INT NOT NULL,
  valor_total DECIMAL(10,2) NOT NULL,
  data_venda  DATE NOT NULL,
  FOREIGN KEY (id_produto) REFERENCES produto(id_produto),
  FOREIGN KEY (id_aluno)   REFERENCES aluno(id_aluno),
  FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

CREATE TABLE aula_particular (
  id_aula      INT AUTO_INCREMENT PRIMARY KEY,
  id_professor INT NOT NULL,
  id_aluno     INT,
  nome_cliente VARCHAR(150),
  data_aula    DATE NOT NULL,
  valor        DECIMAL(10,2) NOT NULL,
  pago         BOOLEAN DEFAULT FALSE,
  FOREIGN KEY (id_professor) REFERENCES usuario(id_usuario),
  FOREIGN KEY (id_aluno)     REFERENCES aluno(id_aluno)
);

CREATE TABLE despesa (
  id_despesa   INT AUTO_INCREMENT PRIMARY KEY,
  descricao    VARCHAR(200) NOT NULL,
  categoria    ENUM('aluguel','energia','material','outros') NOT NULL,
  valor        DECIMAL(10,2) NOT NULL,
  data_despesa DATE NOT NULL
);
