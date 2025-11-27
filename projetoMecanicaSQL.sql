-- Projeto de criação de banco de dados para uma oficina

create database if not exists oficina;

use oficina;

-- criação da tabela de cliente

create table cliente(
	clienteCodigo int auto_increment primary key,
    clienteCNH int not null default '0',
    clienteNome varchar(90) not null,
    clienteEndereco varchar(90),
    clienteTelefone int
    );
    
    -- INSERINDO DADOS NA TABELA DE CLIENTE PARA POSTERIORMENTE POPULAR AS DEMAIS:
INSERT INTO cliente (clienteCNH, clienteNome, clienteEndereco, clienteTelefone) VALUES
(123456789, 'Carlos Silva', 'Rua das Palmeiras, 120 - São Paulo/SP', 987654321),
(234567890, 'Mariana Souza', 'Av. Brasil, 450 - Rio de Janeiro/RJ', 999887766),
(345678901, 'Rafael Oliveira', 'Rua Flores da Cunha, 88 - Porto Alegre/RS', 988776655),
(456789012, 'Juliana Pereira', 'Rua XV de Novembro, 320 - Curitiba/PR', 977665544),
(567890123, 'Roberto Santos', 'Av. Getúlio Vargas, 900 - Belo Horizonte/MG', 966554433),
(678901234, 'Isabela Rocha', 'Rua das Garças, 55 - Salvador/BA', 955443322);

SELECT clienteCodigo, clienteNome FROM cliente;

-- criação da tabela de controle de pagamento

CREATE TABLE controlepagamento (
	cpCodigo int auto_increment primary key,
    cpEntrada double not null default '0',
    cpValorParcelado double NOT NULL DEFAULT '0',
	cpQtdParcelas int NOT NULL DEFAULT '0',
	formaPagamento double NOT NULL DEFAULT '0',
	fkClienteCodigo int,
    constraint fkcliente foreign key(fkClienteCodigo) references cliente(clienteCodigo)
	);
    
-- INSERINDO REGISTROS EM CONTROLE DE PAGAMENTO
INSERT INTO controlepagamento (cpEntrada, cpValorParcelado, cpQtdParcelas, formaPagamento, fkClienteCodigo) VALUES
(850.00, 0.00, 1, 1, 7),     -- Cliente Carlos da OS1 pagamento à vista
(200.00, 1000.00, 2, 2, 8),  -- Cliente Mariana da OS2 entrada + 2 parcelas
(300.00, 900.00, 3, 3, 9);   -- Cliente Rafael da OS3 entrada + 3 parcelas

SELECT * FROM controlepagamento;
    
-- criação da tabela de funcionário

CREATE TABLE IF NOT EXISTS funcionario (
	  funcionarioCodigo int NOT NULL AUTO_INCREMENT primary key,
	  funcionarioCPF int NOT NULL DEFAULT '0',
	  funcionarioEndereco varchar(90) NOT NULL DEFAULT '0',
	  funcionarioRG int NOT NULL DEFAULT '0',
	  funcionarioTelefone int NOT NULL DEFAULT '0',
	  funcionarioNome varchar(90)
      );

-- INSERINDO DADOS NA TABELA DE FUNCIONÁRIO
INSERT  INTO funcionario (funcionarioCPF, funcionarioEndereco, funcionarioRG, funcionarioTelefone, funcionarioNome) VALUES
	(1010, '1010', 1010, 1010, 'lucas'),
	(123456, 'teste', 1234567891, 32165487, 'gelson');
select * FROM FUNCIONARIO;

-- CRIANDO TABELA MARCA

CREATE TABLE IF NOT EXISTS marca (
  marcaCodigo int NOT NULL AUTO_INCREMENT primary KEY,
  marcaNome varchar(90)
  );

-- INSERINDO DADOS NA TABELA MARCA

INSERT INTO marca (marcaNome) VALUES ('VolksWagem'), ('Fiat'), ('Ford'),('Chevrolet'), ('chery'), ('Honda') ,('Toyota'),('Nissan'), ('Hyundai'), ('Jeep'),('Peugeot'),('Citroen'), ('Renault');

-- criando tabela de modelo

CREATE TABLE modelo (
  modeloCodigo int NOT NULL AUTO_INCREMENT PRIMARY KEY,
  modeloNome varchar(90) NOT NULL,
  fkmarcaCodigo int,
  constraint fkcodmarca foreign key(fkmarcaCodigo) references marca(marcaCodigo)
  );
  
  -- INSERINDO DADOS NA TABELA DE MARCA
  
   INSERT INTO modelo (modeloNome, fkmarcaCodigo) VALUES
	('Chevette', 4),
	('Fusca', 1),
	('Fiesta', 2),
	('Focus', 2);
    
-- CRIANDO TABELA DE VEÍCULO

  CREATE TABLE veiculo(
	  veiculoCodigo int NOT NULL AUTO_INCREMENT PRIMARY KEY,
	  veiculoPlaca varchar(7) NOT NULL DEFAULT '0',
	  veiculoAno int NOT NULL DEFAULT '0',
	  fkmarca int NOT NULL,
	  fkmodelo int NOT NULL,
	  fkcliente int NOT NULL,
	  constraint fkcodcli foreign key(fkcliente) references cliente(clienteCodigo),
	  constraint fkmarca foreign key(fkmarca) references marca (marcaCodigo),
	  constraint fkmodelo foreign key(fkmodelo) references modelo(modeloCodigo)
);
  
-- INSERINDO DADOS EM  VEÍCULO

INSERT INTO veiculo (veiculoPlaca, veiculoAno, fkmarca, fkmodelo, fkcliente) VALUES
('ABC1D23', 1988, 4, 1, 7),   -- Chevette do cliente Carlos Silva
('XYZ2E45', 1976, 1, 2, 8),   -- Fusca da cliente Mariana Souza
('JKL3F67', 2012, 3, 3, 9),   -- Fiesta do cliente Rafael Oliveira
('MNO4G89', 2014, 3, 4, 10),  -- Focus da cliente Juliana Pereira
('PQR5H01', 1980, 1, 2, 11),  -- Fusca do cliente Roberto Santos
('STU6J23', 1992, 4, 1, 12);  -- Chevette da cliente Isabela Rocha
  
SELECT * FROM veiculo;
SELECT veiculoCodigo, veiculoPlaca, fkcliente FROM veiculo;
SELECT marcaCodigo, marcaNome FROM marca;
SELECT modeloCodigo, modeloNome FROM modelo;
SELECT clienteCodigo, clienteNome FROM cliente;
  
-- CRIANDO TABELA DE ORDEM DE SERVIÇO

CREATE TABLE ordemservico (
  OS int NOT NULL AUTO_INCREMENT PRIMARY KEY,
  osDataSaida date NOT NULL,
  osDataEntrada date NOT NULL,
  osStatus varchar(90) NOT NULL,
  osTotal double NOT NULL,
  fkCliente int DEFAULT NULL,
  fkVeiculo int DEFAULT NULL,
  fkCPagamento int default NULL,
  
  constraint fkclientecodigo foreign key(fkCliente) references cliente(clienteCodigo),
  constraint fkcpagamento foreign key(fkCPagamento) references controlepagamento (cpCodigo),
  constraint fkveiculocodigo foreign key(fkVeiculo) references veiculo(veiculoCodigo)
);

-- INSERINDO DADOS NA TABELA DE ORDEM DE SERVIÇO

INSERT INTO ordemservico (osDataEntrada, osDataSaida, osStatus, osTotal, fkCliente, fkVeiculo, fkCPagamento) VALUES
('2025-02-01', '2025-02-03', 'Finalizada', 850.00, 7, 1, NULL),   -- Chevette do Carlos
('2025-02-05', '2025-02-07', 'Finalizada', 1200.00, 8, 2, NULL),  -- Fusca da Mariana
('2025-02-10', '2025-02-11', 'Em andamento', 450.00, 9, 3, NULL), -- Fiesta do Rafael
('2025-02-12', '2025-02-14', 'Aguardando peça', 980.00, 10, 4, NULL), -- Focus da Juliana
('2025-02-15', '2025-02-18', 'Finalizada', 650.00, 11, 5, NULL), -- Fusca do Roberto
('2025-02-20', '2025-02-22', 'Aguardando aprovação', 1500.00, 12, 6, NULL); -- Chevette da Isabela
    
-- CRIANDO TABELA PARCELA
CREATE TABLE parcela (
	  codParcela int NOT NULL AUTO_INCREMENT PRIMARY KEY,
	  valorParcela double NOT NULL DEFAULT '0',
	  dataPagParcela date NOT NULL,
	  numParcela int NOT NULL DEFAULT '0',
	  statusPagamento varchar(50) NOT NULL DEFAULT '0',
	  numTotalParcelas int NOT NULL DEFAULT '0',
	  fkcpagamento int DEFAULT NULL,
	  constraint fkcontrolepagamento foreign key(fkcpagamento) references controlepagamento (cpCodigo)
 );
 
 -- POPULANDO TABELA PARCELA
 INSERT INTO parcela (valorParcela, dataPagParcela, numParcela, statusPagamento, numTotalParcelas, fkcpagamento) VALUES
(850.00, '2025-02-03', 1, 'Pago', 1, 1),-- PAGAMENTO 1 (cpCodigo = 1) – À vista (1 parcela)
(500.00, '2025-02-10', 1, 'Pago', 2, 2),-- PAGAMENTO 2 (cpCodigo = 2) – 2 parcelas de R$ 500 cada
(500.00, '2025-03-10', 2, 'A vencer', 2, 2),-- PAGAMENTO 2 (cpCodigo = 2) – 2 parcelas de R$ 500 cada
(300.00, '2025-02-12', 1, 'Pago', 3, 3),-- PAGAMENTO 3 (cpCodigo = 3) – 3 parcelas de R$ 300 cada
(300.00, '2025-03-12', 2, 'A vencer', 3, 3),-- PAGAMENTO 3 (cpCodigo = 3) – 3 parcelas de R$ 300 cada
(300.00, '2025-04-12', 3, 'A vencer', 3, 3);-- PAGAMENTO 3 (cpCodigo = 3) – 3 parcelas de R$ 300 cada
 
 -- CRIANDO TABELA DE PRODUTO
 
 CREATE TABLE IF NOT EXISTS produto ( 
	  produtoCodigo int NOT NULL AUTO_INCREMENT PRIMARY KEY,
	  produtoValorCompra double NOT NULL DEFAULT '0',
	  produtoTipo varchar(90) NOT NULL DEFAULT '0',
	  produtoValorVenda double NOT NULL DEFAULT '0',
	  produtoQtd int NOT NULL DEFAULT '0',
	  fkOs int DEFAULT NULL,
	  constraint fkOs foreign key(fkOs) references ordemservico(OS)
  );
  
  -- POPULANDO TABELA DE PRODUTO
  
  INSERT INTO produto (produtoValorCompra, produtoTipo, produtoValorVenda, produtoQtd, fkOs) VALUES
(150.00, 'Óleo Lubrificante', 200.00, 2, 1),-- OS 1 Chevette do Carlos Silva
(50.00, 'Filtro de Óleo', 80.00, 1, 1),

(300.00, 'Bateria', 450.00, 1, 2),-- OS 2 Fusca da Mariana Souza
(100.00, 'Filtro de Ar', 150.00, 2, 2),

(120.00, 'Pastilha de Freio', 200.00, 4, 3),-- OS 3 Fiesta do Rafael Oliveira
(80.00, 'Disco de Freio', 150.00, 2, 3),

(400.00, 'Pneu 185/65', 550.00, 4, 4),-- OS 4 Focus da Juliana Pereira

(250.00, 'Velas de Ignição', 350.00, 4, 5),-- OS 5 Fusca do Roberto Santos

(500.00, 'Amortecedor', 700.00, 2, 6),-- OS 6 Chevette da Isabela Rocha
(60.00, 'Filtro de Combustível', 100.00, 1, 6);

-- RECUPERANDO DADOS COM SELECT

SELECT c.clienteNome, v.veiculoPlaca, v.veiculoAno FROM cliente c JOIN veiculo v ON c.clienteCodigo = v.fkcliente
WHERE v.veiculoAno > 1980 ORDER BY c.clienteNome ASC;

-- SELECT COM HABING GROUP BY, SOMA E ORDER BY:

SELECT c.clienteNome, SUM(p.produtoValorVenda * p.produtoQtd) AS totalGasto FROM cliente c
JOIN ordemservico os ON c.clienteCodigo = os.fkCliente JOIN produto p ON os.OS = p.fkOs
GROUP BY c.clienteNome HAVING totalGasto > 1000 ORDER BY totalGasto DESC;

-- SELECT COM JOIN WHERE GRUOUP BY E ORDER BY:

SELECT os.OS,c.clienteNome,v.veiculoPlaca,os.osTotal,COUNT(p.produtoCodigo) AS qtdProdutos FROM ordemservico os JOIN cliente c ON os.fkCliente = c.clienteCodigo
JOIN veiculo v ON os.fkVeiculo = v.veiculoCodigo LEFT JOIN produto p ON os.OS = p.fkOs WHERE os.osStatus = 'Finalizada' GROUP BY os.OS, c.clienteNome, v.veiculoPlaca, os.osTotal
ORDER BY os.osDataEntrada ASC;