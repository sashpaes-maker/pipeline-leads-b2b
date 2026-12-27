-- Entrega 3: reconciliação entre eventos, CRM e planilha.
-- Testada em SQLite. Usa só funções que também existem no PostgreSQL. Para rodar sem instalar nada: python rodar_sql.py

CREATE TABLE eventos (id TEXT PRIMARY KEY, canal TEXT, email TEXT, dominio TEXT, utm_source TEXT, utm_campaign TEXT, horario TEXT);
CREATE TABLE crm (lead_id TEXT PRIMARY KEY, email TEXT, funil TEXT, estagio TEXT, origem TEXT);
CREATE TABLE planilha (linha INTEGER PRIMARY KEY, dominio TEXT, funil TEXT, situacao TEXT);
-- Premissa: "Reunião agendada" (CRM) equivale a "Reunião" (planilha). A ordem define o estágio mais avançado.
CREATE TABLE mapa_estagio (valor TEXT PRIMARY KEY, equivale TEXT, ordem INTEGER);

INSERT INTO eventos VALUES
  ('E01', 'LP', 'ana@alfaexemplo.com.br', 'alfaexemplo.com.br', 'google', 'b2b_busca', '09:00'),
  ('E02', 'Meta', 'bruno@betaexemplo.com.br', 'betaexemplo.com.br', 'facebook', NULL, '09:02'),
  ('E03', 'WhatsApp', NULL, 'alfaexemplo.com.br', NULL, NULL, '09:05'),
  ('E04', 'App', 'carla@gamaexemplo.com.br', 'gamaexemplo.com.br', NULL, NULL, '09:07'),
  ('E05', 'LP', 'bruno@betaexemplo.com.br', 'betaexemplo.com.br', 'facebook', 'meta_b2b', '09:10'),
  ('E06', 'Meta', 'diego@deltaexemplo.com.br', 'deltaexemplo.com.br', 'facebook', 'meta_b2b', '09:12'),
  ('E07', 'LP', 'elisa@exemploimob.com.br', 'exemploimob.com.br', 'google', 'imob_busca', '09:15'),
  ('E08', 'WhatsApp', 'elisa@exemploimob.com.br', 'exemploimob.com.br', NULL, NULL, '09:16'),
  ('E09', 'App', 'fabio@zetaexemplo.com.br', 'zetaexemplo.com.br', 'linkedin', NULL, '09:20'),
  ('E10', 'Meta', 'gisele@etaexemplo.com.br', 'etaexemplo.com.br', NULL, 'meta_b2b', '09:22'),
  ('E11', 'LP', 'hugo@thetaexemplo.com.br', 'thetaexemplo.com.br', 'google', 'b2b_busca', '09:25'),
  ('E12', 'LP', 'ANA@alfaexemplo.com.br', 'alfaexemplo.com.br', 'google', 'b2b_busca', '09:27'),
  ('E13', 'WhatsApp', 'ivone@exemploimob2.com.br', 'exemploimob2.com.br', NULL, NULL, '09:30'),
  ('E14', 'Meta', 'joao@kappaexemplo.com.br', 'kappaexemplo.com.br', 'facebook', 'meta_b2b', '09:33'),
  ('E15', 'App', NULL, 'zetaexemplo.com.br', NULL, NULL, '09:35'),
  ('E16', 'LP', 'laura@lambdaexemplo.com.br', 'lambdaexemplo.com.br', 'google', NULL, '09:40'),
  ('E17', 'Meta', 'marcos@muexemplo.com.br', 'muexemplo.com.br', 'facebook', 'meta_b2b', '09:42'),
  ('E18', 'WhatsApp', 'nina@nuexemplo.com.br', 'nuexemplo.com.br', NULL, NULL, '09:45'),
  ('E19', 'LP', 'joao@kappaexemplo.com.br', 'kappaexemplo.com.br', 'google', 'b2b_busca', '09:50'),
  ('E20', 'App', 'otavio@omiexemplo.com.br', 'omiexemplo.com.br', NULL, NULL, '09:55');
INSERT INTO crm VALUES
  ('C01', 'ana@alfaexemplo.com.br', 'Key Accounts', 'Reunião agendada', 'google'),
  ('C02', 'bruno@betaexemplo.com.br', 'Key Accounts', 'Novo', 'facebook'),
  ('C03', 'diego@deltaexemplo.com.br', 'Key Accounts', 'Novo', NULL),
  ('C04', 'elisa@exemploimob.com.br', 'Pipe Imobiliária', 'Qualificado', 'google'),
  ('C05', 'elisa@exemploimob.com.br', 'Pipe Imobiliária', 'Novo', 'whatsapp'),
  ('C06', 'fabio@zetaexemplo.com.br', 'Key Accounts', 'Novo', 'linkedin'),
  ('C07', 'gisele@etaexemplo.com.br', 'Key Accounts', 'Novo', NULL),
  ('C08', 'ivone@exemploimob2.com.br', 'Pipe Imobiliária', 'Novo', 'whatsapp'),
  ('C09', 'joao@kappaexemplo.com.br', 'Key Accounts', 'Novo', 'facebook'),
  ('C10', 'marcos@muexemplo.com.br', 'Key Accounts', 'Descartado', 'facebook');
INSERT INTO planilha VALUES
  (1, 'alfaexemplo.com.br', 'Key Accounts', 'Reunião'),
  (2, 'betaexemplo.com.br', 'Key Accounts', 'Em contato'),
  (3, 'gamaexemplo.com.br', 'Key Accounts', 'Sem retorno'),
  (4, 'deltaexemplo.com.br', 'Key Accounts', 'Sem retorno'),
  (5, 'exemploimob.com.br', 'Pipe Imobiliária', 'Reunião'),
  (6, 'exemploimob.com.br', 'Pipe Imobiliária', 'Em contato'),
  (7, 'zetaexemplo.com.br', 'Key Accounts', 'Em contato'),
  (8, 'etaexemplo.com.br', 'Key Accounts', 'Sem retorno'),
  (9, 'thetaexemplo.com.br', 'Key Accounts', 'Sem retorno'),
  (10, 'exemploimob2.com.br', 'Pipe Imobiliária', 'Em contato'),
  (11, 'kappaexemplo.com.br', 'Key Accounts', 'Em contato'),
  (12, 'lambdaexemplo.com.br', 'Key Accounts', 'Sem retorno'),
  (13, 'muexemplo.com.br', 'Key Accounts', 'Descartado');
INSERT INTO mapa_estagio VALUES
  ('Novo', 'Novo', 1),
  ('Sem retorno', 'Sem retorno', 2),
  ('Em contato', 'Em contato', 3),
  ('Qualificado', 'Qualificado', 4),
  ('Reunião', 'Reunião', 5),
  ('Reunião agendada', 'Reunião', 5),
  ('Descartado', 'Descartado', 6);

-- Um registro por empresa, com o que cada fonte sabe sobre ela.
CREATE VIEW reconciliacao AS
WITH crm_dominio AS (
  -- rtrim remove do fim tudo o que pode existir em um domínio e para no "@"; o que foi removido é o domínio.
  SELECT c.*, substr(lower(trim(c.email)),
                     length(rtrim(lower(trim(c.email)), 'abcdefghijklmnopqrstuvwxyz0123456789.-')) + 1) AS dominio
  FROM crm c
),
empresas AS (            -- as três fontes entram, para achar também quem falta nos eventos
  SELECT dominio FROM eventos UNION SELECT dominio FROM crm_dominio UNION SELECT dominio FROM planilha
),
ev AS (SELECT dominio, COUNT(*) AS n FROM eventos GROUP BY dominio),
cr AS (SELECT d.dominio, COUNT(*) AS n, MAX(m.ordem) AS ordem
       FROM crm_dominio d LEFT JOIN mapa_estagio m ON m.valor = d.estagio GROUP BY d.dominio),
pl AS (SELECT p.dominio, COUNT(*) AS n, MAX(m.ordem) AS ordem
       FROM planilha p LEFT JOIN mapa_estagio m ON m.valor = p.situacao GROUP BY p.dominio),
junto AS (
  SELECT e.dominio AS empresa,
         COALESCE(ev.n, 0) AS eventos, COALESCE(cr.n, 0) AS linhas_crm, COALESCE(pl.n, 0) AS linhas_planilha,
         (SELECT MIN(equivale) FROM mapa_estagio WHERE ordem = cr.ordem) AS estagio_crm,
         (SELECT MIN(equivale) FROM mapa_estagio WHERE ordem = pl.ordem) AS situacao_planilha
  FROM empresas e
  LEFT JOIN ev ON ev.dominio = e.dominio
  LEFT JOIN cr ON cr.dominio = e.dominio
  LEFT JOIN pl ON pl.dominio = e.dominio
)
SELECT junto.*,
       CASE WHEN eventos = 0 THEN 'Sem evento de origem'
            WHEN linhas_crm = 0 AND linhas_planilha = 0 THEN 'Falta no CRM e na planilha'
            WHEN linhas_crm = 0 THEN 'Falta no CRM'
            WHEN linhas_planilha = 0 THEN 'Falta na planilha'
            WHEN estagio_crm IS NULL OR situacao_planilha IS NULL THEN 'Estágio desconhecido'
            WHEN linhas_crm > 1 AND estagio_crm <> situacao_planilha THEN 'Duplicado no CRM e estágio diverge'
            WHEN linhas_crm > 1 THEN 'Duplicado no CRM'
            WHEN estagio_crm <> situacao_planilha THEN 'Estágio diverge'
            ELSE 'Confere' END AS diagnostico
FROM junto;

-- @consulta 1: situação de cada empresa
SELECT * FROM reconciliacao ORDER BY empresa;

-- @consulta 2: resumo, com os 30% do enunciado como métrica oficial
WITH marcados AS (
  SELECT id, email,
         ROW_NUMBER() OVER (PARTITION BY lower(trim(email)) ORDER BY horario, id) AS vez_email,
         ROW_NUMBER() OVER (PARTITION BY dominio ORDER BY horario, id) AS vez_dominio
  FROM eventos
),
t AS (
  SELECT (SELECT COUNT(*) FROM eventos) AS eventos,
         (SELECT COUNT(*) FROM crm) AS crm,
         (SELECT COUNT(*) FROM planilha) AS planilha,
         (SELECT COUNT(*) FROM marcados WHERE email IS NOT NULL AND vez_email > 1) AS dup_certos,
         (SELECT COUNT(*) FROM marcados WHERE email IS NULL AND vez_dominio > 1) AS dup_provaveis,
         COUNT(*) AS empresas,
         SUM(CASE WHEN linhas_crm = 0 THEN 1 ELSE 0 END) AS fora_crm,
         SUM(CASE WHEN linhas_planilha = 0 THEN 1 ELSE 0 END) AS fora_planilha,
         SUM(CASE WHEN diagnostico LIKE '%diverge' THEN 1 ELSE 0 END) AS divergem,
         SUM(CASE WHEN diagnostico = 'Confere' THEN 1 ELSE 0 END) AS conferem
  FROM reconciliacao
)
SELECT 1 AS n, 'OFICIAL: divergência de linhas, planilha x CRM (%)' AS indicador, CAST(ROUND(100.0 * (planilha - crm) / crm) AS INTEGER) AS valor FROM t
UNION ALL SELECT 2, 'Eventos recebidos', eventos FROM t
UNION ALL SELECT 3, 'Empresas reais', empresas FROM t
UNION ALL SELECT 4, 'Eventos duplicados certos (mesmo email)', dup_certos FROM t
UNION ALL SELECT 5, 'Eventos duplicados prováveis (só domínio)', dup_provaveis FROM t
UNION ALL SELECT 6, 'Empresas ausentes no CRM', fora_crm FROM t
UNION ALL SELECT 7, 'Empresas ausentes na planilha', fora_planilha FROM t
UNION ALL SELECT 8, 'Empresas com estágio divergente', divergem FROM t
UNION ALL SELECT 9, 'Empresas que conferem por completo', conferem FROM t
UNION ALL SELECT 10, 'Diagnóstico: empresas ausentes no CRM (%)', CAST(ROUND(100.0 * fora_crm / empresas) AS INTEGER) FROM t
UNION ALL SELECT 11, 'Diagnóstico: empresas com algum problema (%)', CAST(ROUND(100.0 * (empresas - conferem) / empresas) AS INTEGER) FROM t
UNION ALL SELECT 12, 'Eventos com UTM incompleta (origem ou campanha vazia)', (SELECT COUNT(*) FROM eventos WHERE utm_source IS NULL OR utm_campaign IS NULL) FROM t
ORDER BY n;

-- RESULTADO ESPERADO
--
-- 1: situação de cada empresa
-- empresa | eventos | linhas_crm | linhas_planilha | estagio_crm | situacao_planilha | diagnostico
-- alfaexemplo.com.br | 3 | 1 | 1 | Reunião | Reunião | Confere
-- betaexemplo.com.br | 2 | 1 | 1 | Novo | Em contato | Estágio diverge
-- deltaexemplo.com.br | 1 | 1 | 1 | Novo | Sem retorno | Estágio diverge
-- etaexemplo.com.br | 1 | 1 | 1 | Novo | Sem retorno | Estágio diverge
-- exemploimob.com.br | 2 | 2 | 2 | Qualificado | Reunião | Duplicado no CRM e estágio diverge
-- exemploimob2.com.br | 1 | 1 | 1 | Novo | Em contato | Estágio diverge
-- gamaexemplo.com.br | 1 | 0 | 1 | (vazio) | Sem retorno | Falta no CRM
-- kappaexemplo.com.br | 2 | 1 | 1 | Novo | Em contato | Estágio diverge
-- lambdaexemplo.com.br | 1 | 0 | 1 | (vazio) | Sem retorno | Falta no CRM
-- muexemplo.com.br | 1 | 1 | 1 | Descartado | Descartado | Confere
-- nuexemplo.com.br | 1 | 0 | 0 | (vazio) | (vazio) | Falta no CRM e na planilha
-- omiexemplo.com.br | 1 | 0 | 0 | (vazio) | (vazio) | Falta no CRM e na planilha
-- thetaexemplo.com.br | 1 | 0 | 1 | (vazio) | Sem retorno | Falta no CRM
-- zetaexemplo.com.br | 2 | 1 | 1 | Novo | Em contato | Estágio diverge
--
-- 2: resumo, com os 30% do enunciado como métrica oficial
-- n | indicador | valor
-- 1 | OFICIAL: divergência de linhas, planilha x CRM (%) | 30
-- 2 | Eventos recebidos | 20
-- 3 | Empresas reais | 14
-- 4 | Eventos duplicados certos (mesmo email) | 4
-- 5 | Eventos duplicados prováveis (só domínio) | 2
-- 6 | Empresas ausentes no CRM | 5
-- 7 | Empresas ausentes na planilha | 2
-- 8 | Empresas com estágio divergente | 7
-- 9 | Empresas que conferem por completo | 2
-- 10 | Diagnóstico: empresas ausentes no CRM (%) | 36
-- 11 | Diagnóstico: empresas com algum problema (%) | 86
-- 12 | Eventos com UTM incompleta (origem ou campanha vazia) | 11
