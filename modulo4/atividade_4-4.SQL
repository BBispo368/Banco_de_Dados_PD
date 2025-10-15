-- Criação do banco de dados
CREATE DATABASE Faculdade;
USE Faculdade;

-- Tabela de Professores
CREATE TABLE Professor (
    id_professor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    titulacao VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    data_contratacao DATE DEFAULT (CURRENT_DATE)
);

-- Tabela de Alunos
CREATE TABLE Aluno (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    matricula VARCHAR(20) UNIQUE NOT NULL,
    curso VARCHAR(100),
    data_ingresso DATE DEFAULT (CURRENT_DATE)
);

-- Tabela de Disciplinas
CREATE TABLE Disciplina (
    id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    carga_horaria INT DEFAULT 60,
    id_professor INT,
    FOREIGN KEY (id_professor) REFERENCES Professor(id_professor)
);

-- Inserindo professores
INSERT INTO Professor (nome, titulacao, email)
VALUES 
('Carlos Souza', 'Mestre', 'carlos@faculdade.edu'),
('Ana Lima', 'Doutora', 'ana.lima@faculdade.edu');

-- Inserindo alunos
INSERT INTO Aluno (nome, matricula, curso)
VALUES
('João Pereira', '2025001', 'Sistemas de Informação'),
('Maria Silva', '2025002', 'Engenharia de Produção');

-- Inserindo disciplinas
INSERT INTO Disciplina (nome, carga_horaria, id_professor)
VALUES
('Banco de Dados', 80, 1),
('Engenharia de Software', 60, 2);
