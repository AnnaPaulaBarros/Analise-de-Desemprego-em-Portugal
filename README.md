Análise de Desemprego em Portugal: SQL + Tableau (Dados INE)

Este repositório contém um projeto de análise de dados focado nos indicadores de desemprego em Portugal entre 2024 e 2025. O projeto abrange desde a modelagem de dados relacional (SQL) até a visualização interativa (tableau), utilizando dados inspirados no Instituto Nacional de Estatística (INE).

- Objetivo
Demonstrar a aplicação de competências em Engenharia e análise de dados, focando em:

Modelagem de banco de dados relacional e normalização.

Extração de insights através de queries (SQL Server).

Comunicação visual de dados sociais para tomada de decisão.

Tecnologias Utilizadas
Banco de Dados: SQL Server (SSMS)

Visualização: Tableau Public

Linguagem: SQL (T-SQL)

Estrutura do Projeto
script_ine.sql: Contém toda a lógica de criação do banco de dados, tabelas (source, region, indicator, observation, etc.), inserção de dados e queries analíticas.

dataset_ine.csv: Dados extraídos para alimentação do dashboard.

Insights Extraídos
Após a execução do script e análise visual, as seguintes conclusões foram validadas:

Diferenças Regionais: A região Norte apresentou a maior média de desemprego (7.15%), enquanto o Oeste registrou a menor (6.75%).

Perspectiva de Gênero: A taxa de desemprego feminina (7.11%) mostrou-se superior à masculina (6.81%).

Tendência Temporal: Houve uma ligeira redução na média global de desemprego, passando de 7.01% em 2024 para 6.91% em 2025.

Metodologia SQL
O banco de dados foi estruturado seguindo os princípios de normalização para evitar redundância:

Tabela de Fatos: Observation (armazena os valores numéricos).

Tabelas de Dimensão: Region, timePeriod, demographicGroup, indicator, entre outras.