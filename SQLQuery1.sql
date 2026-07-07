CREATE DATABASE firma;

USE firma;

CREATE TABLE colaboradores (
   id INT PRIMARY KEY,
   nome VARCHAR(100),
   idade INT,
   cargo VARCHAR(50),
   salario DECIMAL(10,2),
   cidade VARCHAR(50),
   departamento VARCHAR(50)
);

INSERT INTO colaboradores VALUES
(1,'Ana',25,'Analista',4500,'São Paulo','TI'),
(2,'Carlos',40,'Gerente',8500,'Rio de Janeiro','Vendas'),
(3,'João',32,'Programador',6000,'São Paulo','TI'),
(4,'Maria',29,'Analista',4800,'Curitiba','RH'),
(5,'Pedro',38,'Programador',7200,'Curitiba','TI'),
(6,'Lucas',27,'Suporte',3200,'São Paulo','TI'),
(7,'Fernanda',45,'Diretora',12000,'Rio de Janeiro','Financeiro'),
(8,'Juliana',31,'Analista',5100,'Belo Horizonte','RH'),
(9,'Ricardo',36,'Gerente',9000,'São Paulo','Financeiro'),
(10,'Paula',26,'Estagiária',1800,'Curitiba','TI');

--consulta a tabela 
SELECT * FROM colaboradores;

--WHERE me ajuda a filtrar os elementos
SELECT * FROM colaboradores
WHERE salario = 10000

-- filtrando uma informação sobre duas colunas 
SELECT * FROM colaboradores
WHERE departamento ='TI'
AND salario > 5000

--filtrar dois possiveis resultados em uma coluna 
SELECT * FROM colaboradores
WHERE departamento = 'RH'
OR departamento = 'Financeiro'

--
SELECT * FROM colaboradores
WHERE departamento = 'TI'
AND cargo <> 'Programador'

SELECT * FROM colaboradores
WHERE departamento = 'TI'
OR departamento = 'RH'
AND salario > 4500

SELECT * FROM colaboradores
WHERE salario > 7000

SELECT * FROM colaboradores
WHERE cidade = 'Curitiba'
OR cidade = 'São Paulo'

SELECT * FROM colaboradores
WHERE departamento <> 'TI'

SELECT * FROM colaboradores
WHERE nome LIKE 'A%';

SELECT * FROM colaboradores
WHERE nome LIKE '%a';
