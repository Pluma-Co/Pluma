CREATE DATABASE pluma;

USE pluma;

CREATE TABLE empresa (
    id INT PRIMARY KEY AUTO_INCREMENT,
    razaoSocial VARCHAR(100) NOT NULL,
    cnpj CHAR(14) UNIQUE NOT NULL,
    codEmpresa CHAR(8) NOT NULL UNIQUE, -- XXXX1234
    dtCadastro DATETIME NOT NULL DEFAULT NOW()
);

CREATE TABLE usina (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    dtCadastro DATETIME NOT NULL DEFAULT NOW(),
    cidade VARCHAR(60) NOT NULL,
    estado VARCHAR(45) NOT NULL,
    logradouro VARCHAR(100) NOT NULL,
    fkEmpresa INT NOT NULL,
    FOREIGN KEY (fkEmpresa) REFERENCES empresa(id)
);

CREATE TABLE usuario (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    email VARCHAR(80) NOT NULL,
    senha VARCHAR(50) NOT NULL,
    dtCadastro DATETIME NOT NULL DEFAULT NOW(),
    permissao VARCHAR(45) NOT NULL DEFAULT 'operador',
    fkEmpresa INT NOT NULL,
    FOREIGN KEY (fkEmpresa) REFERENCES empresa(id),
    CONSTRAINT chkPermissao CHECK(permissao IN('operador','administrador'))
);

CREATE TABLE sensor (
    id INT PRIMARY KEY AUTO_INCREMENT,
    localInstalacao VARCHAR(45) NOT NULL,
    ativo TINYINT NOT NULL,
    dtInstalacao DATE NOT NULL,
    numeroSerie VARCHAR(20) NOT NULL,
    fkUsina INT NOT NULL,
    FOREIGN KEY (fkUsina) REFERENCES usina(id)
);

CREATE TABLE medicao (
    id INT PRIMARY KEY AUTO_INCREMENT,
    indiceGas DECIMAL(10,2) NOT NULL,
    dtMedicao DATETIME NOT NULL DEFAULT NOW(),
    fkSensor INT NOT NULL,
    FOREIGN KEY (fkSensor) REFERENCES sensor(id)
);

CREATE TABLE vazamento (
  id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  vazamentoTotal DECIMAL(10,2) NOT NULL,
  dataInicio DATETIME NOT NULL,
  dataFim DATETIME NOT NULL,
  fkSensor INT NOT NULL,
  FOREIGN KEY (fkSensor) REFERENCES sensor(id)
);

SELECT * FROM medicao;

INSERT INTO empresa (razaoSocial, cnpj, codEmpresa, dtCadastro) VALUES
('RZK Energia', '28133664000148', 'RZKE0001', '2026-09-30'),
('Ecoparque Usina Paulínia Verde', '03279285002850', 'EUPV0002', '2026-09-30'),
('Termoverde Caieiras', '10490040000112', 'TECA0003', '2026-09-30'),
('Biogás Energia Ambiental S.A.', '04131501000168', 'BESA0004', '2026-09-30'),
('Cocal Energia S.A', '14788495000170', 'COEN0005', '2026-09-30');

SELECT * FROM empresa;
SELECT * FROM medicao ORDER BY id DESC;


INSERT INTO usina (nome, dtCadastro, cidade, estado, logradouro, fkEmpresa) VALUES 
('Thopen',  NOW(), 'São Paulo', 'SP', 'Estr. de Sapopemba, 23325 - Cidade Satélite Santa Bárbara', 1),
('UTE Paulínia Verde', NOW(), 'Paulínia', 'SP', 'Avenida Orlando Vedovello, 894 - Parque da Represa, Paulínia', 2),
('UVS Termoverde Caieiras', NOW(), 'Caieiras', 'SP', 'Via de Acesso Norte, Km 33 Rodovia dos Bandeirantes – Bairro Calcárea, Caieiras', 3),
('Usina Bandeirantes', NOW(), 'São Paulo', 'SP', 'Rua Mogeiro, 1.580 – Vila Perus', 4),
('Usina Cocal', NOW(), 'Narandiba', 'SP', 'Estrada Municipal Narandiba – Fazenda Mosquito', 5);

SELECT * FROM usina;
INSERT INTO sensor (localInstalacao, ativo, dtInstalacao, numeroSerie, fkUsina) VALUES 
('Armazenamento', 1, '2026-09-30', 'MQ2-SP01', 1),
('Purificador', 1, '2026-09-30', 'MQ2-SP02', 1),
('Compressor', 1, '2026-09-30', 'MQ2-CAIE01', 1),
('Biodigestor', 1, '2026-09-30', 'MQ2-SP03', 2),
('Gasômetro Principal', 1, '2026-09-30', 'MQ2-NARAN01', 3);

INSERT INTO usuario (nome, email, senha, dtCadastro, permissao, fkEmpresa) VALUES
('Fabio Alves', 'fabio.alves@rzk.com', 'senha123', NOW(), 'administrador', 1),
('Ana Souza', 'ana.souza@ecoparque.com', 'senha1234', NOW(), 'operador', 2),
('Claudio Frizzarini', 'claudio.frizzarini@gmail.com', 'senha1234', NOW(), 'operador', 3),
('Isis Cruz', 'isis.cruz@gmail.com', 'senha123', NOW(), 'administrador', 4),
('Carlos Monteiro', 'carlos.monteiro@icloud.com', 'senha123', NOW(), 'operador', 1);


INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES

-- SENSOR 1: ARMAZENAMENTO
(0,    '2026-10-01 08:00:00', 1),
(200,  '2026-10-01 09:00:00', 1),
(450,  '2026-10-01 10:00:00', 1),
(800,  '2026-10-01 12:00:00', 1),
(1200, '2026-10-01 14:00:00', 1),

(0,    '2026-10-04 08:00:00', 1),
(300,  '2026-10-04 10:00:00', 1),
(650,  '2026-10-04 12:00:00', 1),
(1200, '2026-10-04 14:00:00', 1),

(0,    '2026-10-25 08:00:00', 1),
(250,  '2026-10-25 11:00:00', 1),
(600,  '2026-10-25 14:00:00', 1),
(900,  '2026-10-25 17:00:00', 1),
(1200, '2026-10-25 20:00:00', 1),

-- SENSOR 2: PURIFICADOR
(0,    '2026-10-01 09:00:00', 2),
(150,  '2026-10-01 10:00:00', 2),
(400,  '2026-10-01 12:00:00', 2),
(800,  '2026-10-01 14:00:00', 2),
(1200, '2026-10-01 15:00:00', 2),

(0,    '2026-10-04 09:00:00', 2),
(250,  '2026-10-04 11:00:00', 2),
(600,  '2026-10-04 13:00:00', 2),
(1200, '2026-10-04 15:00:00', 2),

(0,    '2026-10-25 09:00:00', 2),
(300,  '2026-10-25 10:00:00', 2),
(700,  '2026-10-25 11:00:00', 2),
(1200, '2026-10-25 12:00:00', 2),

-- SENSOR 3: COMPRESSOR
(0,    '2026-10-01 10:00:00', 3),
(100,  '2026-10-01 11:00:00', 3),
(350,  '2026-10-01 13:00:00', 3),
(750,  '2026-10-01 14:00:00', 3),
(1200, '2026-10-01 16:00:00', 3),

(0,    '2026-10-04 10:00:00', 3),
(200,  '2026-10-04 12:00:00', 3),
(550,  '2026-10-04 14:00:00', 3),
(900,  '2026-10-04 15:00:00', 3),
(1200, '2026-10-04 16:00:00', 3),

(0,    '2026-10-25 10:00:00', 3),
(300,  '2026-10-25 11:00:00', 3),
(650,  '2026-10-25 12:00:00', 3),
(1200, '2026-10-25 13:00:00', 3);


-- vazamentos
INSERT INTO vazamento (vazamentoTotal, dataInicio, dataFim, fkSensor) VALUES

-- SENSOR 1 (8 vazamentos de 6h e 1 de 12h)
(3200.00, '2026-10-01 08:00:00', '2026-10-01 14:00:00', 1),
(4500.00, '2026-10-04 08:00:00', '2026-10-04 14:00:00', 1),
(5800.00, '2026-10-07 08:00:00', '2026-10-07 14:00:00', 1),
(6100.00, '2026-10-10 08:00:00', '2026-10-10 14:00:00', 1),
(7200.00, '2026-10-13 08:00:00', '2026-10-13 14:00:00', 1),
(7900.00, '2026-10-16 08:00:00', '2026-10-16 14:00:00', 1),
(8100.00, '2026-10-19 08:00:00', '2026-10-19 14:00:00', 1),
(8200.00, '2026-10-22 08:00:00', '2026-10-22 14:00:00', 1),
(8433.00, '2026-10-25 08:00:00', '2026-10-25 20:00:00', 1),

-- SENSOR 2 (8 vazamentos de 6h e 1 de 3h)
(1200.00, '2026-10-01 09:00:00', '2026-10-01 15:00:00', 2),
(1800.00, '2026-10-04 09:00:00', '2026-10-04 15:00:00', 2),
(2100.00, '2026-10-07 09:00:00', '2026-10-07 15:00:00', 2),
(2500.00, '2026-10-10 09:00:00', '2026-10-10 15:00:00', 2),
(2900.00, '2026-10-13 09:00:00', '2026-10-13 15:00:00', 2),
(3100.00, '2026-10-16 09:00:00', '2026-10-16 15:00:00', 2),
(3400.00, '2026-10-19 09:00:00', '2026-10-19 15:00:00', 2),
(3600.00, '2026-10-22 09:00:00', '2026-10-22 15:00:00', 2),
(3787.00, '2026-10-25 09:00:00', '2026-10-25 12:00:00', 2),

-- SENSOR 3 (8 vazamentos de 6h e 1 de 3h)
(100.00, '2026-10-01 10:00:00', '2026-10-01 16:00:00', 3),
(150.00, '2026-10-04 10:00:00', '2026-10-04 16:00:00', 3),
(180.00, '2026-10-07 10:00:00', '2026-10-07 16:00:00', 3),
(220.00, '2026-10-10 10:00:00', '2026-10-10 16:00:00', 3),
(250.00, '2026-10-13 10:00:00', '2026-10-13 16:00:00', 3),
(280.00, '2026-10-16 10:00:00', '2026-10-16 16:00:00', 3),
(300.00, '2026-10-19 10:00:00', '2026-10-19 16:00:00', 3),
(320.00, '2026-10-22 10:00:00', '2026-10-22 16:00:00', 3),
(340.00, '2026-10-25 10:00:00', '2026-10-25 13:00:00', 3);


SELECT * FROM empresa;
SELECT * FROM sensor;
SELECT * FROM usina;
SELECT * FROM usuario;

-- Selecionar todos os dados das tabelas união completa entre empresa, usina e sensores.
SELECT * 
FROM empresa
JOIN usina ON empresa.id = usina.fkEmpresa
INNER JOIN sensor ON usina.id = sensor.fkUsina;

-- Selecionar empresas sua localização, sensores e seus locais correspondentes
SELECT 
empresa.razaoSocial AS 'Empresa Operadora',
usina.cidade AS 'Cidade',
usina.logradouro AS 'Localização da Usina',
sensor.numeroSerie AS 'Código do Sensor',
sensor.localInstalacao AS 'Ponto de Monitoramento'
FROM empresa
INNER JOIN usina ON empresa.id = usina.fkEmpresa
INNER JOIN sensor ON usina.id = sensor.fkUsina;

-- Selecionar apenas o nome de cada empresa junto com o endereço de suas usinas
SELECT 
empresa.razaoSocial AS NOME_EMPRESA,
usina.logradouro AS ENDEREÇO_USINA
FROM empresa
INNER JOIN usina ON empresa.id = usina.fkEmpresa;

-- Selecionar usina e seus sensores respectivos mostrando apenas sensores ativos 
SELECT 
empresa.razaoSocial AS EMPRESA,
usina.nome AS USINA,
sensor.numeroSerie AS SENSORES_ATIVOS
FROM usina 
JOIN sensor ON sensor.fkUsina = usina.id
LEFT JOIN empresa ON empresa.id = usina.fkEmpresa
WHERE ativo = 1;


-- Selecionar empresas de São Paulo e suas respectivas usinas
SELECT 
empresa.razaoSocial AS NOME_EMPRESA,
usina.cidade AS USINA,
usina.estado AS CIDADE 
FROM empresa
INNER JOIN usina ON empresa.id = usina.fkEmpresa
WHERE usina.estado = 'SP';


-- Selects - Dashboard Antiga

-- Historico de medições
SELECT * FROM medicao
ORDER BY dtMedicao DESC;

-- Vazamento total ultimos 30 dias
SELECT 
    ROUND(SUM(v.vazamentoTotal) / 10000, 2) AS totalVazamento
FROM vazamento v
JOIN sensor s ON v.fkSensor = s.id
WHERE dataInicio >= DATE_SUB(NOW(), INTERVAL 30 DAY) -- DATE(NOW())
AND dataInicio <= NOW()
AND s.fkUsina = 1; -- $ { idUsina };

-- Total de vazamentos
SELECT COUNT(*) qtdVazamentos
FROM vazamento v
JOIN sensor s ON s.id = v.fkSensor
WHERE dataInicio >= DATE_SUB(NOW(), INTERVAL 30 DAY)
AND dataInicio <= NOW()
AND s.fkUsina = 1; -- $ { idUsina } ;

SELECT * FROM vazamento join sensor ON sensor.id = vazamento.fkSensor;

-- Maior tempo de vazamento
SELECT MAX(TIMESTAMPDIFF(HOUR, dataInicio, dataFim)) maiorTempoVazamento
FROM vazamento
WHERE dataInicio >= DATE_SUB(NOW(), INTERVAL 30 DAY)
AND dataInicio <= NOW();

SELECT * FROM vazamento;

-- Tempo medio de reparo
SELECT TRUNCATE(AVG(TIMESTAMPDIFF(HOUR, dataInicio, dataFim)), 0) medioReparo
FROM vazamento
WHERE dataInicio >= DATE_SUB(NOW(), INTERVAL 30 DAY)
AND dataInicio <= NOW();

-- Vazamento total por mes
SELECT 
    MONTH(v.dataFim) AS mes,
    SUM(v.vazamentoTotal) / 10000 AS totalVazamento
FROM vazamento v
JOIN sensor s ON v.fkSensor = s.id
WHERE s.fkUsina = 1 -- $ { fkUsina }
  AND YEAR(v.dataFim) = YEAR(CURDATE())
GROUP BY MONTH(v.dataFim)
ORDER BY mes;


-- Vazamento Total por Local
SELECT
sensor.localInstalacao 'Vazamento por Local',
sensor.fkUsina,
SUM(vazamento.vazamentoTotal) / 10000 Total
FROM vazamento
JOIN sensor ON vazamento.fkSensor = sensor.id
WHERE vazamento.dataInicio >= DATE_SUB(NOW(), INTERVAL 30 DAY)
AND vazamento.dataInicio < NOW()
AND sensor.fkUsina = 1 -- $ { idUsina }
GROUP BY sensor.localInstalacao, sensor.fkUsina
ORDER BY Total DESC;


-- VIEWS - DASHBOARD ATUALIZADA

USE pluma;

-- Lista de sensores com vazamento
CREATE VIEW vwListaVazamentos AS
	SELECT s.localInstalacao, m.indiceGas,
    CASE 
		WHEN m.indiceGas <= 2000 THEN 'Leve'
        WHEN m.indiceGas <= 5000 THEN 'Moderado'
        ELSE 'Crítico'
	END AS 'Classificação'
    FROM sensor s
    JOIN medicao m ON m.fkSensor = s.id
    GROUP BY s.localInstalacao;


-- SELECT ULTIMOS 7 REGISTROS POR SENSOR
SELECT
    s.id AS sensorId,
    s.localInstalacao AS localSensor,
    m.indiceGas,
    DATE_FORMAT(m.dtMedicao, '%H:%i:%s') AS momento_grafico,
    m.dtMedicao
FROM medicao m
JOIN sensor s ON s.id = m.fkSensor
WHERE s.fkUsina = 1
    AND (
        SELECT COUNT(*)
        FROM medicao m2
        WHERE m2.fkSensor = m.fkSensor
            AND m2.dtMedicao > m.dtMedicao
    ) < 7
ORDER BY
    s.id,
    m.dtMedicao ASC;

-- SELECT ULTIMO REGISTRO DE CADA SENSOR
SELECT
    s.id AS sensorId,
    s.localInstalacao AS localSensor,
    m.indiceGas,
    DATE_FORMAT(m.dtMedicao, '%H:%i:%s') AS momento_grafico,
    m.dtMedicao
FROM sensor s
JOIN medicao m ON m.fkSensor = s.id
WHERE s.fkUsina = 1
    AND m.dtMedicao = (
        SELECT MAX(m2.dtMedicao)
        FROM medicao m2
        WHERE m2.fkSensor = s.id
    )
ORDER BY s.id;
SELECT * FROM vazamento ORDER BY id DESC;
SELECT * FROM medicao WHERE dtMedicao = '2026-12-01 14:49:08';
-- SELECT KPI (vazamentos por status)
CREATE VIEW vwVazamentosKpi AS
	SELECT
		s.fkUsina idUsina,
		COUNT(CASE WHEN m.indiceGas >= 500 AND m.indiceGas < 2000 THEN 1 END) AS qtdLeve,
		COUNT(CASE WHEN m.indiceGas >= 2000 AND m.indiceGas < 5000 THEN 1 END) AS qtdModerado,
		COUNT(CASE WHEN m.indiceGas >= 5000 THEN 1 END) AS qtdCritico,
        COUNT(CASE WHEN m.indiceGas < 500 THEN 1 END) AS qtdNormal
	FROM sensor s
	JOIN medicao m ON m.fkSensor = s.id
	WHERE m.dtMedicao = (
			SELECT MAX(m2.dtMedicao)
			FROM medicao m2
			WHERE m2.fkSensor = s.id
		)
	GROUP BY s.fkUsina;

-- VIEW HISTORICO DE VAZAMENTOS
CREATE VIEW vwHistoricoVazamentos AS
SELECT
    u.id AS idUsina,
    u.nome AS usina,
    s.localInstalacao AS local,
    v.vazamentoTotal AS vazamento,
    CONCAT(TIMESTAMPDIFF(HOUR, v.dataInicio, v.dataFim), 'h') AS duracao,
    DATE_FORMAT(v.datafim, '%d/%m/%Y %H:%i')    AS data,
    v.dataFim AS dataFim
FROM vazamento v
JOIN sensor s ON s.id = v.fkSensor
JOIN usina  u ON u.id = s.fkUsina;

use pluma;

INSERT INTO medicao (indiceGas, dtMedicao, fkSensor)
VALUES (3000, NOW(), 1),
(5100,NOW(), 2),
(7000, NOW(), 3);

CREATE INDEX idx_usina_empresa
ON usina(fkEmpresa);

CREATE INDEX idx_sensor_usina
ON sensor(fkUsina);


CREATE INDEX idx_medicao_sensor_data
ON medicao(fkSensor, dtMedicao);


USE pluma;

INSERT INTO usina (nome, dtCadastro, cidade, estado, logradouro, fkEmpresa)
VALUES (
    'Thopen Unidade 2',
    NOW(),
    'São Bernardo do Campo',
    'SP',
    'Avenida Industrial, 1000 - São Bernardo do Campo',
    1
);
INSERT INTO sensor
(localInstalacao, ativo, dtInstalacao, numeroSerie, fkUsina)
VALUES
('Armazenamento', 1, '2026-12-01', 'MQ2-TH02-01', 6),
('Biodigestor',   1, '2026-12-01', 'MQ2-TH02-02', 6),
('Compressor',    1, '2026-12-01', 'MQ2-TH02-03', 6);



INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES
(52800.00, '2026-01-15 08:00:00', 1),
(84520.00, '2026-01-15 09:00:00', 1),
(113250.00, '2026-01-15 10:00:00', 1),
(0.00, '2026-01-15 11:00:00', 1),
(53500.00, '2026-02-15 08:00:00', 1),
(85420.00, '2026-02-15 09:00:00', 1),
(114350.00, '2026-02-15 10:00:00', 1),
(0.00, '2026-02-15 11:00:00', 1),
(54200.00, '2026-03-15 08:00:00', 1),
(86320.00, '2026-03-15 09:00:00', 1),
(115450.00, '2026-03-15 10:00:00', 1),
(0.00, '2026-03-15 11:00:00', 1),
(54900.00, '2026-04-15 08:00:00', 1),
(87220.00, '2026-04-15 09:00:00', 1),
(116550.00, '2026-04-15 10:00:00', 1),
(0.00, '2026-04-15 11:00:00', 1),
(55600.00, '2026-05-15 08:00:00', 1),
(88120.00, '2026-05-15 09:00:00', 1),
(117650.00, '2026-05-15 10:00:00', 1),
(0.00, '2026-05-15 11:00:00', 1),
(56300.00, '2026-06-15 08:00:00', 1),
(89020.00, '2026-06-15 09:00:00', 1),
(118750.00, '2026-06-15 10:00:00', 1),
(0.00, '2026-06-15 11:00:00', 1),
(57000.00, '2026-07-15 08:00:00', 1),
(89920.00, '2026-07-15 09:00:00', 1),
(119850.00, '2026-07-15 10:00:00', 1),
(0.00, '2026-07-15 11:00:00', 1),
(57700.00, '2026-08-15 08:00:00', 1),
(90820.00, '2026-08-15 09:00:00', 1),
(120950.00, '2026-08-15 10:00:00', 1),
(0.00, '2026-08-15 11:00:00', 1),
(58400.00, '2026-09-15 08:00:00', 1),
(91720.00, '2026-09-15 09:00:00', 1),
(122050.00, '2026-09-15 10:00:00', 1),
(0.00, '2026-09-15 11:00:00', 1),
(59100.00, '2026-10-15 08:00:00', 1),
(92620.00, '2026-10-15 09:00:00', 1),
(123150.00, '2026-10-15 10:00:00', 1),
(0.00, '2026-10-15 11:00:00', 1),
(59800.00, '2026-11-15 08:00:00', 1),
(93520.00, '2026-11-15 09:00:00', 1),
(124250.00, '2026-11-15 10:00:00', 1),
(0.00, '2026-11-15 11:00:00', 1),
(48900.00, '2026-01-15 08:00:00', 2),
(80140.00, '2026-01-15 09:00:00', 2),
(106400.00, '2026-01-15 10:00:00', 2),
(0.00, '2026-01-15 11:00:00', 2),
(49600.00, '2026-02-15 08:00:00', 2),
(81040.00, '2026-02-15 09:00:00', 2),
(107500.00, '2026-02-15 10:00:00', 2),
(0.00, '2026-02-15 11:00:00', 2),
(50300.00, '2026-03-15 08:00:00', 2),
(81940.00, '2026-03-15 09:00:00', 2),
(108600.00, '2026-03-15 10:00:00', 2),
(0.00, '2026-03-15 11:00:00', 2),
(51000.00, '2026-04-15 08:00:00', 2),
(82840.00, '2026-04-15 09:00:00', 2),
(109700.00, '2026-04-15 10:00:00', 2),
(0.00, '2026-04-15 11:00:00', 2),
(51700.00, '2026-05-15 08:00:00', 2),
(83740.00, '2026-05-15 09:00:00', 2),
(110800.00, '2026-05-15 10:00:00', 2),
(0.00, '2026-05-15 11:00:00', 2),
(52400.00, '2026-06-15 08:00:00', 2),
(84640.00, '2026-06-15 09:00:00', 2),
(111900.00, '2026-06-15 10:00:00', 2),
(0.00, '2026-06-15 11:00:00', 2),
(53100.00, '2026-07-15 08:00:00', 2),
(85540.00, '2026-07-15 09:00:00', 2),
(113000.00, '2026-07-15 10:00:00', 2),
(0.00, '2026-07-15 11:00:00', 2),
(53800.00, '2026-08-15 08:00:00', 2),
(86440.00, '2026-08-15 09:00:00', 2),
(114100.00, '2026-08-15 10:00:00', 2),
(0.00, '2026-08-15 11:00:00', 2),
(54500.00, '2026-09-15 08:00:00', 2),
(87340.00, '2026-09-15 09:00:00', 2),
(115200.00, '2026-09-15 10:00:00', 2),
(0.00, '2026-09-15 11:00:00', 2),
(55200.00, '2026-10-15 08:00:00', 2),
(88240.00, '2026-10-15 09:00:00', 2),
(116300.00, '2026-10-15 10:00:00', 2),
(0.00, '2026-10-15 11:00:00', 2),
(55900.00, '2026-11-15 08:00:00', 2),
(89140.00, '2026-11-15 09:00:00', 2),
(117400.00, '2026-11-15 10:00:00', 2);

CREATE INDEX idx_vazamento_sensor_data
ON vazamento(fkSensor, dataInicio);

INSERT INTO usuario (nome, email, senha, fkEmpresa) VALUES ('João Pereira', 'joao@pluma.com', 'Pluma@2026', 1);

SELECT MONTH(vazamento.dataInicio) mes, SUM(vazamento.vazamentoTotal) / 50000 total
                        FROM vazamento
                        JOIN sensor ON vazamento.fkSensor = sensor.id
                        WHERE YEAR(vazamento.dataInicio) = YEAR(NOW())
                        AND sensor.fkUsina = 1
                        GROUP BY MONTH(vazamento.dataInicio)
                        ORDER BY mes;
						
INSERT INTO vazamento (vazamentoTotal, dataInicio, dataFim, fkSensor) VALUES
(250570.00, '2026-01-15 08:00:00', '2026-01-15 11:00:00', 1),
(253270.00, '2026-02-15 08:00:00', '2026-02-15 11:00:00', 1),
(255970.00, '2026-03-15 08:00:00', '2026-03-15 11:00:00', 1),
(258670.00, '2026-04-15 08:00:00', '2026-04-15 11:00:00', 1),
(261370.00, '2026-05-15 08:00:00', '2026-05-15 11:00:00', 1),
(264070.00, '2026-06-15 08:00:00', '2026-06-15 11:00:00', 1),
(266770.00, '2026-07-15 08:00:00', '2026-07-15 11:00:00', 1),
(269470.00, '2026-08-15 08:00:00', '2026-08-15 11:00:00', 1),
(272170.00, '2026-09-15 08:00:00', '2026-09-15 11:00:00', 1),
(274870.00, '2026-10-15 08:00:00', '2026-10-15 11:00:00', 1),
(277570.00, '2026-11-15 08:00:00', '2026-11-15 11:00:00', 1),
(235440.00, '2026-01-15 08:00:00', '2026-01-15 11:00:00', 2),
(238140.00, '2026-02-15 08:00:00', '2026-02-15 11:00:00', 2),
(240840.00, '2026-03-15 08:00:00', '2026-03-15 11:00:00', 2),
(243540.00, '2026-04-15 08:00:00', '2026-04-15 11:00:00', 2),
(246240.00, '2026-05-15 08:00:00', '2026-05-15 11:00:00', 2),
(248940.00, '2026-06-15 08:00:00', '2026-06-15 11:00:00', 2),
(251640.00, '2026-07-15 08:00:00', '2026-07-15 11:00:00', 2),
(254340.00, '2026-08-15 08:00:00', '2026-08-15 11:00:00', 2),
(257040.00, '2026-09-15 08:00:00', '2026-09-15 11:00:00', 2),
(259740.00, '2026-10-15 08:00:00', '2026-10-15 11:00:00', 2),
(262440.00, '2026-11-15 08:00:00', '2026-11-15 11:00:00', 2),
(264810.00, '2026-01-15 08:00:00', '2026-01-15 11:00:00', 3),
(267510.00, '2026-02-15 08:00:00', '2026-02-15 11:00:00', 3),
(270210.00, '2026-03-15 08:00:00', '2026-03-15 11:00:00', 3),
(272910.00, '2026-04-15 08:00:00', '2026-04-15 11:00:00', 3),
(275610.00, '2026-05-15 08:00:00', '2026-05-15 11:00:00', 3),
(278310.00, '2026-06-15 08:00:00', '2026-06-15 11:00:00', 3),
(281010.00, '2026-07-15 08:00:00', '2026-07-15 11:00:00', 3),
(283710.00, '2026-08-15 08:00:00', '2026-08-15 11:00:00', 3),
(286410.00, '2026-09-15 08:00:00', '2026-09-15 11:00:00', 3),
(289110.00, '2026-10-15 08:00:00', '2026-10-15 11:00:00', 3),
(291810.00, '2026-11-15 08:00:00', '2026-11-15 11:00:00', 3),
(282920.00, '2026-01-15 08:00:00', '2026-01-15 11:00:00', 6),
(285620.00, '2026-02-15 08:00:00', '2026-02-15 11:00:00', 6),
(288320.00, '2026-03-15 08:00:00', '2026-03-15 11:00:00', 6),
(291020.00, '2026-04-15 08:00:00', '2026-04-15 11:00:00', 6),
(293720.00, '2026-05-15 08:00:00', '2026-05-15 11:00:00', 6),
(296420.00, '2026-06-15 08:00:00', '2026-06-15 11:00:00', 6),
(299120.00, '2026-07-15 08:00:00', '2026-07-15 11:00:00', 6),
(301820.00, '2026-08-15 08:00:00', '2026-08-15 11:00:00', 6),
(304520.00, '2026-09-15 08:00:00', '2026-09-15 11:00:00', 6),
(307220.00, '2026-10-15 08:00:00', '2026-10-15 11:00:00', 6),
(309920.00, '2026-11-15 08:00:00', '2026-11-15 11:00:00', 6),
(245790.00, '2026-01-15 08:00:00', '2026-01-15 11:00:00', 7),
(248490.00, '2026-02-15 08:00:00', '2026-02-15 11:00:00', 7),
(251190.00, '2026-03-15 08:00:00', '2026-03-15 11:00:00', 7),
(253890.00, '2026-04-15 08:00:00', '2026-04-15 11:00:00', 7),
(256590.00, '2026-05-15 08:00:00', '2026-05-15 11:00:00', 7),
(259290.00, '2026-06-15 08:00:00', '2026-06-15 11:00:00', 7),
(261990.00, '2026-07-15 08:00:00', '2026-07-15 11:00:00', 7),
(264690.00, '2026-08-15 08:00:00', '2026-08-15 11:00:00', 7),
(267390.00, '2026-09-15 08:00:00', '2026-09-15 11:00:00', 7),
(270090.00, '2026-10-15 08:00:00', '2026-10-15 11:00:00', 7),
(272790.00, '2026-11-15 08:00:00', '2026-11-15 11:00:00', 7),
(274660.00, '2026-01-15 08:00:00', '2026-01-15 11:00:00', 8),
(277360.00, '2026-02-15 08:00:00', '2026-02-15 11:00:00', 8),
(280060.00, '2026-03-15 08:00:00', '2026-03-15 11:00:00', 8),
(282760.00, '2026-04-15 08:00:00', '2026-04-15 11:00:00', 8),
(285460.00, '2026-05-15 08:00:00', '2026-05-15 11:00:00', 8),
(288160.00, '2026-06-15 08:00:00', '2026-06-15 11:00:00', 8),
(290860.00, '2026-07-15 08:00:00', '2026-07-15 11:00:00', 8),
(293560.00, '2026-08-15 08:00:00', '2026-08-15 11:00:00', 8),
(296260.00, '2026-09-15 08:00:00', '2026-09-15 11:00:00', 8),
(298960.00, '2026-10-15 08:00:00', '2026-10-15 11:00:00', 8),
(301660.00, '2026-11-15 08:00:00', '2026-11-15 11:00:00', 8);

USE pluma;

SELECT * FROM usina;

DESC sensor;

SELECT * FROM sensor;

INSERT INTO sensor() VALUES
	(DEFAULT, 'Armazenamento', 1, NOW(), 'abcd1234', 1),
	(DEFAULT, 'Armazenamento', 0, NOW(), 'abcd1234', 1),
	(DEFAULT, 'Armazenamento', 1, NOW(), 'abcd1234', 1),
	(DEFAULT, 'Armazenamento', 0, NOW(), 'abcd1234', 1),
	(DEFAULT, 'Armazenamento', 1, NOW(), 'abcd1234', 1),
	(DEFAULT, 'Armazenamento', 1, NOW(), 'abcd1234', 1),
	(DEFAULT, 'Armazenamento', 0, NOW(), 'abcd1234', 1),
	(DEFAULT, 'Armazenamento', 1, NOW(), 'abcd1234', 1);
    
CREATE VIEW vwSensores AS
SELECT
    s.id AS idSensor,
    s.fkUsina AS idUsina,
    s.numeroSerie,
    s.localInstalacao,
    s.ativo,
    s.dtInstalacao
FROM sensor s;

INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (350.00, '2026-12-03 15:15:00', 1);

INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (1400.00, '2026-12-03 15:30:00', 1);

INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (3200.00, '2026-12-03 16:30:00', 1);

INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (6800.00, '2026-12-03 17:30:00', 1);

INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (0.00, '2026-12-03 18:30:00', 1);

INSERT INTO vazamento (vazamentoTotal, dataInicio, dataFim, fkSensor)
    VALUES (11400.00, '2026-12-03 15:30:00', '2026-12-03 18:30:00', 1);

INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (0.00, '2026-12-03 16:00:00', 3);

INSERT INTO vazamento (vazamentoTotal, dataInicio, dataFim, fkSensor)
    VALUES (42600.00, '2026-12-03 09:00:00', '2026-12-03 16:00:00', 3);


INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (0.00, '2026-12-03 16:00:00', 2);

INSERT INTO vazamento (vazamentoTotal, dataInicio, dataFim, fkSensor)
    VALUES (13100.00, '2026-12-03 09:00:00', '2026-12-03 16:00:00', 2);

INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (350.00, '2026-12-04 03:15:00', 1);

INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (1400.00, '2026-12-04 03:30:00', 1);

INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (3200.00, '2026-12-04 04:30:00', 1);

INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (6800.00, '2026-12-04 05:30:00', 1);

INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (0.00, '2026-12-04 06:30:00', 1);

INSERT INTO vazamento (vazamentoTotal, dataInicio, dataFim, fkSensor)
    VALUES (11400.00, '2026-12-04 03:30:00', '2026-12-04 06:30:00', 1);

INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (0.00, '2026-12-04 04:00:00', 3);

INSERT INTO vazamento (vazamentoTotal, dataInicio, dataFim, fkSensor)
    VALUES (42600.00, '2026-12-04 01:00:00', '2026-12-04 04:00:00', 3);


INSERT INTO medicao (indiceGas, dtMedicao, fkSensor) VALUES (0.00, '2026-12-04 04:00:00', 2);

INSERT INTO vazamento (vazamentoTotal, dataInicio, dataFim, fkSensor)
    VALUES (13100.00, '2026-12-04 02:00:00', '2026-12-04 7:00:00', 2);