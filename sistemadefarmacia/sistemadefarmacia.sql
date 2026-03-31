-- Criando um banco de dados
CREATE DATABASE sistemadefarmacia;
 
--Criando uma tabela no banco de dados
CREATE TABLE farmacia(
cnpj INT PRIMARY KEY,
nomefarmacia VARCHAR(255) NOT NULL,
telefone INT,
rua VARCHAR(255) NOT NULL,
numero VARCHAR(20) NOT NULL,
complemento VARCHAR(100),
bairro VARCHAR(100) NOT NULL,
cidade VARCHAR(100) NOT NULL,
estado CHAR(2) NOT NULL,
cep BIGINT NOT NULL
);
 
-- criando nova tabela 
CREATE TABLE farmaceutico (
    rg INT PRIMARY KEY,
    nomefarmaceutico VARCHAR(255) NOT NULL, 
    cnpj_farmacia CHAR(14),
    FOREIGN KEY (cnpj_farmacia)
        REFERENCES farmacia (cnpj)
);

--criando terceira tabela   
CREATE TABLE produto (
    codproduto INT PRIMARY KEY,
    quantproduto INT NOT NULL,
    valorproduto DECIMAL (10,2) NOT NULL,
    cnpj_farmacia CHAR (14),
    FOREIGN KEY(cnpj_farmacia)
        REFERENCES farmacia (cnpj)
);

-- alterar coluna 
ALTER TABLE farmacia 
MODIFY cep CHAR(8) NOT NULL;

-- alterando outra coluna
ALTER TABLE produto
MODIFY codproduto INT AUTO_INCREMENT;

--Inserir um dado na primeira tabela 
INSERT INTO farmacia (
    cnpj, 
    nomefarmacia,
    telefone,
    rua,
    numero,
    complemento,
    bairro,
    cidade,
    estado, 
    cep
)
VALUES (
    '12345678000199',
    'Farmácia Saúde Total',
    '1133224455',
    'Rua das Flores',
    '123',
    'Próximo ao mercado',
    'Centro',
    'São Paulo',
    'SP',
    '01001000'
),
(
    '22222222000122',
    'Drogaria Vida',
    '11888887777',
    'Rua Central',
    '45',
    'Sala 2',
    'Centro',
    'Campinas',
    'SP',
    '13010000'
),
(
    '33333333000133',
    'Farmácia Bem Estar',
    '11777776666',
    'Rua Saúde',
    '789',
    NULL,
    'Vila Nova',
    'Santos',
    'SP',
    '11015000'
);

-- Inserindo dado da tabela farmaceutico (FK foi referenciada)
INSERT INTO farmaceutico (
     rg,
     nomefarmaceutico,
     cnpj_farmacia
)
VALUES (
    50,
    19.90,
    '11111111000111'
);

-- Alterando um dado específico de uma coluna 
UPDATE farmacia 
SET telefone = 11987654321
WHERE = '12345678000199';

-- ALterar telefone para bigint, assim ele aceita números com 9
ALTER TABLE farmacia 
MODIFY telefone BIGINT NOT NULL;

--Deletar a tabella do banco de dados
DROP TABLE farmacia;

--Deletar o banco de dados
DROP DATABASE sistemadefarmacia;

..........

CREATE TABLE farmacia(
cnpj INT PRIMARY KEY,
nomefarmacia VARCHAR(255) NOT NULL,
telefone INT,
rua VARCHAR(255) NOT NULL,
numero VARCHAR(20) NOT NULL,
complemento VARCHAR(100),
bairro VARCHAR(100) NOT NULL,
cidade VARCHAR(100) NOT NULL,
estado CHAR(2) NOT NULL,
cep BIGINT NOT NULL
);

ALTER TABLE farmacia 
MODIFY cnpj CHAR(14);

CREATE TABLE farmaceutico (
    rg INT PRIMARY KEY,
    nomefarmaceutico VARCHAR(255) NOT NULL, 
    cnpj_farmacia CHAR(14),
    FOREIGN KEY (cnpj_farmacia)
        REFERENCES farmacia (cnpj)
);

CREATE TABLE produto (
    codproduto INT PRIMARY KEY,
    quantproduto INT NOT NULL,
    valorproduto DECIMAL (10,2) NOT NULL,
    cnpj_farmacia CHAR (14),
    FOREIGN KEY(cnpj_farmacia)
        REFERENCES farmacia (cnpj)
);

ALTER TABLE farmacia 
MODIFY cep CHAR(8) NOT NULL;

ALTER TABLE produto
MODIFY codproduto INT AUTO_INCREMENT;

INSERT INTO farmacia (
    cnpj, 
    nomefarmacia,
    telefone,
    rua,
    numero,
    complemento,
    bairro,
    cidade,
    estado, 
    cep
)
VALUES (
    '12345678000199',
    'Farmácia Saúde Total',
    '1133224455',
    'Rua das Flores',
    '123',
    'Próximo ao mercado',
    'Centro',
    'São Paulo',
    'SP',
    '01001000'
),
(
    '22222222000122',
    'Drogaria Vida',
    '11888887777',
    'Rua Central',
    '45',
    'Sala 2',
    'Centro',
    'Campinas',
    'SP',
    '13010000'
),
(
    '33333333000133',
    'Farmácia Bem Estar',
    '11777776666',
    'Rua Saúde',
    '789',
    NULL,
    'Vila Nova',
    'Santos',
    'SP',
    '11015000'
);

INSERT INTO farmaceutico (
     rg,
     nomefarmaceutico,
     cnpj_farmacia
)
VALUES (
    50,
    19.90,
    '11111111000111'
);

UPDATE farmacia 
SET telefone = 11987654321
WHERE = '12345678000199';

ALTER TABLE farmacia 
MODIFY telefone BIGINT NOT NULL;