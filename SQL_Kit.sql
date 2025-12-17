-- Tabela de Clientes
CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15)
);

-- Tabela de Pets
CREATE TABLE Pets (
    id_pet INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    raca VARCHAR(100),
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);

-- Tabela de Médicos Veterinários
CREATE TABLE Veterinarios (
    id_veterinario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(15)
);

-- Tabela de Produtos
CREATE TABLE Produtos (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10,2) NOT NULL
);

-- Tabela de Atendimentos (Consulta ou Banho/Tosa)
CREATE TABLE Atendimentos (
    id_atendimento INT PRIMARY KEY AUTO_INCREMENT,
    id_pet INT,
    id_veterinario INT,
    tipo_atendimento ENUM('Consulta', 'BanhoTosa') NOT NULL,
    data_atendimento DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_pet) REFERENCES Pets(id_pet),
    FOREIGN KEY (id_veterinario) REFERENCES Veterinarios(id_veterinario)
);

-- Tabela de Detalhes de Consulta (somente se for consulta)
CREATE TABLE Consultas (
    id_consulta INT PRIMARY KEY AUTO_INCREMENT,
    id_atendimento INT UNIQUE,
    doenca_diagnosticada VARCHAR(200),
    sintomas TEXT,
    FOREIGN KEY (id_atendimento) REFERENCES Atendimentos(id_atendimento)
);

-- Tabela de Detalhes de Banho/Tosa
CREATE TABLE BanhoTosa (
    id_servico INT PRIMARY KEY AUTO_INCREMENT,
    id_atendimento INT UNIQUE,
    banho_feito BOOLEAN,
    tosa_feita BOOLEAN,
    observacoes TEXT,
    FOREIGN KEY (id_atendimento) REFERENCES Atendimentos(id_atendimento)
);

INSERT INTO Clientes (nome, telefone) VALUES ('Maria Silva', '11999999999');
INSERT INTO Pets (nome, idade, raca, id_cliente) VALUES ('Thor', 3, 'Golden Retriever', 1);
INSERT INTO Veterinarios (nome, cpf, telefone) VALUES ('Dr. João Souza', '123.456.789-00', '11988888888');


