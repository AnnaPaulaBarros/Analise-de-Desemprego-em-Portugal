-- TRABALHO: Instituto Nacional de Estatística (INE) 
-- Sistema de Base de Dados
-- Nome: Anna Paula Barros da Silva

-- 1. SELEÇÃO E CRIAÇÃO DO BANCO DE DADOS
USE sbd24_129253;
GO

-- 2. REMOÇÃO DAS TABELAS (Limpeza de ambiente)
IF OBJECT_ID('Observation', 'U') IS NOT NULL DROP TABLE Observation;
IF OBJECT_ID('Dataset', 'U') IS NOT NULL DROP TABLE Dataset;
IF OBJECT_ID('Unit', 'U') IS NOT NULL DROP TABLE Unit;
IF OBJECT_ID('DemographicGroup', 'U') IS NOT NULL DROP TABLE DemographicGroup;
IF OBJECT_ID('TimePeriod', 'U') IS NOT NULL DROP TABLE TimePeriod;
IF OBJECT_ID('Region', 'U') IS NOT NULL DROP TABLE Region;
IF OBJECT_ID('Indicator', 'U') IS NOT NULL DROP TABLE Indicator;
IF OBJECT_ID('Source', 'U') IS NOT NULL DROP TABLE Source;
GO

-- 3. CRIAÇÃO DAS TABELAS (Normalização)
CREATE TABLE Source (id_source INT IDENTITY(1,1) PRIMARY KEY, name VARCHAR(100), url VARCHAR(200));
CREATE TABLE Indicator (id_indicator INT IDENTITY(1,1) PRIMARY KEY, name VARCHAR(100), description TEXT);
CREATE TABLE Region (id_region INT IDENTITY(1,1) PRIMARY KEY, name VARCHAR(100), code VARCHAR(20) UNIQUE);
CREATE TABLE TimePeriod (id_time INT IDENTITY(1,1) PRIMARY KEY, year INT, quarter INT);
CREATE TABLE DemographicGroup (id_group INT IDENTITY(1,1) PRIMARY KEY, gender VARCHAR(20), age_range VARCHAR(50));
CREATE TABLE Unit (id_unit INT IDENTITY(1,1) PRIMARY KEY, name VARCHAR(50));

CREATE TABLE Dataset (
    id_dataset INT IDENTITY(1,1) PRIMARY KEY,
    title VARCHAR(150),
    description TEXT, 
    url VARCHAR(200),
    id_source INT,
    FOREIGN KEY (id_source) REFERENCES Source(id_source)
);

CREATE TABLE Observation (
    id_observation INT IDENTITY(1,1) PRIMARY KEY,
    value DECIMAL(5,2),
    id_indicator INT,
    id_region INT,
    id_time INT,
    id_group INT,
    id_unit INT,
    FOREIGN KEY (id_indicator) REFERENCES Indicator(id_indicator),
    FOREIGN KEY (id_region) REFERENCES Region(id_region),
    FOREIGN KEY (id_time) REFERENCES TimePeriod(id_time),
    FOREIGN KEY (id_group) REFERENCES DemographicGroup(id_group),
    FOREIGN KEY (id_unit) REFERENCES Unit(id_unit)
);
GO

-- 4. INSERÇÃO DE DADOS (Exemplo: 2024-2025)

-- Inserção de dados nas tabelas dimensão e posteriormente na tabela Observação.
-- Foram considerados os trimestres Q1 e Q2 dos anos 2024 e 2025, para pessoas de 18 a 30 anos, do sexo masculino e feminino, que moram em Portugal.

-- Fonte
INSERT INTO Source (name, url) VALUES ('Instituto Nacional de Estatística', 'https://www.ine.pt/');

-- Indicador
INSERT INTO Indicator (name, description) VALUES ('Taxa de Desemprego', 'Percentual da população ativa desempregada');

-- Regiões
INSERT INTO Region (name, code) VALUES 
('Portugal', 'PT'), 
('Norte', 'N'), 
('Sul', 'S'), 
('Centro', 'C'), 
('Leste', 'L'), 
('Oeste', 'O');

-- Períodos de tempo (Q1 e Q2 de 2024 e 2025)
INSERT INTO TimePeriod (year, quarter) VALUES 
(2024, 1), (2024, 2),
(2025, 1), (2025, 2);

-- Grupos demográficos
INSERT INTO DemographicGroup (gender, age_range) VALUES 
('Masculino', '18-30'), 
('Feminino', '18-30');

-- Unidade
INSERT INTO Unit (name) VALUES ('Percentagem');

-- Dataset
INSERT INTO Dataset (title, description, url, id_source) 
VALUES ('Estatísticas de Desemprego', 'Taxa de desemprego por região', 'https://www.ine.pt/desemprego', 1);

-- Ano 2024: Q1 e Q2
INSERT INTO Observation (value, id_indicator, id_region, id_time, id_group, id_unit) VALUES
-- Região 1: Portugal
(7.0, 1, 1, 1, 1, 1), (7.3, 1, 1, 1, 2, 1),
(6.9, 1, 1, 2, 1, 1), (7.2, 1, 1, 2, 2, 1),
-- Região 2: Norte
(7.1, 1, 2, 1, 1, 1), (7.4, 1, 2, 1, 2, 1),
(7.0, 1, 2, 2, 1, 1), (7.3, 1, 2, 2, 2, 1),
-- Região 3: Sul
(6.8, 1, 3, 1, 1, 1), (7.1, 1, 3, 1, 2, 1),
(6.7, 1, 3, 2, 1, 1), (7.0, 1, 3, 2, 2, 1),
-- Região 4: Centro
(6.9, 1, 4, 1, 1, 1), (7.2, 1, 4, 1, 2, 1),
(6.8, 1, 4, 2, 1, 1), (7.1, 1, 4, 2, 2, 1),
-- Região 5: Leste
(7.0, 1, 5, 1, 1, 1), (7.3, 1, 5, 1, 2, 1),
(6.9, 1, 5, 2, 1, 1), (7.2, 1, 5, 2, 2, 1),
-- Região 6: Oeste
(6.7, 1, 6, 1, 1, 1), (7.0, 1, 6, 1, 2, 1),
(6.6, 1, 6, 2, 1, 1), (6.9, 1, 6, 2, 2, 1);

-- Ano 2025: Q1 e Q2
INSERT INTO Observation (value, id_indicator, id_region, id_time, id_group, id_unit) VALUES
-- Região 1: Portugal
(6.9, 1, 1, 3, 1, 1), (7.2, 1, 1, 3, 2, 1),
(6.8, 1, 1, 4, 1, 1), (7.1, 1, 1, 4, 2, 1),
-- Região 2: Norte
(7.0, 1, 2, 3, 1, 1), (7.3, 1, 2, 3, 2, 1),
(6.9, 1, 2, 4, 1, 1), (7.2, 1, 2, 4, 2, 1),
-- Região 3: Sul
(6.7, 1, 3, 3, 1, 1), (7.0, 1, 3, 3, 2, 1),
(6.6, 1, 3, 4, 1, 1), (6.9, 1, 3, 4, 2, 1),
-- Região 4: Centro
(6.8, 1, 4, 3, 1, 1), (7.1, 1, 4, 3, 2, 1),
(6.7, 1, 4, 4, 1, 1), (7.0, 1, 4, 4, 2, 1),
-- Região 5: Leste
(6.9, 1, 5, 3, 1, 1), (7.2, 1, 5, 3, 2, 1),
(6.8, 1, 5, 4, 1, 1), (7.1, 1, 5, 4, 2, 1),
-- Região 6: Oeste
(6.6, 1, 6, 3, 1, 1), (6.9, 1, 6, 3, 2, 1),
(6.5, 1, 6, 4, 1, 1), (6.8, 1, 6, 4, 2, 1);

-- 5. CONSULTAS

-- QUERY 1: Média de desemprego por região.
-- Objetivo de identificar quanto em média cada região tem de taxa de desemprego.

SELECT r.name AS regiao, AVG(o.value) AS media_desemprego
FROM Observation o
JOIN Region r ON o.id_region = r.id_region
GROUP BY r.name
ORDER BY r.name;

-- QUERY 2: Evolução temporal anual.
-- Objetivo de mostra se a taxa de desemprego evoluiu com o passar dos anos.

SELECT t.year, AVG(o.value) AS media_desemprego
FROM Observation o
JOIN TimePeriod t ON o.id_time = t.id_time
GROUP BY t.year
ORDER BY t.year;

-- QUERY 3: Distribuição por sexo.
-- Objetivo de mostrar se há diferença na taxa de desemprego entre homens e mulheres.

SELECT d.gender AS sexo, AVG(o.value) AS media_desemprego
FROM Observation o
JOIN DemographicGroup d ON o.id_group = d.id_group
GROUP BY d.gender
ORDER BY d.gender;

-- Após a implementação e execução do script SQL, concluí-se que: 
--Diferenças Regionais: A consulta por região revelou que o Norte apresentou a maior média de desemprego (7.15%), enquanto o Oeste registrou a menor (6.75%).
--Perspectiva de Género: Observou-se que a taxa de desemprego feminina (7.11%) foi superior à masculina (6.81%) no período de 2024 e 2025.
--Tendência Temporal: Entre 2024 e 2025, houve uma ligeira redução na média global de desemprego, passando de 7.01% para 6.91%.

-- Esta consulta abaixo é para alimentar o Tableau:
SELECT 
    r.name AS Regiao, 
    t.year AS Ano, 
    t.quarter AS Trimestre,
    d.gender AS Sexo,
    o.value AS Taxa_Desemprego
FROM Observation o
JOIN Region r ON o.id_region = r.id_region
JOIN TimePeriod t ON o.id_time = t.id_time
JOIN DemographicGroup d ON o.id_group = d.id_group;