
CREATE DATABASE IF NOT EXISTS HexaDevs3;
USE HexaDevs3;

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
    jti VARCHAR(36) NOT NULL UNIQUE,
    ativa TINYINT NOT NULL,
    Usuario_idUsuario INT NOT NULL,

    FOREIGN KEY (Usuario_idUsuario)
        REFERENCES Usuario(idUsuario)
);

CREATE TABLE Funcionario (
    idFuncionario INT AUTO_INCREMENT PRIMARY KEY,
    Usuario_idUsuario INT NOT NULL UNIQUE,
    cargo ENUM('Cabeleireiro', 'Manicure', 'Massagista') NOT NULL,
    especialidade VARCHAR(45),

    FOREIGN KEY (Usuario_idUsuario)
        REFERENCES Usuario(idUsuario)
);

CREATE TABLE Dependentes (
    idDependentes INT AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    parentesco VARCHAR(45) NOT NULL,
    dt_nascimento DATE,
    Usuario_idUsuario INT NOT NULL,

    PRIMARY KEY (idDependentes, Usuario_idUsuario),

    FOREIGN KEY (Usuario_idUsuario)
        REFERENCES Usuario(idUsuario)
);

CREATE TABLE Servico (
    idServico INT AUTO_INCREMENT PRIMARY KEY,
    tipoServico VARCHAR(45) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    descricao VARCHAR(45),
    destaque TINYINT(1)
);

CREATE TABLE Servico_func (
    Servico_idServico INT NOT NULL,
    tempo_duracao TIME,
    Funcionario_idFuncionario INT NOT NULL,

    PRIMARY KEY (Servico_idServico, Funcionario_idFuncionario),

    FOREIGN KEY (Servico_idServico)
        REFERENCES Servico(idServico),

    FOREIGN KEY (Funcionario_idFuncionario)
        REFERENCES Funcionario(idFuncionario)
);

CREATE TABLE Bloqueio_salao (
    idBloqueio_salao INT AUTO_INCREMENT PRIMARY KEY,
    data DATE NOT NULL,
    horaInicio TIME NOT NULL,
    horaFim TIME NOT NULL,
    motivo VARCHAR(45),
    Usuario_idUsuario INT NOT NULL,

    FOREIGN KEY (Usuario_idUsuario)
        REFERENCES Usuario(idUsuario)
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

    FOREIGN KEY (Dependentes_idDependentes, Dependentes_Usuario_idUsuario)
        REFERENCES Dependentes(idDependentes, Usuario_idUsuario),

    FOREIGN KEY (Usuario_idUsuario)
        REFERENCES Usuario(idUsuario),

    FOREIGN KEY (Funcionario_idFuncionario)
        REFERENCES Funcionario(idFuncionario),

    FOREIGN KEY (Bloqueio_salao_idBloqueio_salao)
        REFERENCES Bloqueio_salao(idBloqueio_salao)
);

select * from usuario;
CREATE TABLE itemServico (
    Agendamento_idAgendamento INT NOT NULL,
    Servico_idServico INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (Agendamento_idAgendamento, Servico_idServico),

    FOREIGN KEY (Agendamento_idAgendamento)
        REFERENCES Agendamento(idAgendamento),

    FOREIGN KEY (Servico_idServico)
        REFERENCES Servico(idServico)
);

CREATE TABLE Cancelamento (
    idCancelamento INT AUTO_INCREMENT PRIMARY KEY,
    motivo VARCHAR(45),
    cancelado_em DATE,
    Agendamento_idAgendamento INT NOT NULL,
    Usuario_idUsuario INT NOT NULL,

    FOREIGN KEY (Agendamento_idAgendamento)
        REFERENCES Agendamento(idAgendamento),

    FOREIGN KEY (Usuario_idUsuario)
        REFERENCES Usuario(idUsuario)
);


INSERT INTO Usuario
(idUsuario, nome, sobrenome, email, telefone, senha, ativo,
 dataCadastro, dt_nascimento, tipo_usuario)
VALUES
(1, 'Ana', 'Silva', 'ana.silva@email.com', '11988887777',
 '$2a$10$/30HJw6DU8UXCUhlVUy82eln74VRC7ZfbBOEfWYAOBOfIO2zTXWv.',
 1, '2026-01-10 10:00:00', '1990-05-15', 0),

(2, 'Carlos', 'Oliveira', 'carlos.oli@email.com', '11977776666',
 '$2a$10$76zz6iX4YB0gszKQne43K.3psfWsRu8IspyBOnamwAOBYtUr.I2ia',
 1, '2026-01-12 11:30:00', '1985-08-20', 1),

(3, 'Mariana', 'Souza', 'mariana.souza@email.com', '11966665555',
 '$2a$10$d9vudfyKiFju5F/WANzurObN/fTuJn/nF87mu0XivIXgmO.6isGvW',
 1, '2026-01-15 14:20:00', '1992-12-01', 0),

(4, 'Fred', 'Admin', 'fred.admin@email.com', '11955554444',
 '$2a$10$jB3/ccpHyt1IsYlQCxpcl.gPyDrKYTV3KKrlyycyU/udT8jVR.b5y',
 1, '2026-01-01 08:00:00', '1980-03-10', 2),

(5, 'Juliana', 'Lima', 'juliana.lima@email.com', '11944443333',
 '$2a$10$RjTmqO3DBPdw5LF9q1bLRepLHJq1tIoc/COLV.mIbptnOrTz3k1mK',
 1, '2026-02-01 09:00:00', '1988-04-12', 1),

(6, 'Marcos', 'Santos', 'marcos.santos@email.com', '11933332222',
 '$2a$10$kJkcKD1Tf2DFRI9csxY5f.wm.HGEZ5SovSh6xGDCpqtgijrHXS9Mi',
 1, '2026-02-10 14:00:00', '1995-11-25', 0);


INSERT INTO Sessao (idSessao, ativa, Usuario_idUsuario, jti)
VALUES
(1, 1, 1, UUID()),
(2, 1, 2, UUID()),
(3, 0, 3, UUID());


INSERT INTO Funcionario
(idFuncionario, Usuario_idUsuario, cargo, especialidade)
VALUES
(1, 2, 'Cabeleireiro', 'Cortes e tratamentos'),
(2, 5, 'Manicure', 'Unhas e cuidados');



INSERT INTO Dependentes
(idDependentes, nome, parentesco, dt_nascimento, Usuario_idUsuario)
VALUES
(1, 'Lucas Silva', 'Filho', '2015-06-10', 1),
(2, 'Beatriz Souza', 'Filha', '2018-09-20', 3);


INSERT INTO Servico
(idServico, tipoServico, valor, descricao, destaque)
VALUES
(1, 'Corte de Cabelo', 50.00, 'Corte tradicional', 1),
(2, 'Manicure', 30.00, 'Cuidados com as unhas', 0),
(3, 'Massagem Relaxante', 120.00, 'Massagem corporal', 1);


INSERT INTO Servico_func
(Servico_idServico, tempo_duracao, Funcionario_idFuncionario)
VALUES
(1, '00:45:00', 1),
(3, '01:00:00', 1),
(2, '00:30:00', 2),
(1, '00:30:00', 2);


INSERT INTO Bloqueio_salao
(idBloqueio_salao, data, horaInicio, horaFim, motivo, Usuario_idUsuario)
VALUES
(1, '2026-03-21', '12:00:00', '13:00:00', 'Manutencao', 4);


USE HexaDevs3;

INSERT INTO Agendamento
(idAgendamento, data, horario, status,
 Dependentes_idDependentes, Dependentes_Usuario_idUsuario,
 Usuario_idUsuario, Funcionario_idFuncionario, Bloqueio_salao_idBloqueio_salao)
VALUES
(20, '2026-12-01', '08:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(21, '2026-12-01', '09:00:00', 'Confirmado', NULL, NULL, 3, 2, NULL),
(22, '2026-12-01', '10:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(23, '2026-12-01', '11:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(24, '2026-12-01', '13:00:00', 'Confirmado', 2, 3, 3, 1, NULL),
(25, '2026-12-01', '14:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(26, '2026-12-01', '15:00:00', 'Concluido', NULL, NULL, 3, 1, NULL),
(27, '2026-12-01', '16:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(28, '2026-12-02', '08:00:00', 'Confirmado', 1, 1, 1, 1, NULL),
(29, '2026-12-02', '09:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(30, '2026-12-02', '10:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(31, '2026-12-02', '11:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(32, '2026-12-02', '13:00:00', 'Confirmado', NULL, NULL, 6, 1, NULL),
(33, '2026-12-02', '14:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(34, '2026-12-02', '15:00:00', 'Concluido', 2, 3, 3, 1, NULL),
(35, '2026-12-02', '16:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(36, '2026-12-03', '08:00:00', 'Confirmado', NULL, NULL, 3, 1, NULL),
(37, '2026-12-03', '09:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(38, '2026-12-03', '10:00:00', 'Concluido', 1, 1, 1, 1, NULL),
(39, '2026-12-03', '11:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(40, '2026-12-03', '13:00:00', 'Confirmado', NULL, NULL, 1, 1, NULL),
(41, '2026-12-03', '14:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(42, '2026-12-03', '15:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(43, '2026-12-03', '16:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(44, '2026-12-04', '08:00:00', 'Confirmado', 2, 3, 3, 1, NULL),
(45, '2026-12-04', '09:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(46, '2026-12-04', '10:00:00', 'Concluido', NULL, NULL, 3, 1, NULL),
(47, '2026-12-04', '11:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(48, '2026-12-04', '13:00:00', 'Confirmado', 1, 1, 1, 1, NULL),
(49, '2026-12-04', '14:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(50, '2026-12-04', '15:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(51, '2026-12-04', '16:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(52, '2026-12-05', '08:00:00', 'Confirmado', NULL, NULL, 6, 1, NULL),
(53, '2026-12-05', '09:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(54, '2026-12-05', '10:00:00', 'Concluido', 2, 3, 3, 1, NULL),
(55, '2026-12-05', '11:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(56, '2026-12-05', '13:00:00', 'Confirmado', NULL, NULL, 3, 1, NULL),
(57, '2026-12-05', '14:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(58, '2026-12-05', '15:00:00', 'Concluido', 1, 1, 1, 1, NULL),
(59, '2026-12-05', '16:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(60, '2026-12-06', '08:00:00', 'Confirmado', NULL, NULL, 1, 1, NULL),
(61, '2026-12-06', '09:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(62, '2026-12-06', '10:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(63, '2026-12-06', '11:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(64, '2026-12-06', '13:00:00', 'Confirmado', 2, 3, 3, 1, NULL),
(65, '2026-12-06', '14:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(66, '2026-12-06', '15:00:00', 'Concluido', NULL, NULL, 3, 1, NULL),
(67, '2026-12-06', '16:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(68, '2026-12-07', '08:00:00', 'Confirmado', 1, 1, 1, 1, NULL),
(69, '2026-12-07', '09:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(70, '2026-12-07', '10:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(71, '2026-12-07', '11:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(72, '2026-12-07', '13:00:00', 'Confirmado', NULL, NULL, 6, 1, NULL),
(73, '2026-12-07', '14:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(74, '2026-12-07', '15:00:00', 'Concluido', 2, 3, 3, 1, NULL),
(75, '2026-12-07', '16:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(76, '2026-12-08', '08:00:00', 'Confirmado', NULL, NULL, 3, 1, NULL),
(77, '2026-12-08', '09:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(78, '2026-12-08', '10:00:00', 'Concluido', 1, 1, 1, 1, NULL),
(79, '2026-12-08', '11:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(80, '2026-12-08', '13:00:00', 'Confirmado', NULL, NULL, 1, 1, NULL),
(81, '2026-12-08', '14:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(82, '2026-12-08', '15:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(83, '2026-12-08', '16:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(84, '2026-12-09', '08:00:00', 'Confirmado', 2, 3, 3, 1, NULL),
(85, '2026-12-09', '09:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(86, '2026-12-09', '10:00:00', 'Concluido', NULL, NULL, 3, 1, NULL),
(87, '2026-12-09', '11:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(88, '2026-12-09', '13:00:00', 'Confirmado', 1, 1, 1, 1, NULL),
(89, '2026-12-09', '14:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(90, '2026-12-09', '15:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(91, '2026-12-09', '16:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(92, '2026-12-10', '08:00:00', 'Confirmado', NULL, NULL, 6, 1, NULL),
(93, '2026-12-10', '09:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(94, '2026-12-10', '10:00:00', 'Concluido', 2, 3, 3, 1, NULL),
(95, '2026-12-10', '11:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(96, '2026-12-10', '13:00:00', 'Confirmado', NULL, NULL, 3, 1, NULL),
(97, '2026-12-10', '14:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(98, '2026-12-10', '15:00:00', 'Concluido', 1, 1, 1, 1, NULL),
(99, '2026-12-10', '16:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(100, '2026-12-11', '08:00:00', 'Confirmado', NULL, NULL, 1, 1, NULL),
(101, '2026-12-11', '09:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(102, '2026-12-11', '10:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(103, '2026-12-11', '11:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(104, '2026-12-11', '13:00:00', 'Confirmado', 2, 3, 3, 1, NULL),
(105, '2026-12-11', '14:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(106, '2026-12-11', '15:00:00', 'Concluido', NULL, NULL, 3, 1, NULL),
(107, '2026-12-11', '16:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(108, '2026-12-12', '08:00:00', 'Confirmado', 1, 1, 1, 1, NULL),
(109, '2026-12-12', '09:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(110, '2026-12-12', '10:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(111, '2026-12-12', '11:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(112, '2026-12-12', '13:00:00', 'Confirmado', NULL, NULL, 6, 1, NULL),
(113, '2026-12-12', '14:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(114, '2026-12-12', '15:00:00', 'Concluido', 2, 3, 3, 1, NULL),
(115, '2026-12-12', '16:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(116, '2026-12-13', '08:00:00', 'Confirmado', NULL, NULL, 3, 1, NULL),
(117, '2026-12-13', '09:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(118, '2026-12-13', '10:00:00', 'Concluido', 1, 1, 1, 1, NULL),
(119, '2026-12-13', '11:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(120, '2026-12-13', '13:00:00', 'Confirmado', NULL, NULL, 1, 1, NULL),
(121, '2026-12-13', '14:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(122, '2026-12-13', '15:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(123, '2026-12-13', '16:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(124, '2026-12-14', '08:00:00', 'Confirmado', 2, 3, 3, 1, NULL),
(125, '2026-12-14', '09:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(126, '2026-12-14', '10:00:00', 'Concluido', NULL, NULL, 3, 1, NULL),
(127, '2026-12-14', '11:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(128, '2026-12-14', '13:00:00', 'Confirmado', 1, 1, 1, 1, NULL),
(129, '2026-12-14', '14:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(130, '2026-12-14', '15:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(131, '2026-12-14', '16:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(132, '2026-12-15', '08:00:00', 'Confirmado', NULL, NULL, 6, 1, NULL),
(133, '2026-12-15', '09:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(134, '2026-12-15', '10:00:00', 'Concluido', 2, 3, 3, 1, NULL),
(135, '2026-12-15', '11:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(136, '2026-12-15', '13:00:00', 'Confirmado', NULL, NULL, 3, 1, NULL),
(137, '2026-12-15', '14:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(138, '2026-12-15', '15:00:00', 'Concluido', 1, 1, 1, 1, NULL),
(139, '2026-12-15', '16:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(140, '2026-12-16', '08:00:00', 'Confirmado', NULL, NULL, 1, 1, NULL),
(141, '2026-12-16', '09:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(142, '2026-12-16', '10:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(143, '2026-12-16', '11:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(144, '2026-12-16', '13:00:00', 'Confirmado', 2, 3, 3, 1, NULL),
(145, '2026-12-16', '14:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(146, '2026-12-16', '15:00:00', 'Concluido', NULL, NULL, 3, 1, NULL),
(147, '2026-12-16', '16:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(148, '2026-12-17', '08:00:00', 'Confirmado', 1, 1, 1, 1, NULL),
(149, '2026-12-17', '09:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(150, '2026-12-17', '10:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(151, '2026-12-17', '11:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(152, '2026-12-17', '13:00:00', 'Confirmado', NULL, NULL, 6, 1, NULL),
(153, '2026-12-17', '14:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(154, '2026-12-17', '15:00:00', 'Concluido', 2, 3, 3, 1, NULL),
(155, '2026-12-17', '16:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(156, '2026-12-18', '08:00:00', 'Confirmado', NULL, NULL, 3, 1, NULL),
(157, '2026-12-18', '09:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(158, '2026-12-18', '10:00:00', 'Concluido', 1, 1, 1, 1, NULL),
(159, '2026-12-18', '11:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(160, '2026-12-18', '13:00:00', 'Confirmado', NULL, NULL, 1, 1, NULL),
(161, '2026-12-18', '14:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(162, '2026-12-18', '15:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(163, '2026-12-18', '16:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(164, '2026-12-19', '08:00:00', 'Confirmado', 2, 3, 3, 1, NULL),
(165, '2026-12-19', '09:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(166, '2026-12-19', '10:00:00', 'Concluido', NULL, NULL, 3, 1, NULL),
(167, '2026-12-19', '11:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(168, '2026-12-19', '13:00:00', 'Confirmado', 1, 1, 1, 1, NULL),
(169, '2026-12-19', '14:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(170, '2026-12-19', '15:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(171, '2026-12-19', '16:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(172, '2026-12-20', '08:00:00', 'Confirmado', NULL, NULL, 6, 1, NULL),
(173, '2026-12-20', '09:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(174, '2026-12-20', '10:00:00', 'Concluido', 2, 3, 3, 1, NULL),
(175, '2026-12-20', '11:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(176, '2026-12-20', '13:00:00', 'Confirmado', NULL, NULL, 3, 1, NULL),
(177, '2026-12-20', '14:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(178, '2026-12-20', '15:00:00', 'Concluido', 1, 1, 1, 1, NULL),
(179, '2026-12-20', '16:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(180, '2026-12-21', '08:00:00', 'Confirmado', NULL, NULL, 1, 1, NULL),
(181, '2026-12-21', '09:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(182, '2026-12-21', '10:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(183, '2026-12-21', '11:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(184, '2026-12-21', '13:00:00', 'Confirmado', 2, 3, 3, 1, NULL),
(185, '2026-12-21', '14:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(186, '2026-12-21', '15:00:00', 'Concluido', NULL, NULL, 3, 1, NULL),
(187, '2026-12-21', '16:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(188, '2026-12-22', '08:00:00', 'Confirmado', 1, 1, 1, 1, NULL),
(189, '2026-12-22', '09:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(190, '2026-12-22', '10:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(191, '2026-12-22', '11:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(192, '2026-12-22', '13:00:00', 'Confirmado', NULL, NULL, 6, 1, NULL),
(193, '2026-12-22', '14:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(194, '2026-12-22', '15:00:00', 'Concluido', 2, 3, 3, 1, NULL),
(195, '2026-12-22', '16:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(196, '2026-12-23', '08:00:00', 'Confirmado', NULL, NULL, 3, 1, NULL),
(197, '2026-12-23', '09:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(198, '2026-12-23', '10:00:00', 'Concluido', 1, 1, 1, 1, NULL),
(199, '2026-12-23', '11:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(200, '2026-12-23', '13:00:00', 'Confirmado', NULL, NULL, 1, 1, NULL),
(201, '2026-12-23', '14:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(202, '2026-12-23', '15:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(203, '2026-12-23', '16:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(204, '2026-12-24', '08:00:00', 'Confirmado', 2, 3, 3, 1, NULL),
(205, '2026-12-24', '09:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(206, '2026-12-24', '10:00:00', 'Concluido', NULL, NULL, 3, 1, NULL),
(207, '2026-12-24', '11:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(208, '2026-12-24', '13:00:00', 'Confirmado', 1, 1, 1, 1, NULL),
(209, '2026-12-24', '14:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(210, '2026-12-24', '15:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(211, '2026-12-24', '16:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(212, '2026-12-25', '08:00:00', 'Confirmado', NULL, NULL, 6, 1, NULL),
(213, '2026-12-25', '09:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(214, '2026-12-25', '10:00:00', 'Concluido', 2, 3, 3, 1, NULL),
(215, '2026-12-25', '11:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(216, '2026-12-25', '13:00:00', 'Confirmado', NULL, NULL, 3, 1, NULL),
(217, '2026-12-25', '14:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(218, '2026-12-25', '15:00:00', 'Concluido', 1, 1, 1, 1, NULL),
(219, '2026-12-25', '16:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(220, '2026-12-26', '08:00:00', 'Confirmado', NULL, NULL, 1, 1, NULL),
(221, '2026-12-26', '09:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(222, '2026-12-26', '10:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(223, '2026-12-26', '11:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(224, '2026-12-26', '13:00:00', 'Confirmado', 2, 3, 3, 1, NULL),
(225, '2026-12-26', '14:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(226, '2026-12-26', '15:00:00', 'Concluido', NULL, NULL, 3, 1, NULL),
(227, '2026-12-26', '16:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(228, '2026-12-27', '08:00:00', 'Confirmado', 1, 1, 1, 1, NULL),
(229, '2026-12-27', '09:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(230, '2026-12-27', '10:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(231, '2026-12-27', '11:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(232, '2026-12-27', '13:00:00', 'Confirmado', NULL, NULL, 6, 1, NULL),
(233, '2026-12-27', '14:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(234, '2026-12-27', '15:00:00', 'Concluido', 2, 3, 3, 1, NULL),
(235, '2026-12-27', '16:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(236, '2026-12-28', '08:00:00', 'Confirmado', NULL, NULL, 3, 1, NULL),
(237, '2026-12-28', '09:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(238, '2026-12-28', '10:00:00', 'Concluido', 1, 1, 1, 1, NULL),
(239, '2026-12-28', '11:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(240, '2026-12-28', '13:00:00', 'Confirmado', NULL, NULL, 1, 1, NULL),
(241, '2026-12-28', '14:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(242, '2026-12-28', '15:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(243, '2026-12-28', '16:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(244, '2026-12-29', '08:00:00', 'Confirmado', 2, 3, 3, 1, NULL),
(245, '2026-12-29', '09:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(246, '2026-12-29', '10:00:00', 'Concluido', NULL, NULL, 3, 1, NULL),
(247, '2026-12-29', '11:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(248, '2026-12-29', '13:00:00', 'Confirmado', 1, 1, 1, 1, NULL),
(249, '2026-12-29', '14:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(250, '2026-12-29', '15:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(251, '2026-12-29', '16:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(252, '2026-12-30', '08:00:00', 'Confirmado', NULL, NULL, 6, 1, NULL),
(253, '2026-12-30', '09:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(254, '2026-12-30', '10:00:00', 'Concluido', 2, 3, 3, 1, NULL),
(255, '2026-12-30', '11:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(256, '2026-12-30', '13:00:00', 'Confirmado', NULL, NULL, 3, 1, NULL),
(257, '2026-12-30', '14:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(258, '2026-12-30', '15:00:00', 'Concluido', 1, 1, 1, 1, NULL),
(259, '2026-12-30', '16:00:00', 'Concluido', 2, 3, 3, 2, NULL),
(260, '2026-12-31', '08:00:00', 'Confirmado', NULL, NULL, 1, 1, NULL),
(261, '2026-12-31', '09:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(262, '2026-12-31', '10:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(263, '2026-12-31', '11:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(264, '2026-12-31', '13:00:00', 'Confirmado', 2, 3, 3, 1, NULL),
(265, '2026-12-31', '14:00:00', 'Concluido', NULL, NULL, 1, 2, NULL),
(266, '2026-12-31', '15:00:00', 'Concluido', NULL, NULL, 3, 1, NULL),
(267, '2026-12-31', '16:00:00', 'Concluido', NULL, NULL, 6, 2, NULL),
(268, '2026-12-07', '17:00:00', 'Concluido', NULL, NULL, 1, 1, NULL),
(269, '2026-12-14', '17:00:00', 'Concluido', NULL, NULL, 3, 2, NULL),
(270, '2026-12-21', '17:00:00', 'Concluido', NULL, NULL, 6, 1, NULL),
(271, '2026-12-28', '17:00:00', 'Concluido', 1, 1, 1, 2, NULL),
(272, '2026-12-08', '18:00:00', 'Cancelado', NULL, NULL, 3, 2, NULL),
(273, '2026-12-12', '18:30:00', 'Pendente', NULL, NULL, 1, 2, NULL),
(274, '2026-12-16', '18:00:00', 'Cancelado', 1, 1, 1, 2, NULL),
(275, '2026-12-20', '18:30:00', 'Pendente', NULL, NULL, 6, 1, NULL),
(276, '2026-12-24', '18:00:00', 'Cancelado', NULL, NULL, 6, 1, NULL),
(277, '2026-12-28', '18:30:00', 'Pendente', 2, 3, 3, 2, NULL),
-- JANEIRO 2026 (6 agendamentos)
(278, '2026-01-08', '09:00:00', 'Concluido',  NULL, NULL, 1, 1, NULL),
(279, '2026-01-12', '10:30:00', 'Concluido',  1,    1,    1, 2, NULL),
(280, '2026-01-16', '14:00:00', 'Concluido',  NULL, NULL, 3, 1, NULL),
(281, '2026-01-21', '11:00:00', 'Cancelado',  NULL, NULL, 6, 2, NULL),
(282, '2026-01-25', '15:00:00', 'Concluido',  2,    3,    3, 2, NULL),
(283, '2026-01-29', '16:00:00', 'Concluido',  NULL, NULL, 6, 1, NULL),

-- FEVEREIRO 2026 (5 agendamentos)
(284, '2026-02-04', '09:30:00', 'Concluido',  NULL, NULL, 3, 1, NULL),
(285, '2026-02-10', '11:00:00', 'Concluido',  NULL, NULL, 1, 2, NULL),
(286, '2026-02-14', '14:30:00', 'Concluido',  1,    1,    1, 1, NULL),
(287, '2026-02-20', '10:00:00', 'Cancelado',  NULL, NULL, 3, 2, NULL),
(288, '2026-02-26', '15:30:00', 'Concluido',  NULL, NULL, 6, 1, NULL),

-- MARCO 2026 (7 agendamentos)
(289, '2026-03-03', '08:30:00', 'Concluido',  NULL, NULL, 1, 1, NULL),
(290, '2026-03-07', '10:00:00', 'Concluido',  2,    3,    3, 2, NULL),
(291, '2026-03-11', '13:30:00', 'Concluido',  NULL, NULL, 6, 1, NULL),
(292, '2026-03-15', '15:00:00', 'Cancelado',  1,    1,    1, 2, NULL),
(293, '2026-03-19', '09:00:00', 'Concluido',  NULL, NULL, 3, 1, NULL),
(294, '2026-03-24', '11:30:00', 'Concluido',  NULL, NULL, 6, 2, NULL),
(295, '2026-03-28', '16:00:00', 'Concluido',  NULL, NULL, 1, 1, NULL),

-- ABRIL 2026 (6 agendamentos)
(296, '2026-04-02', '09:00:00', 'Concluido',  NULL, NULL, 6, 1, NULL),
(297, '2026-04-08', '10:30:00', 'Concluido',  NULL, NULL, 1, 2, NULL),
(298, '2026-04-13', '14:00:00', 'Concluido',  2,    3,    3, 1, NULL),
(299, '2026-04-18', '15:30:00', 'Cancelado',  NULL, NULL, 6, 1, NULL),
(300, '2026-04-23', '11:00:00', 'Concluido',  NULL, NULL, 3, 2, NULL),
(301, '2026-04-28', '16:30:00', 'Concluido',  1,    1,    1, 1, NULL),

-- MAIO 2026 (8 agendamentos)
(302, '2026-05-04', '09:00:00', 'Concluido',  NULL, NULL, 1, 1, NULL),
(303, '2026-05-07', '10:00:00', 'Concluido',  NULL, NULL, 3, 2, NULL),
(304, '2026-05-09', '11:30:00', 'Concluido',  NULL, NULL, 6, 1, NULL),
(305, '2026-05-14', '14:00:00', 'Concluido',  2,    3,    3, 2, NULL),
(306, '2026-05-18', '15:00:00', 'Cancelado',  NULL, NULL, 1, 1, NULL),
(307, '2026-05-21', '09:30:00', 'Concluido',  NULL, NULL, 6, 2, NULL),
(308, '2026-05-26', '13:00:00', 'Concluido',  1,    1,    1, 1, NULL),
(309, '2026-05-30', '16:00:00', 'Concluido',  NULL, NULL, 3, 1, NULL),

-- JUNHO 2026 (6 agendamentos)
(310, '2026-06-05', '09:00:00', 'Concluido',  NULL, NULL, 3, 1, NULL),
(311, '2026-06-10', '11:00:00', 'Concluido',  NULL, NULL, 6, 2, NULL),
(312, '2026-06-15', '14:30:00', 'Cancelado',  NULL, NULL, 3, 2, NULL),
(313, '2026-06-19', '10:00:00', 'Concluido',  1,    1,    1, 1, NULL),
(314, '2026-06-24', '15:00:00', 'Concluido',  NULL, NULL, 1, 2, NULL),
(315, '2026-06-29', '16:30:00', 'Concluido',  2,    3,    3, 1, NULL),

-- JULHO 2026 (7 agendamentos)
(316, '2026-07-03', '08:30:00', 'Concluido',  1,    1,    1, 1, NULL),
(317, '2026-07-08', '10:00:00', 'Concluido',  2,    3,    3, 2, NULL),
(318, '2026-07-12', '13:30:00', 'Concluido',  NULL, NULL, 6, 1, NULL),
(319, '2026-07-17', '15:00:00', 'Concluido',  NULL, NULL, 1, 2, NULL),
(320, '2026-07-21', '09:30:00', 'Cancelado',  NULL, NULL, 6, 1, NULL),
(321, '2026-07-25', '11:00:00', 'Concluido',  NULL, NULL, 3, 1, NULL),
(322, '2026-07-30', '16:00:00', 'Concluido',  NULL, NULL, 6, 2, NULL),

-- AGOSTO 2026 (6 agendamentos)
(323, '2026-08-04', '09:00:00', 'Concluido',  NULL, NULL, 1, 1, NULL),
(324, '2026-08-09', '10:30:00', 'Concluido',  NULL, NULL, 3, 2, NULL),
(325, '2026-08-14', '14:00:00', 'Cancelado',  1,    1,    1, 2, NULL),
(326, '2026-08-19', '15:30:00', 'Concluido',  NULL, NULL, 6, 1, NULL),
(327, '2026-08-24', '11:00:00', 'Concluido',  2,    3,    3, 1, NULL),
(328, '2026-08-29', '16:30:00', 'Concluido',  NULL, NULL, 1, 2, NULL),

-- SETEMBRO 2026 (7 agendamentos)
(329, '2026-09-02', '09:00:00', 'Concluido',  NULL, NULL, 3, 1, NULL),
(330, '2026-09-07', '10:00:00', 'Concluido',  NULL, NULL, 6, 2, NULL),
(331, '2026-09-12', '13:00:00', 'Concluido',  1,    1,    1, 1, NULL),
(332, '2026-09-16', '14:30:00', 'Cancelado',  NULL, NULL, 3, 1, NULL),
(333, '2026-09-21', '11:00:00', 'Concluido',  NULL, NULL, 1, 2, NULL),
(334, '2026-09-25', '15:30:00', 'Concluido',  2,    3,    3, 2, NULL),
(335, '2026-09-29', '16:30:00', 'Concluido',  NULL, NULL, 6, 1, NULL),

-- OUTUBRO 2026 (8 agendamentos)
(336, '2026-10-03', '08:30:00', 'Concluido',  NULL, NULL, 1, 1, NULL),
(337, '2026-10-07', '10:00:00', 'Concluido',  2,    3,    3, 2, NULL),
(338, '2026-10-11', '11:30:00', 'Concluido',  1,    1,    1, 1, NULL),
(339, '2026-10-15', '14:00:00', 'Cancelado',  NULL, NULL, 6, 2, NULL),
(340, '2026-10-19', '15:30:00', 'Concluido',  NULL, NULL, 3, 1, NULL),
(341, '2026-10-23', '09:30:00', 'Concluido',  NULL, NULL, 6, 2, NULL),
(342, '2026-10-27', '13:30:00', 'Concluido',  NULL, NULL, 1, 1, NULL),
(343, '2026-10-31', '16:00:00', 'Concluido',  NULL, NULL, 3, 2, NULL),

-- NOVEMBRO 2026 (9 agendamentos)
(344, '2026-11-03', '09:00:00', 'Concluido',  NULL, NULL, 6, 1, NULL),
(345, '2026-11-06', '10:30:00', 'Concluido',  NULL, NULL, 1, 2, NULL),
(346, '2026-11-10', '13:00:00', 'Concluido',  1,    1,    1, 1, NULL),
(347, '2026-11-13', '14:30:00', 'Cancelado',  2,    3,    3, 2, NULL),
(348, '2026-11-17', '11:00:00', 'Concluido',  NULL, NULL, 3, 1, NULL),
(349, '2026-11-20', '15:00:00', 'Confirmado', NULL, NULL, 6, 2, NULL),
(350, '2026-11-24', '09:30:00', 'Concluido',  NULL, NULL, 1, 1, NULL),
(351, '2026-11-27', '16:00:00', 'Confirmado', NULL, NULL, 3, 2, NULL),
(352, '2026-11-30', '17:00:00', 'Pendente',   NULL, NULL, 6, 1, NULL);

INSERT INTO itemServico
(Agendamento_idAgendamento, Servico_idServico, preco_unitario)
VALUES
(20, 3, 120.00), (21, 2, 30.00), (22, 3, 120.00), (23, 2, 30.00),
(24, 3, 120.00), (25, 2, 30.00), (26, 3, 120.00), (27, 2, 30.00),
(28, 3, 120.00), (29, 2, 30.00), (30, 3, 120.00), (31, 2, 30.00),
(32, 3, 120.00), (33, 2, 30.00), (34, 3, 120.00), (35, 2, 30.00),
(36, 3, 120.00), (37, 2, 30.00), (38, 3, 120.00), (39, 2, 30.00),
(40, 3, 120.00), (41, 2, 30.00), (42, 3, 120.00), (43, 2, 30.00),
(44, 3, 120.00), (45, 2, 30.00), (46, 3, 120.00), (47, 2, 30.00),
(48, 3, 120.00), (49, 2, 30.00), (50, 3, 120.00), (51, 2, 30.00),
(52, 3, 120.00), (53, 2, 30.00), (54, 3, 120.00), (55, 2, 30.00),
(56, 3, 120.00), (57, 2, 30.00), (58, 3, 120.00), (59, 2, 30.00),
(60, 3, 120.00), (61, 2, 30.00), (62, 3, 120.00), (63, 2, 30.00),
(64, 3, 120.00), (65, 2, 30.00), (66, 3, 120.00), (67, 2, 30.00),
(68, 3, 120.00), (69, 2, 30.00), (70, 3, 120.00), (71, 2, 30.00),
(72, 3, 120.00), (73, 2, 30.00), (74, 3, 120.00), (75, 2, 30.00),
(76, 3, 120.00), (77, 2, 30.00), (78, 3, 120.00), (79, 2, 30.00),
(80, 3, 120.00), (81, 2, 30.00), (82, 3, 120.00), (83, 2, 30.00),
(84, 3, 120.00), (85, 2, 30.00), (86, 3, 120.00), (87, 2, 30.00),
(88, 3, 120.00), (89, 2, 30.00), (90, 3, 120.00), (91, 2, 30.00),
(92, 3, 120.00), (93, 2, 30.00), (94, 3, 120.00), (95, 2, 30.00),
(96, 3, 120.00), (97, 2, 30.00), (98, 3, 120.00), (99, 2, 30.00),
(100, 3, 120.00), (101, 2, 30.00), (102, 3, 120.00), (103, 2, 30.00),
(104, 3, 120.00), (105, 2, 30.00), (106, 3, 120.00), (107, 2, 30.00),
(108, 3, 120.00), (109, 2, 30.00), (110, 3, 120.00), (111, 2, 30.00),
(112, 3, 120.00), (113, 2, 30.00), (114, 3, 120.00), (115, 2, 30.00),
(116, 3, 120.00), (117, 2, 30.00), (118, 3, 120.00), (119, 2, 30.00),
(120, 3, 120.00), (121, 2, 30.00), (122, 3, 120.00), (123, 2, 30.00),
(124, 3, 120.00), (125, 2, 30.00), (126, 3, 120.00), (127, 2, 30.00),
(128, 3, 120.00), (129, 2, 30.00), (130, 3, 120.00), (131, 2, 30.00),
(132, 3, 120.00), (133, 2, 30.00), (134, 3, 120.00), (135, 2, 30.00),
(136, 3, 120.00), (137, 2, 30.00), (138, 3, 120.00), (139, 2, 30.00),
(140, 3, 120.00), (141, 2, 30.00), (142, 3, 120.00), (143, 2, 30.00),
(144, 3, 120.00), (145, 2, 30.00), (146, 3, 120.00), (147, 2, 30.00),
(148, 3, 120.00), (149, 2, 30.00), (150, 3, 120.00), (151, 2, 30.00),
(152, 3, 120.00), (153, 2, 30.00), (154, 3, 120.00), (155, 2, 30.00),
(156, 3, 120.00), (157, 2, 30.00), (158, 3, 120.00), (159, 2, 30.00),
(160, 3, 120.00), (161, 2, 30.00), (162, 3, 120.00), (163, 2, 30.00),
(164, 3, 120.00), (165, 2, 30.00), (166, 3, 120.00), (167, 2, 30.00),
(168, 3, 120.00), (169, 2, 30.00), (170, 3, 120.00), (171, 2, 30.00),
(172, 3, 120.00), (173, 2, 30.00), (174, 3, 120.00), (175, 2, 30.00),
(176, 3, 120.00), (177, 2, 30.00), (178, 3, 120.00), (179, 2, 30.00),
(180, 3, 120.00), (181, 2, 30.00), (182, 3, 120.00), (183, 2, 30.00),
(184, 3, 120.00), (185, 2, 30.00), (186, 3, 120.00), (187, 2, 30.00),
(188, 3, 120.00), (189, 2, 30.00), (190, 3, 120.00), (191, 2, 30.00),
(192, 3, 120.00), (193, 2, 30.00), (194, 3, 120.00), (195, 2, 30.00),
(196, 3, 120.00), (197, 2, 30.00), (198, 3, 120.00), (199, 2, 30.00),
(200, 3, 120.00), (201, 2, 30.00), (202, 3, 120.00), (203, 2, 30.00),
(204, 3, 120.00), (205, 2, 30.00), (206, 3, 120.00), (207, 2, 30.00),
(208, 3, 120.00), (209, 2, 30.00), (210, 3, 120.00), (211, 2, 30.00),
(212, 3, 120.00), (213, 2, 30.00), (214, 3, 120.00), (215, 2, 30.00),
(216, 3, 120.00), (217, 2, 30.00), (218, 3, 120.00), (219, 2, 30.00),
(220, 3, 120.00), (221, 2, 30.00), (222, 3, 120.00), (223, 2, 30.00),
(224, 3, 120.00), (225, 2, 30.00), (226, 3, 120.00), (227, 2, 30.00),
(228, 3, 120.00), (229, 2, 30.00), (230, 3, 120.00), (231, 2, 30.00),
(232, 3, 120.00), (233, 2, 30.00), (234, 3, 120.00), (235, 2, 30.00),
(236, 3, 120.00), (237, 2, 30.00), (238, 3, 120.00), (239, 2, 30.00),
(240, 3, 120.00), (241, 2, 30.00), (242, 3, 120.00), (243, 2, 30.00),
(244, 3, 120.00), (245, 2, 30.00), (246, 3, 120.00), (247, 2, 30.00),
(248, 3, 120.00), (249, 2, 30.00), (250, 3, 120.00), (251, 2, 30.00),
(252, 3, 120.00), (253, 2, 30.00), (254, 3, 120.00), (255, 2, 30.00),
(256, 3, 120.00), (257, 2, 30.00), (258, 3, 120.00), (259, 2, 30.00),
(260, 3, 120.00), (261, 2, 30.00), (262, 3, 120.00), (263, 2, 30.00),
(264, 3, 120.00), (265, 2, 30.00), (266, 3, 120.00), (267, 2, 30.00),
(268, 3, 120.00), (269, 2, 30.00), (270, 3, 120.00), (271, 2, 30.00),
(272, 2, 30.00), (273, 2, 30.00), (274, 1, 50.00), (275, 3, 120.00),
(276, 1, 50.00), (277, 2, 30.00),
(278, 1, 50.00), (279, 1, 50.00), (280, 3, 120.00), (281, 2, 30.00), (282, 2, 30.00), (283, 1, 50.00),
(284, 3, 120.00), (285, 2, 30.00), (286, 1, 50.00), (287, 2, 30.00), (288, 3, 120.00),
(289, 1, 50.00), (290, 2, 30.00), (291, 3, 120.00), (292, 1, 50.00), (293, 1, 50.00), (294, 2, 30.00), (295, 3, 120.00),
(296, 3, 120.00), (297, 2, 30.00), (298, 1, 50.00), (299, 1, 50.00), (300, 2, 30.00), (301, 1, 50.00),
(302, 1, 50.00), (303, 2, 30.00), (304, 3, 120.00), (305, 2, 30.00), (306, 3, 120.00), (307, 2, 30.00), (308, 1, 50.00), (309, 3, 120.00),
(310, 1, 50.00), (311, 2, 30.00), (312, 2, 30.00), (313, 1, 50.00), (314, 2, 30.00), (315, 1, 50.00),
(316, 1, 50.00), (317, 2, 30.00), (318, 3, 120.00), (319, 2, 30.00), (320, 1, 50.00), (321, 3, 120.00), (322, 2, 30.00),
(323, 1, 50.00), (324, 2, 30.00), (325, 1, 50.00), (326, 3, 120.00), (327, 1, 50.00), (328, 2, 30.00),
(329, 3, 120.00), (330, 2, 30.00), (331, 1, 50.00), (332, 1, 50.00), (333, 2, 30.00), (334, 2, 30.00), (335, 3, 120.00),
(336, 1, 50.00), (337, 2, 30.00), (338, 1, 50.00), (339, 2, 30.00), (340, 3, 120.00), (341, 2, 30.00), (342, 1, 50.00), (343, 2, 30.00),
(344, 3, 120.00), (345, 2, 30.00), (346, 1, 50.00), (347, 2, 30.00), (348, 3, 120.00), (349, 2, 30.00), (350, 1, 50.00), (351, 2, 30.00), (352, 3, 120.00);
INSERT INTO Cancelamento
(idCancelamento, motivo, cancelado_em, Agendamento_idAgendamento, Usuario_idUsuario)
VALUES
(5, 'Imprevisto pessoal', '2026-12-07', 272, 3),
(6, 'Dependente com compromisso', '2026-12-15', 274, 1),
(7, 'Viagem de familia', '2026-12-23', 276, 6),
(8,  'Compromisso de trabalho',     '2026-01-20', 281, 6),
(9,  'Imprevisto familiar',         '2026-02-19', 287, 3),
(10, 'Consulta medica do filho',    '2026-03-14', 292, 1),
(11, 'Viagem a trabalho',           '2026-04-17', 299, 6),
(12, 'Reagendamento solicitado',    '2026-05-17', 306, 1),
(13, 'Chuva forte na regiao',       '2026-06-15', 312, 3),
(14, 'Imprevisto pessoal',          '2026-07-20', 320, 6),
(15, 'Horario escolar do filho',    '2026-08-13', 325, 1),
(16, 'Desmarcado pelo cliente',     '2026-09-15', 332, 3),
(17, 'Atraso no transito',          '2026-10-15', 339, 6),
(18, 'Dependente indisposto',       '2026-11-12', 347, 3);


-- 1. TODOS OS AGENDAMENTOS COM CLIENTE, SERVICO E FUNCIONARIO

SELECT
    A.idAgendamento,
    A.data,
    A.horario,
    A.status,
    COALESCE(D.nome, CONCAT(Cliente.nome, ' ', Cliente.sobrenome))
        AS cliente_atendido,
    S.tipoServico,
    Funcionario.nome AS funcionario_nome,
    Funcionario.sobrenome AS funcionario_sobrenome,
    Item.preco_unitario

FROM Agendamento A

INNER JOIN Usuario Cliente
    ON A.Usuario_idUsuario = Cliente.idUsuario

LEFT JOIN Dependentes D
    ON A.Dependentes_idDependentes = D.idDependentes
    AND A.Dependentes_Usuario_idUsuario = D.Usuario_idUsuario

INNER JOIN Funcionario F
    ON A.Funcionario_idFuncionario = F.idFuncionario

INNER JOIN Usuario Funcionario
    ON F.Usuario_idUsuario = Funcionario.idUsuario

INNER JOIN itemServico Item
    ON A.idAgendamento = Item.Agendamento_idAgendamento

INNER JOIN Servico S
    ON Item.Servico_idServico = S.idServico

ORDER BY A.data, A.horario;


-- 2. LISTA DE DEPENDENTES

SELECT
    idDependentes,
    nome,
    parentesco,
    dt_nascimento,
    Usuario_idUsuario
FROM Dependentes;


-- 3. AGENDAMENTOS FEITOS PARA DEPENDENTES

SELECT
    A.idAgendamento,
    A.data,
    A.horario,
    A.status,
    D.nome AS dependente_nome,
    D.parentesco,
    Titular.nome AS titular_nome

FROM Agendamento A

INNER JOIN Dependentes D
    ON A.Dependentes_idDependentes = D.idDependentes
    AND A.Dependentes_Usuario_idUsuario = D.Usuario_idUsuario

INNER JOIN Usuario Titular
    ON D.Usuario_idUsuario = Titular.idUsuario

WHERE A.Dependentes_idDependentes IS NOT NULL;


-- 4. TODOS OS ATENDIMENTOS DE UM DIA ESPECIFICO

SELECT
    A.idAgendamento,
    A.data,
    A.horario,
    A.status,
    COALESCE(D.nome, Titular.nome) AS pessoa_atendida,

    CASE
        WHEN A.Dependentes_idDependentes IS NOT NULL
            THEN 'Dependente'
        ELSE 'Titular'
    END AS tipo_cliente,

    S.tipoServico,
    Item.preco_unitario,
    Funcionario.nome AS funcionario_nome

FROM Agendamento A

INNER JOIN Usuario Titular
    ON A.Usuario_idUsuario = Titular.idUsuario

LEFT JOIN Dependentes D
    ON A.Dependentes_idDependentes = D.idDependentes
    AND A.Dependentes_Usuario_idUsuario = D.Usuario_idUsuario

INNER JOIN Funcionario F
    ON A.Funcionario_idFuncionario = F.idFuncionario

INNER JOIN Usuario Funcionario
    ON F.Usuario_idUsuario = Funcionario.idUsuario

INNER JOIN itemServico Item
    ON A.idAgendamento = Item.Agendamento_idAgendamento

INNER JOIN Servico S
    ON Item.Servico_idServico = S.idServico

WHERE A.data = '2026-12-06'

ORDER BY A.horario;


-- 5. AGENDAMENTOS DE UM FUNCIONARIO EM UM DIA ESPECIFICO

SELECT
    A.idAgendamento,
    A.data,
    A.horario,
    A.status,
    COALESCE(D.nome, Titular.nome) AS cliente_atendido,
    S.tipoServico,
    Item.preco_unitario

FROM Agendamento A

INNER JOIN Usuario Titular
    ON A.Usuario_idUsuario = Titular.idUsuario

LEFT JOIN Dependentes D
    ON A.Dependentes_idDependentes = D.idDependentes
    AND A.Dependentes_Usuario_idUsuario = D.Usuario_idUsuario

INNER JOIN itemServico Item
    ON A.idAgendamento = Item.Agendamento_idAgendamento

INNER JOIN Servico S
    ON Item.Servico_idServico = S.idServico

WHERE A.Funcionario_idFuncionario = 2
  AND A.data = '2026-12-06'

ORDER BY A.horario;


-- 6. SERVICOS QUE UM FUNCIONARIO PODE REALIZAR

SELECT
    F.idFuncionario,
    U.nome,
    U.sobrenome,
    F.cargo,
    F.especialidade,
    S.idServico,
    S.tipoServico,
    S.valor,
    SF.tempo_duracao

FROM Funcionario F

INNER JOIN Usuario U
    ON F.Usuario_idUsuario = U.idUsuario

INNER JOIN Servico_func SF
    ON F.idFuncionario = SF.Funcionario_idFuncionario

INNER JOIN Servico S
    ON SF.Servico_idServico = S.idServico

WHERE F.idFuncionario = 2;


-- 7. AGENDAMENTOS APENAS DOS DEPENDENTES

SELECT
    D.nome AS Dependente,
    D.parentesco AS Parentesco,
    A.idAgendamento AS Agendamento,
    A.data AS Data,
    A.horario AS Horario,
    A.status AS Status,
    S.tipoServico AS Servico,
    Item.preco_unitario AS Valor,
    Funcionario.nome AS Funcionario

FROM Dependentes D

INNER JOIN Agendamento A
    ON D.idDependentes = A.Dependentes_idDependentes
    AND D.Usuario_idUsuario = A.Dependentes_Usuario_idUsuario

INNER JOIN itemServico Item
    ON A.idAgendamento = Item.Agendamento_idAgendamento

INNER JOIN Servico S
    ON Item.Servico_idServico = S.idServico

INNER JOIN Funcionario F
    ON A.Funcionario_idFuncionario = F.idFuncionario

INNER JOIN Usuario Funcionario
    ON F.Usuario_idUsuario = Funcionario.idUsuario

ORDER BY A.data, A.horario;


-- 8. LOGIN

SELECT
    U.idUsuario,
    U.nome,
    U.sobrenome,
    CONCAT(U.nome, ' ', U.sobrenome) AS nome_completo,
    U.email,
    U.telefone,
    U.senha AS senha_hash,
    U.ativo,
    U.tipo_usuario,

    CASE U.tipo_usuario
        WHEN 0 THEN 'cliente'
        WHEN 1 THEN 'funcionario'
        WHEN 2 THEN 'admin'
        ELSE 'desconhecido'
    END AS tipo_usuario_nome,

    F.idFuncionario

FROM Usuario U

LEFT JOIN Funcionario F
    ON F.Usuario_idUsuario = U.idUsuario

WHERE LOWER(U.email) = LOWER('ana.silva@email.com')
  AND U.ativo = 1;


-- 9. BLOQUEIOS DO SALAO

SELECT
    B.idBloqueio_salao,
    B.data,
    B.horaInicio,
    B.horaFim,
    B.motivo,
    U.nome AS responsavel

FROM Bloqueio_salao B

INNER JOIN Usuario U
    ON B.Usuario_idUsuario = U.idUsuario

ORDER BY B.data, B.horaInicio;


-- 10. CANCELAMENTOS

SELECT
    C.idCancelamento,
    C.motivo,
    C.cancelado_em,
    A.idAgendamento,
    A.data AS data_agendamento,
    A.horario,
    U.nome AS usuario_nome

FROM Cancelamento C

INNER JOIN Agendamento A
    ON C.Agendamento_idAgendamento = A.idAgendamento

INNER JOIN Usuario U
    ON C.Usuario_idUsuario = U.idUsuario

ORDER BY C.cancelado_em;


-- 11. TODOS OS USUARIOS

SELECT * FROM Usuario;


-- Dashboard

-- VIEWS

-- 1. INDICADORES GERAIS DO MES
CREATE OR REPLACE VIEW vw_dashboard_indicadores_mensais AS
SELECT
    YEAR(A.data) AS ano,
    MONTH(A.data) AS numeroMes,
    DATE_FORMAT(A.data, '%Y-%m') AS mesAno,

    COUNT(DISTINCT A.idAgendamento) AS totalAgendamentos,

    COUNT(DISTINCT CASE
        WHEN A.status = 'Concluido'
        THEN A.idAgendamento
    END) AS totalConcluidos,

    COUNT(DISTINCT CASE
        WHEN A.status = 'Cancelado'
        THEN A.idAgendamento
    END) AS totalCancelados,

    ROUND(
        COALESCE(
            SUM(
                CASE
                    WHEN A.status IN ('Confirmado', 'Concluido')
                    THEN TIME_TO_SEC(SF.tempo_duracao) / 60.0
                    ELSE 0
                END
            ),
            0
        ) * 100.0 /
        NULLIF(
            (SELECT COUNT(*) FROM Funcionario) * 480 * DAY(LAST_DAY(MIN(A.data))),
            0
        ),
        2
    ) AS taxaOcupacao

FROM Agendamento A

LEFT JOIN itemServico I
    ON I.Agendamento_idAgendamento = A.idAgendamento

LEFT JOIN Servico_func SF
    ON SF.Servico_idServico = I.Servico_idServico
    AND SF.Funcionario_idFuncionario = A.Funcionario_idFuncionario

GROUP BY
    YEAR(A.data),
    MONTH(A.data),
    DATE_FORMAT(A.data, '%Y-%m');


-- 2. AGENDAMENTOS POR MES
CREATE OR REPLACE VIEW vw_dashboard_agendamentos_por_mes AS
SELECT
    YEAR(data) AS ano,
    MONTH(data) AS numeroMes,
    DATE_FORMAT(data, '%Y-%m') AS mesAno,

    MIN(
        CASE MONTH(data)
            WHEN 1 THEN 'Jan'
            WHEN 2 THEN 'Fev'
            WHEN 3 THEN 'Mar'
            WHEN 4 THEN 'Abr'
            WHEN 5 THEN 'Mai'
            WHEN 6 THEN 'Jun'
            WHEN 7 THEN 'Jul'
            WHEN 8 THEN 'Ago'
            WHEN 9 THEN 'Set'
            WHEN 10 THEN 'Out'
            WHEN 11 THEN 'Nov'
            WHEN 12 THEN 'Dez'
        END
    ) AS mes,

    COUNT(*) AS totalAgendamentos

FROM Agendamento

GROUP BY
    YEAR(data),
    MONTH(data),
    DATE_FORMAT(data, '%Y-%m');


-- 3. OCUPACAO POR PROFISSIONAL
CREATE OR REPLACE VIEW vw_dashboard_ocupacao_profissional AS
SELECT
    YEAR(A.data) AS ano,
    MONTH(A.data) AS numeroMes,
    DATE_FORMAT(A.data, '%Y-%m') AS mesAno,
    F.idFuncionario,
    CONCAT(UF.nome, ' ', UF.sobrenome) AS profissional,

    COUNT(DISTINCT CASE
        WHEN A.status IN ('Confirmado', 'Concluido')
        THEN A.idAgendamento
    END) AS totalAgendamentos,

    ROUND(
        COALESCE(
            SUM(
                CASE
                    WHEN A.status IN ('Confirmado', 'Concluido')
                    THEN TIME_TO_SEC(SF.tempo_duracao) / 3600.0
                    ELSE 0
                END
            ),
            0
        ),
        2
    ) AS horasReservadas,

    ROUND(
        (8 * DAY(LAST_DAY(MIN(A.data)))),
        2
    ) AS horasDisponiveis,

    ROUND(
        COALESCE(
            SUM(
                CASE
                    WHEN A.status IN ('Confirmado', 'Concluido')
                    THEN TIME_TO_SEC(SF.tempo_duracao) / 60.0
                    ELSE 0
                END
            ),
            0
        ) * 100.0 /
        NULLIF(480 * DAY(LAST_DAY(MIN(A.data))), 0),
        2
    ) AS taxaOcupacao

FROM Agendamento A

INNER JOIN Funcionario F
    ON F.idFuncionario = A.Funcionario_idFuncionario

INNER JOIN Usuario UF
    ON UF.idUsuario = F.Usuario_idUsuario

LEFT JOIN itemServico I
    ON I.Agendamento_idAgendamento = A.idAgendamento

LEFT JOIN Servico_func SF
    ON SF.Servico_idServico = I.Servico_idServico
    AND SF.Funcionario_idFuncionario = F.idFuncionario

GROUP BY
    YEAR(A.data),
    MONTH(A.data),
    DATE_FORMAT(A.data, '%Y-%m'),
    F.idFuncionario,
    UF.nome,
    UF.sobrenome;


-- 4. AGENDAMENTOS DETALHADOS (LISTA E BUSCA)
CREATE OR REPLACE VIEW vw_dashboard_agendamentos_detalhados AS
SELECT
    A.idAgendamento,
    A.data,
    YEAR(A.data) AS ano,
    MONTH(A.data) AS numeroMes,
    DATE_FORMAT(A.data, '%Y-%m') AS mesAno,
    A.horario,

    COALESCE(
        D.nome,
        CONCAT(UC.nome, ' ', UC.sobrenome)
    ) AS cliente,

    CONCAT(UF.nome, ' ', UF.sobrenome) AS profissional,

    GROUP_CONCAT(
        DISTINCT S.tipoServico
        ORDER BY S.tipoServico
        SEPARATOR ', '
    ) AS servicos,

    A.status

FROM Agendamento A

INNER JOIN Usuario UC
    ON UC.idUsuario = A.Usuario_idUsuario

INNER JOIN Funcionario F
    ON F.idFuncionario = A.Funcionario_idFuncionario

INNER JOIN Usuario UF
    ON UF.idUsuario = F.Usuario_idUsuario

LEFT JOIN Dependentes D
    ON D.idDependentes = A.Dependentes_idDependentes
    AND D.Usuario_idUsuario = A.Dependentes_Usuario_idUsuario

LEFT JOIN itemServico I
    ON I.Agendamento_idAgendamento = A.idAgendamento

LEFT JOIN Servico S
    ON S.idServico = I.Servico_idServico

GROUP BY
    A.idAgendamento,
    A.data,
    YEAR(A.data),
    MONTH(A.data),
    DATE_FORMAT(A.data, '%Y-%m'),
    A.horario,
    D.nome,
    UC.nome,
    UC.sobrenome,
    UF.nome,
    UF.sobrenome,
    A.status;
    
    
-- Meses e anos disponiveis
SELECT DISTINCT mesAno
FROM vw_dashboard_agendamentos_detalhados
ORDER BY mesAno DESC;

-- 1. INDICADORES GERAIS DO MES
SELECT
    totalAgendamentos,
    totalConcluidos,
    totalCancelados,
    taxaOcupacao
FROM vw_dashboard_indicadores_mensais
WHERE mesAno = '2026-12';

-- 2. AGENDAMENTOS POR MES NO ANO
SELECT
    numeroMes,
    mes,
    totalAgendamentos
FROM vw_dashboard_agendamentos_por_mes
WHERE ano = 2026
ORDER BY numeroMes;

-- 3. OCUPACAO POR PROFISSIONAL NO MES
SELECT
    idFuncionario,
    profissional,
    totalAgendamentos,
    horasReservadas,
    horasDisponiveis,
    taxaOcupacao
FROM vw_dashboard_ocupacao_profissional
WHERE mesAno = '2026-12'
ORDER BY taxaOcupacao DESC, profissional ASC;

-- 4. LISTA DE AGENDAMENTOS DO MES
SELECT
    idAgendamento,
    data,
    horario,
    cliente,
    profissional,
    servicos,
    status
FROM vw_dashboard_agendamentos_detalhados
WHERE mesAno = '2026-12'
ORDER BY data, horario;

-- 5. BUSCA DE AGENDAMENTOS NO MES (por cliente ou profissional)
SELECT
    idAgendamento,
    data,
    horario,
    cliente,
    profissional,
    servicos,
    status
FROM vw_dashboard_agendamentos_detalhados
WHERE mesAno = '2026-12'
  AND (
      cliente LIKE '%Juliana%'
      OR profissional LIKE '%Juliana%'
  )
ORDER BY data, horario;

-- Catálogo oficial e vínculos para novos agendamentos.
UPDATE Servico SET destaque = 0 WHERE idServico IN (1, 2, 3)
    AND tipoServico IN ('Corte de Cabelo', 'Manicure', 'Massagem Relaxante');

INSERT INTO Funcionario (idFuncionario, Usuario_idUsuario, cargo, especialidade)
VALUES (3, 4, 'Cabeleireiro', 'Cortes e tratamentos');

INSERT INTO Servico (idServico, tipoServico, valor, descricao, destaque)
VALUES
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

INSERT INTO Servico_func (Funcionario_idFuncionario, Servico_idServico, tempo_duracao)
VALUES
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
(2, 15, '03:00:00'),
(3, 4, '00:45:00'),
(3, 5, '01:00:00'),
(3, 6, '00:45:00'),
(3, 7, '00:30:00'),
(3, 8, '00:30:00'),
(3, 9, '00:30:00'),
(3, 10, '00:15:00'),
(3, 11, '00:15:00'),
(3, 12, '01:30:00'),
(3, 13, '02:30:00'),
(3, 14, '02:00:00'),
(3, 15, '03:00:00');
