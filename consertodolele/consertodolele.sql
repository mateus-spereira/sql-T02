-- Cria a base de dados
CREATE DATABASE consertodolele;

-- Cria a tabela de peças
CREATE TABLE `pecascomputador` (
  `id_pecas` int(4) NOT NULL,
  `nome_da_peca` varchar(255) NOT NULL,
  `quantidade_de_peca` int(2) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `fornecedor` char(255) NOT NULL,
  `telefone` varchar(11) NOT NULL,
  `ruado_fornecedor` varchar(255) NOT NULL,
  `numero` char(8) NOT NULL,
  `cep` varchar(8) NOT NULL
);

-- Inserção dos dados da tabela de clientes
INSERT INTO `pecascomputador` (`id_pecas`, `nome_da_peca`, `quantidade_de_peca`, `valor`, `fornecedor`, `telefone`, `ruado_fornecedor`, `numero`, `cep`) 
VALUES (1, 'Memória RAM 8GB', 15, 220.00, 'TechMemory', '11988776655', 'Rua da Tecnologia', '100', '01010000'),
(2, 'HD 1TB', 25, 310.00, 'Amarzém Digital', '11997654321', 'Av. Cental', '450', '02020000'),
(3, 'SSD 480GB', 40, 380.00, 'FastStorange', '11999887766', 'Rua Velocidade', '88', '03030000'),
(4, 'Placa Mâe ASUS', 10, 750.00, 'InfoPlacas', '11991234567', 'Av das Peças', '900', '04040000'),
(5, 'Fonte 500W', 30, 260.00, 'PowerTech', '11993456789', 'Rua Energia', '77', '05050000'),
(6, 'Processador I5', 8, 1250.00, 'CPU Brasil', '11994561234', 'Av Intel', '123', '06060000'),
(7, 'Placa de Vídeo 1660', 5, 1800.00, 'GamerStore', '11995678901', 'Rua Gamer', '321', '07070000'),
(8, 'Teclado Mecânico', 50, 350.00, 'Periféricos SP', '11996789012', 'Av. Dos Acessórios', '55', '08080000'),
(9, 'Mouse Óptico', 60, 120.00, 'Periféricos SP', '11996789012', 'Av. Dos Acessórios', '55', '08080000'),
(10, 'Cooler Para CPU', 22, 190.00, 'RefrigTECH', '11997890123', 'Rua Do Resfriamento', '9', '09090000');

-- Altera a tabela de peças adicionando o ID da peça como referência 
ALTER TABLE `pecascomputador`
  ADD PRIMARY KEY (`id_pecas`);

-- Altera o ID da peça para "AUTO_INCREMENT"
ALTER TABLE `pecascomputador`
  MODIFY `id_pecas` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

-- Cria a tabela de pedido de cleinte com as suas respectivas colunas 
CREATE TABLE `pedidocliente` (
  `id_cliente` int(4) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `sobrenome` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `telefone` varchar(11) NOT NULL,
  `cod_peca` int(4) DEFAULT NULL
);

-- Inserção dos dados da tabela de pedidos
INSERT INTO `pedidocliente` (`id_cliente`, `nome`, `sobrenome`, `email`, `telefone`, `cod_peca`) 
VALUES (1, 'Ana', 'Silva', 'ana.silva@email.com', '11988887777', 1),
(2, 'Carlos', 'Souza', 'carlos.souza@email.com', '11999998888', 3),
(3, 'Mariana', 'Oliveira', 'mariana.oliveira@email.com', '11977776666', 8),
(4, 'João', 'Pereira', 'joao.pereira@email.com', '11966665555', 10),
(5, 'Fernanda', 'Costa', 'fernanda.consta@email.com', '11955554444', 4);

-- Adiciona e identifica o ID do cliente como referêmncia correlacionando-o ao da peça pedida
ALTER TABLE `pedidocliente`
  ADD PRIMARY KEY (`id_cliente`),
  ADD KEY `cod_peca` (`cod_peca`);

-- Altera o ID do cliente para "AUTO_INCREMENT"
ALTER TABLE `pedidocliente`
  MODIFY `id_cliente` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

-- Restringe o ID do cliente ao ID da peça pedida
ALTER TABLE pedidocliente
ADD CONSTRAINT fk_pedido_peca
FOREIGN KEY (cod_peca)
REFERENCES pecascomputador (id_pecas);

-- Seleciona duas colunas da tabela de peças e uma coluna da tabela de pedidos, ordenado por ordem de valor 
SELECT A.nome_da_peca, A.valor, B.id_cliente
FROM pecascomputador AS A
INNER JOIN pedidocliente AS B 
ON A.id_pecas = B.cod_peca
ORDER BY A.valor DESC;

-- Cria um usuário para testes no banco de dados 
CREATE USER 'usuario_teste'@'localhost' IDENTIFIED BY '12345';

-- Concede permissão SELECT para o usuário de teste 
GRANT SELECT ON consertodolele.* TO 'usuario_teste'@'localhost';

-- Revoga a permissão SELECT para o usuário de teste 
REVOKE SELECT ON consertodolele.* FROM 'usuario_teste'@'localhost';

-- Deleta o usuário criado para testes
DROP USER 'usuario_teste'@'localhost';





