-- Estrutura e dados iniciais compatíveis com o Java/React atualizados em 06/12/2026.
-- Script de criação para banco novo; não é uma migração de banco já preenchido.
-- Não recria nem apaga tabelas existentes. Os INSERTs abaixo são exemplos iniciais.
SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS HexaDevs2;
USE HexaDevs2;

CREATE TABLE Usuario (
    idUsuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    sobrenome VARCHAR(45) NOT NULL,
    email VARCHAR(45) NOT NULL UNIQUE,
    telefone VARCHAR(11),
    senha VARCHAR(60) NOT NULL,
    ativo TINYINT(1) DEFAULT 1,
    dataCadastro DATETIME,
    dt_nascimento DATE,
    tipo_usuario TINYINT(1)
);

CREATE TABLE Sessao (
	idSessao INT AUTO_INCREMENT PRIMARY KEY,
    Usuario_idUsuario INT NOT NULL,
    jti VARCHAR(36) NOT NULL UNIQUE,
    Ativa BOOLEAN NOT NULL DEFAULT TRUE,
    FOREIGN KEY (Usuario_idUsuario) REFERENCES Usuario(idUsuario)
);

CREATE TABLE Funcionario (
    idFuncionario INT AUTO_INCREMENT PRIMARY KEY,
    Usuario_idUsuario INT NOT NULL UNIQUE,
    cargo ENUM('Cabeleireiro', 'Cabeleireira'),
    especialidade VARCHAR(45),
    FOREIGN KEY (Usuario_idUsuario) REFERENCES Usuario(idUsuario)
);

CREATE TABLE Dependentes (
    idDependentes INT AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    parentesco VARCHAR(45) NOT NULL,
    dt_nascimento DATE,
    Usuario_idUsuario INT NOT NULL,
    PRIMARY KEY (idDependentes, Usuario_idUsuario),
    FOREIGN KEY (Usuario_idUsuario) REFERENCES Usuario(idUsuario)
);

CREATE TABLE Servico (
    idServico INT AUTO_INCREMENT PRIMARY KEY,
    tipoServico VARCHAR(45) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    descricao VARCHAR(45),
    destaque TINYINT(1) NOT NULL DEFAULT 0
);

-- Serviços que cada funcionário está habilitado a realizar
CREATE TABLE Servico_func (
    Funcionario_idFuncionario INT NOT NULL,
    Servico_idServico INT NOT NULL,
    tempo_duracao TIME,
    PRIMARY KEY (Funcionario_idFuncionario, Servico_idServico),
    FOREIGN KEY (Funcionario_idFuncionario)
        REFERENCES Funcionario(idFuncionario),
    FOREIGN KEY (Servico_idServico)
        REFERENCES Servico(idServico)
);

-- Estrutura prevista no modelo novo; a API de bloqueios ainda não está implementada.
CREATE TABLE Bloqueio_salao (
    idBloqueio_salao INT AUTO_INCREMENT PRIMARY KEY,
    data DATE,
    horaInicio TIME,
    horaFim TIME,
    motivo VARCHAR(45),
    Usuario_idUsuario INT NOT NULL,
    FOREIGN KEY (Usuario_idUsuario) REFERENCES Usuario(idUsuario)
);

CREATE TABLE Agendamento (
    idAgendamento INT AUTO_INCREMENT PRIMARY KEY,
    data DATE NOT NULL,
    horario TIME NOT NULL,
    status ENUM('Pendente', 'Confirmado', 'Cancelado', 'Concluido')
        DEFAULT 'Pendente',
    Dependentes_idDependentes INT,
    Dependentes_Usuario_idUsuario INT,
    Usuario_idUsuario INT NOT NULL,
    Funcionario_idFuncionario INT NOT NULL,
    Bloqueio_salao_idBloqueio_salao INT,
    FOREIGN KEY (Bloqueio_salao_idBloqueio_salao) REFERENCES Bloqueio_salao(idBloqueio_salao),
    FOREIGN KEY (Dependentes_idDependentes, Dependentes_Usuario_idUsuario)
        REFERENCES Dependentes(idDependentes, Usuario_idUsuario),
    FOREIGN KEY (Usuario_idUsuario) REFERENCES Usuario(idUsuario),
    FOREIGN KEY (Funcionario_idFuncionario) REFERENCES Funcionario(idFuncionario)
);

CREATE TABLE itemServico (
    Agendamento_idAgendamento INT NOT NULL,
    Servico_idServico INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (Agendamento_idAgendamento, Servico_idServico),
    FOREIGN KEY (Agendamento_idAgendamento) REFERENCES Agendamento(idAgendamento),
    FOREIGN KEY (Servico_idServico) REFERENCES Servico(idServico)
);


-- Estrutura prevista no modelo novo; o Java ainda não grava o motivo nesta tabela.
CREATE TABLE Cancelamento (
    idCancelamento INT AUTO_INCREMENT PRIMARY KEY,
    motivo VARCHAR(45),
    cancelado_em DATE,
    Agendamento_idAgendamento INT NOT NULL,
    Usuario_idUsuario INT NOT NULL,
    FOREIGN KEY (Agendamento_idAgendamento) REFERENCES Agendamento(idAgendamento),
    FOREIGN KEY (Usuario_idUsuario) REFERENCES Usuario(idUsuario)
);

-- Clientes de demonstração (senha dos dois: senha123):
-- Camila Demo: 9 cortes concluídos; confirmar a conclusão do atendimento 220 libera o décimo.
-- Rafael Demo: 10 cortes concluídos; já tem aviso de brinde liberado.
-- Senhas originais (que agora viraram hash com o BCrypt): Ana=senha123, Carlos=senha456, Mariana=senha789, Fred=admin123, Juliana=senha999, Marcos=senha333
INSERT INTO Usuario
(idUsuario, nome, sobrenome, email, telefone, senha, ativo,
 dataCadastro, dt_nascimento, tipo_usuario)
VALUES
(1, 'Ana', 'Silva', 'ana.silva@email.com', '11988887777',
 '$2a$10$/30HJw6DU8UXCUhlVUy82eln74VRC7ZfbBOEfWYAOBOfIO2zTXWv.', 1, '2026-01-10 10:00:00', '1990-05-15', 0),
(2, 'Carlos', 'Oliveira', 'carlos.oli@email.com', '11977776666',
 '$2a$10$76zz6iX4YB0gszKQne43K.3psfWsRu8IspyBOnamwAOBYtUr.I2ia', 1, '2026-01-12 11:30:00', '1985-08-20', 1),
(3, 'Mariana', 'Souza', 'mariana.souza@email.com', '11966665555',
 '$2a$10$d9vudfyKiFju5F/WANzurObN/fTuJn/nF87mu0XivIXgmO.6isGvW', 1, '2026-01-15 14:20:00', '1992-12-01', 0),
(4, 'Fred', 'Admin', 'fred.admin@email.com', '11955554444',
 '$2a$10$jB3/ccpHyt1IsYlQCxpcl.gPyDrKYTV3KKrlyycyU/udT8jVR.b5y', 1, '2026-01-01 08:00:00', '1980-03-10', 2),
(5, 'Juliana', 'Lima', 'juliana.lima@email.com', '11944443333',
 '$2a$10$RjTmqO3DBPdw5LF9q1bLRepLHJq1tIoc/COLV.mIbptnOrTz3k1mK', 1, '2026-02-01 09:00:00', '1988-04-12', 1),
(6, 'Marcos', 'Santos', 'marcos.santos@email.com', '11933332222',
 '$2a$10$kJkcKD1Tf2DFRI9csxY5f.wm.HGEZ5SovSh6xGDCpqtgijrHXS9Mi', 1, '2026-02-10 14:00:00', '1995-11-25', 0),
(101, 'Camila', 'Demo', 'camila.demo@email.com', '11990000101',
 '$2a$10$/30HJw6DU8UXCUhlVUy82eln74VRC7ZfbBOEfWYAOBOfIO2zTXWv.', 1, '2026-11-01 10:00:00', '1995-02-10', 0),
(102, 'Rafael', 'Demo', 'rafael.demo@email.com', '11990000102',
 '$2a$10$/30HJw6DU8UXCUhlVUy82eln74VRC7ZfbBOEfWYAOBOfIO2zTXWv.', 1, '2026-11-01 11:00:00', '1990-08-20', 0);

INSERT INTO Funcionario (idFuncionario, Usuario_idUsuario, cargo)
VALUES (1, 2, 'Cabeleireiro'), (2, 5, 'Cabeleireira');

-- Nascimentos antigos ficam NULL porque não foram informados; novos cadastros exigem a data na API.
INSERT INTO Dependentes (idDependentes, nome, parentesco, Usuario_idUsuario)
VALUES
(1, 'Lucas Silva', 'Filho', 1),
(2, 'Beatriz Souza', 'Filha', 3);

-- Os IDs 1 a 3 preservam os agendamentos de exemplo antigos.
-- Os IDs 4 a 15 são os 12 serviços da tabela do salão exibidos no site.
INSERT INTO Servico (idServico, tipoServico, valor, descricao, destaque)
VALUES
(1, 'Corte de Cabelo', 50.00, NULL, 0),
(2, 'Manicure', 30.00, NULL, 0),
(3, 'Massagem Relaxante', 120.00, NULL, 0),
(4, 'Corte Masculino', 50.00, NULL, 1),
(5, 'Corte Feminino', 60.00, 'Cuidado e acabamento para o seu visual.', 1),
(6, 'Corte Infantil', 45.00, 'Cuidado e acabamento para o seu visual.', 0),
(7, 'Corte c/ Máquina', 45.00, NULL, 0),
(8, 'Corte dos Lados', 40.00, NULL, 0),
(9, 'Barba', 35.00, 'Cuidado e acabamento para o seu visual.', 1),
(10, 'Sobrancelha', 25.00, NULL, 0),
(11, 'Pezinho', 25.00, NULL, 0),
(12, 'Alisante — Só em cima', 30.00, NULL, 0),
(13, 'Alisante — Cabelo todo', 50.00, NULL, 0),
(14, 'Luzes — Só em cima', 70.00, NULL, 0),
(15, 'Luzes — Cabelo todo', 100.00, NULL, 0);

-- Durações estimadas iniciais, ajustáveis pelo salão (não são durações históricas).
-- Carlos e Juliana estão vinculados aos 12 serviços atuais; vínculos antigos são preservados.
INSERT INTO Servico_func
(Funcionario_idFuncionario, Servico_idServico, tempo_duracao)
VALUES
(1, 1, '00:45:00'),
(1, 3, '01:00:00'),
(1, 4, '00:45:00'),
(1, 5, '01:00:00'),
(1, 6, '00:45:00'),
(1, 7, '00:30:00'),
(1, 8, '00:30:00'),
(1, 9, '00:30:00'),
(1, 10, '00:15:00'),
(1, 11, '00:15:00'),
(1, 12, '01:30:00'),
(1, 13, '02:30:00'),
(1, 14, '02:00:00'),
(1, 15, '03:00:00'),
(2, 1, '00:30:00'),
(2, 2, '00:30:00'),
(2, 4, '00:45:00'),
(2, 5, '01:00:00'),
(2, 6, '00:45:00'),
(2, 7, '00:30:00'),
(2, 8, '00:30:00'),
(2, 9, '00:30:00'),
(2, 10, '00:15:00'),
(2, 11, '00:15:00'),
(2, 12, '01:30:00'),
(2, 13, '02:30:00'),
(2, 14, '02:00:00'),
(2, 15, '03:00:00');

-- IDs 201 a 209: nove cortes da Camila; 210 a 219: dez cortes do Rafael.
-- ID 220: atendimento já realizado da Camila, ainda Confirmado, para demonstrar a conclusão.
-- IDs 221 e 222: dias 08 e 09/12/2026 às 19h. Demais exemplos: pendentes, confirmados e cancelado.
INSERT INTO Agendamento (idAgendamento, data, horario, status,
 Dependentes_idDependentes, Dependentes_Usuario_idUsuario,
 Usuario_idUsuario, Funcionario_idFuncionario)
VALUES
(1, '2026-03-20', '14:00:00', 'Confirmado', NULL, NULL, 1, 1),
(2, '2026-03-20', '10:30:00', 'Pendente', 1, 1, 1, 2),
(3, '2026-03-20', '15:30:00', 'Confirmado', NULL, NULL, 6, 1),
(4, '2026-03-20', '17:00:00', 'Confirmado', 2, 3, 3, 1),
(201, '2026-11-17', '10:00:00', 'Concluido', NULL, NULL, 101, 1),
(202, '2026-11-18', '10:00:00', 'Concluido', NULL, NULL, 101, 1),
(203, '2026-11-19', '10:00:00', 'Concluido', NULL, NULL, 101, 1),
(204, '2026-11-20', '10:00:00', 'Concluido', NULL, NULL, 101, 1),
(205, '2026-11-21', '10:00:00', 'Concluido', NULL, NULL, 101, 1),
(206, '2026-11-24', '10:00:00', 'Concluido', NULL, NULL, 101, 1),
(207, '2026-11-25', '10:00:00', 'Concluido', NULL, NULL, 101, 1),
(208, '2026-11-26', '10:00:00', 'Concluido', NULL, NULL, 101, 1),
(209, '2026-11-27', '10:00:00', 'Concluido', NULL, NULL, 101, 1),
(210, '2026-11-14', '14:00:00', 'Concluido', NULL, NULL, 102, 2),
(211, '2026-11-17', '14:00:00', 'Concluido', NULL, NULL, 102, 2),
(212, '2026-11-18', '14:00:00', 'Concluido', NULL, NULL, 102, 2),
(213, '2026-11-19', '14:00:00', 'Concluido', NULL, NULL, 102, 2),
(214, '2026-11-20', '14:00:00', 'Concluido', NULL, NULL, 102, 2),
(215, '2026-11-21', '14:00:00', 'Concluido', NULL, NULL, 102, 2),
(216, '2026-11-24', '14:00:00', 'Concluido', NULL, NULL, 102, 2),
(217, '2026-11-25', '14:00:00', 'Concluido', NULL, NULL, 102, 2),
(218, '2026-11-26', '14:00:00', 'Concluido', NULL, NULL, 102, 2),
(219, '2026-11-27', '14:00:00', 'Concluido', NULL, NULL, 102, 2),
(220, '2026-12-05', '15:00:00', 'Confirmado', NULL, NULL, 101, 1),
(221, '2026-12-08', '19:00:00', 'Confirmado', NULL, NULL, 101, 1),
(222, '2026-12-09', '19:00:00', 'Confirmado', NULL, NULL, 102, 2),
(223, '2026-12-08', '14:00:00', 'Pendente', NULL, NULL, 102, 1),
(224, '2026-12-10', '13:00:00', 'Pendente', NULL, NULL, 101, 2),
(225, '2026-12-11', '16:00:00', 'Cancelado', NULL, NULL, 101, 1),
(226, '2026-12-12', '10:00:00', 'Confirmado', NULL, NULL, 102, 2);


INSERT INTO itemServico (Agendamento_idAgendamento, Servico_idServico, preco_unitario)
VALUES
(1, 1, 50.00),
(2, 2, 30.00),
(3, 1, 50.00),
(4, 3, 120.00),
(201, 5, 60.00),
(202, 5, 60.00),
(203, 5, 60.00),
(204, 5, 60.00),
(205, 5, 60.00),
(206, 5, 60.00),
(207, 5, 60.00),
(208, 5, 60.00),
(209, 5, 60.00),
(210, 4, 50.00),
(211, 4, 50.00),
(212, 4, 50.00),
(213, 4, 50.00),
(214, 4, 50.00),
(215, 4, 50.00),
(216, 4, 50.00),
(217, 4, 50.00),
(218, 4, 50.00),
(219, 4, 50.00),
(220, 5, 60.00),
(221, 5, 60.00),
(222, 4, 50.00),
(223, 5, 60.00),
(224, 14, 70.00),
(225, 9, 35.00),
(226, 12, 30.00);

-- 1. Todos os agendamentos, cliente, serviço e funcionário escolhido
SELECT
    a.idAgendamento,
    a.data,
    a.horario,
    a.status,
    COALESCE(d.nome, cliente.nome) AS cliente_atendido,
    s.tipoServico,
    funcionario_usuario.nome AS funcionario_nome,
    funcionario_usuario.sobrenome AS funcionario_sobrenome
FROM Agendamento AS a
JOIN Usuario AS cliente
    ON a.Usuario_idUsuario = cliente.idUsuario
LEFT JOIN Dependentes AS d
    ON a.Dependentes_idDependentes = d.idDependentes
    AND a.Dependentes_Usuario_idUsuario = d.Usuario_idUsuario
JOIN Funcionario AS f
    ON a.Funcionario_idFuncionario = f.idFuncionario
JOIN Usuario AS funcionario_usuario
    ON f.Usuario_idUsuario = funcionario_usuario.idUsuario
JOIN itemServico AS item
    ON a.idAgendamento = item.Agendamento_idAgendamento
JOIN Servico AS s
    ON item.Servico_idServico = s.idServico
ORDER BY a.data, a.horario;

-- 2. Lista de dependentes
SELECT
    idDependentes,
    nome,
    parentesco,
    dt_nascimento,
    Usuario_idUsuario
FROM Dependentes;

-- 3. Agendamentos feitos para dependentes
SELECT
    a.idAgendamento,
    a.data,
    a.horario,
    a.status,
    d.nome AS dependente_nome,
    d.parentesco,
    titular.nome AS titular_nome
FROM Agendamento AS a
JOIN Dependentes AS d
    ON a.Dependentes_idDependentes = d.idDependentes
    AND a.Dependentes_Usuario_idUsuario = d.Usuario_idUsuario
JOIN Usuario AS titular
    ON d.Usuario_idUsuario = titular.idUsuario
WHERE a.Dependentes_idDependentes IS NOT NULL;

-- 4. Todos os atendimentos de um dia específico
SELECT
    a.idAgendamento,
    a.data,
    a.horario,
    a.status,
    COALESCE(d.nome, titular.nome) AS pessoa_atendida,
    CASE
        WHEN a.Dependentes_idDependentes IS NOT NULL THEN 'Dependente'
        ELSE 'Titular'
    END AS tipo_cliente,
    s.tipoServico,
    item.preco_unitario
FROM Agendamento AS a
JOIN Usuario AS titular
    ON a.Usuario_idUsuario = titular.idUsuario
LEFT JOIN Dependentes AS d
    ON a.Dependentes_idDependentes = d.idDependentes
    AND a.Dependentes_Usuario_idUsuario = d.Usuario_idUsuario
JOIN itemServico AS item
    ON a.idAgendamento = item.Agendamento_idAgendamento
JOIN Servico AS s
    ON item.Servico_idServico = s.idServico
WHERE a.data = '2026-03-20'
ORDER BY a.horario;

-- 5. esse select mostra todos os agendamentos que o funcionario tem naquele dia, tanto de titulares, tanto de dependentes 
SELECT
    a.idAgendamento,
    a.data,
    a.horario,
    a.status,
    COALESCE(d.nome, titular.nome) AS cliente_atendido,
    CASE
        WHEN a.Dependentes_idDependentes IS NOT NULL THEN 'Dependente'
        ELSE 'Titular'
    END AS tipo_cliente,
    s.tipoServico
FROM Agendamento AS a
JOIN Usuario AS titular
    ON a.Usuario_idUsuario = titular.idUsuario
LEFT JOIN Dependentes AS d
    ON a.Dependentes_idDependentes = d.idDependentes
    AND a.Dependentes_Usuario_idUsuario = d.Usuario_idUsuario
JOIN itemServico AS item
    ON a.idAgendamento = item.Agendamento_idAgendamento
JOIN Servico AS s
    ON item.Servico_idServico = s.idServico
WHERE a.Funcionario_idFuncionario = 2
  AND a.data = '2026-03-20'
ORDER BY a.horario;

-- 6. Serviços que um funcionário pode realizar
SELECT
    f.idFuncionario,
    u.nome,
    u.sobrenome,
    s.idServico,
    s.tipoServico,
    sf.tempo_duracao
FROM Funcionario AS f
JOIN Usuario AS u
    ON f.Usuario_idUsuario = u.idUsuario
JOIN Servico_func AS sf
    ON f.idFuncionario = sf.Funcionario_idFuncionario
JOIN Servico AS s
    ON sf.Servico_idServico = s.idServico
WHERE f.idFuncionario = 2;
