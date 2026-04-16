DROP DATABASE IF EXISTS arranjo;
CREATE DATABASE arranjo;
USE arranjo;

-- =====================
-- USUÁRIOS (LOGIN)
-- =====================
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    tipo ENUM('ADM', 'PROFESSOR') NOT NULL,
    matricula VARCHAR(20) UNIQUE
);

-- =====================
-- PROFESSORES
-- =====================
CREATE TABLE professores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    especialidade VARCHAR(100),
    carga_horaria_semanal INT,
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- =====================
-- ALUNOS
-- =====================
CREATE TABLE alunos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    telefone VARCHAR(20),
    data_nascimento DATE,
    nivel VARCHAR(30),
    quantidade_aulas_disponiveis INT,
    quantidade_aulas_ministradas INT,
    mensalidade DECIMAL(10,2),

    -- status do aluno (ativo/inativo)
    status BOOLEAN,

    -- status do pagamento
    status_pagamento ENUM('PAGO', 'PENDENTE', 'ATRASADO') DEFAULT 'PENDENTE',

    professor_id INT NOT NULL,
    FOREIGN KEY (professor_id) REFERENCES professores(id)
);

-- =====================
-- AGENDA
-- =====================
CREATE TABLE agenda (
    id INT PRIMARY KEY,
    id_professor INT UNIQUE,
    FOREIGN KEY (id_professor) REFERENCES professores(id) ON DELETE CASCADE
);

-- =====================
-- AULAS
-- =====================
CREATE TABLE aula (
    id INT PRIMARY KEY,
    data DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    duracao INT NOT NULL,
    observacao TEXT,
    tipo ENUM('PRESENCIAL', 'ONLINE') NOT NULL,
    id_professor INT NOT NULL,
    FOREIGN KEY (id_professor) REFERENCES professores(id)
);

-- =====================
-- FREQUÊNCIA
-- =====================
CREATE TABLE frequencia (
    id INT PRIMARY KEY,
    status ENUM('PRESENTE', 'AUSENTE', 'JUSTIFICADO', 'CANCELADO', 'REMARCADO') NOT NULL,
    data_registro DATE NOT NULL,
    observacoes TEXT,
    id_aluno INT NOT NULL,
    id_aula INT NOT NULL,
    FOREIGN KEY (id_aluno) REFERENCES alunos(id) ON DELETE CASCADE,
    FOREIGN KEY (id_aula) REFERENCES aula(id) ON DELETE CASCADE,
    UNIQUE (id_aluno, id_aula)
);

-- =====================
-- MATERIAL
-- =====================
CREATE TABLE material (
    id INT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    tipo ENUM('PDF', 'AUDIO', 'VIDEO', 'IMAGEM', 'OUTRO') NOT NULL,
    descricao TEXT,
    data_cadastro DATE NOT NULL,
    id_professor INT NOT NULL,
    FOREIGN KEY (id_professor) REFERENCES professores(id) ON DELETE CASCADE
);


INSERT INTO usuarios (email, senha, tipo)
VALUES ('adm@email.com', '$2y$10$r0gu09/6294MNXB/AfHUyuKlW43HSCCgvFzAo8wfYvvQkO/f9da7S', 'ADM');


SELECT * FROM usuarios;