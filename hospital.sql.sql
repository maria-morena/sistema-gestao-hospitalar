CREATE TABLE especialidade (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT
);

CREATE TABLE medico (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    crm VARCHAR(30) NOT NULL UNIQUE,
    fk_id_especialidade INTEGER NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100),
    FOREIGN KEY (fk_id_especialidade) REFERENCES especialidade(id)
);

CREATE TABLE paciente (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    data_nascimento DATE,
    sexo CHAR(1),
    telefone VARCHAR(20),
    endereco VARCHAR(250)
);

CREATE TABLE consulta_agendamento (
    id SERIAL PRIMARY KEY,
    fk_id_paciente INTEGER NOT NULL,
    fk_id_medico INTEGER NOT NULL,
    data_hora TIMESTAMP NOT NULL,
    situacao VARCHAR(30) DEFAULT 'agendada',
    observacoes TEXT,
    FOREIGN KEY (fk_id_paciente) REFERENCES paciente(id),
    FOREIGN KEY (fk_id_medico) REFERENCES medico(id)
);

CREATE TABLE consulta_atendimento (
    id SERIAL PRIMARY KEY,
    fk_id_agendamento INTEGER,
    fk_id_paciente INTEGER NOT NULL,
    fk_id_medico INTEGER NOT NULL,
    data_hora_atendimento TIMESTAMP NOT NULL,
    diagnostico TEXT,
    conduta TEXT,
    receita_medica TEXT,
    FOREIGN KEY (fk_id_agendamento) REFERENCES consulta_agendamento(id),
    FOREIGN KEY (fk_id_paciente) REFERENCES paciente(id),
    FOREIGN KEY (fk_id_medico) REFERENCES medico(id)
);


CREATE TABLE exame_solicitacao (
    id SERIAL PRIMARY KEY,
    fk_id_paciente INTEGER NOT NULL,
    fk_id_medico INTEGER NOT NULL,
    tipo_exame VARCHAR(100) NOT NULL,
    data_solicitacao TIMESTAMP NOT NULL DEFAULT NOW(),
    resultado TEXT,
    status VARCHAR(30) DEFAULT 'solicitado',
    FOREIGN KEY (fk_id_paciente) REFERENCES paciente(id),
    FOREIGN KEY (fk_id_medico) REFERENCES medico(id)
);


CREATE TABLE internacao (
    id SERIAL PRIMARY KEY,
    fk_id_paciente INTEGER NOT NULL,
    data_internacao TIMESTAMP NOT NULL,
    data_alta TIMESTAMP,
    motivo TEXT,
    leito VARCHAR(20),
    FOREIGN KEY (fk_id_paciente) REFERENCES paciente(id)
);

CREATE TABLE usuario_sistema (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    senha_hash VARCHAR(255) NOT NULL,
    perfil VARCHAR(30) NOT NULL
);

CREATE TABLE faturamento (
    id SERIAL PRIMARY KEY,
    fk_id_paciente INTEGER NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    referencia_id INTEGER,      
    valor NUMERIC(12,2) NOT NULL,
    data_emissao TIMESTAMP NOT NULL DEFAULT NOW(),
    pago BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (fk_id_paciente) REFERENCES paciente(id)
);

CREATE TABLE auditoria_logs (
    id SERIAL PRIMARY KEY,
    tabela_nome VARCHAR(100),
    tipo_operacao VARCHAR(10),
    data_operacao TIMESTAMP NOT NULL DEFAULT NOW(),
    usuario VARCHAR(100),
    detalhes TEXT
);

INSERT INTO especialidade (nome, descricao) VALUES
('Cardiologia', 'Especialidade do coração'),
('Pediatria', 'Atendimento infantil'),
('Dermatologia', 'Tratamento da pele'),
('Ortopedia', 'Sistema locomotor'),
('Ginecologia', 'Saúde da mulher'),
('Neurologia', 'Sistema nervoso'),
('Oftalmologia', 'Saúde dos olhos'),
('Endocrinologia', 'Hormônios e metabolismo'),
('Psiquiatria', 'Saúde mental'),
('Urologia', 'Sistema urinário');

INSERT INTO especialidade (nome) VALUES ('Clinico Geral');

INSERT INTO medico (nome, crm, fk_id_especialidade, telefone, email) VALUES
('Dr. Carlos Mendes', 'CRM12345', 1, '11988880001', 'carlos@hospital.com'),
('Dra. Ana Ribeiro', 'CRM23456', 2, '11988880002', 'ana@hospital.com'),
('Dr. Paulo Santos', 'CRM34567', 3, '11988880003', 'paulo@hospital.com'),
('Dra. Juliana Costa', 'CRM45678', 4, '11988880004', 'juliana@hospital.com'),
('Dr. Ricardo Lopes', 'CRM56789', 5, '11988880005', 'ricardo@hospital.com'),
('Dra. Beatriz Almeida', 'CRM67890', 6, '11988880006', 'beatriz@hospital.com'),
('Dr. Fernando Lima', 'CRM78901', 7, '11988880007', 'fernando@hospital.com'),
('Dra. Larissa Martins', 'CRM89012', 8, '11988880008', 'larissa@hospital.com'),
('Dr. Henrique Oliveira', 'CRM90123', 9, '11988880009', 'henrique@hospital.com'),
('Dra. Sofia Pereira', 'CRM01234', 10, '11988880010', 'sofia@hospital.com');


INSERT INTO medico (nome, crm, fk_id_especialidade)
SELECT
    'Medico ' || i,
    'CRM' || i,
    1
FROM generate_series(1, 20) AS i;

INSERT INTO paciente (nome, data_nascimento, sexo, telefone, endereco) VALUES
('João Silva', '1990-05-12', 'M', '11990001001', 'Rua A, 123'),
('Maria Oliveira', '1985-10-03', 'F', '11990001002', 'Rua B, 456'),
('Carlos Pereira', '1978-03-22', 'M', '11990001003', 'Rua C, 789'),
('Ana Souza', '2000-07-15', 'F', '11990001004', 'Rua D, 210'),
('Pedro Gomes', '1995-01-30', 'M', '11990001005', 'Rua E, 321'),
('Julia Costa', '2001-09-11', 'F', '11990001006', 'Rua F, 654'),
('Marcos Lima', '1988-12-20', 'M', '11990001007', 'Rua G, 987'),
('Laura Santos', '1993-04-08', 'F', '11990001008', 'Rua H, 741'),
('Ricardo Alves', '1975-06-18', 'M', '11990001009', 'Rua I, 852'),
('Beatriz Dias', '1999-02-27', 'F', '11990001010', 'Rua J, 963');

INSERT INTO paciente (nome, data_nascimento, sexo, telefone, endereco)
SELECT
    'Paciente ' || i,
    '1990-01-01',
    'F',
    '61999990000',
    'Endereço Teste'
FROM generate_series(1, 3000) AS i;

INSERT INTO consulta_agendamento (fk_id_paciente, fk_id_medico, data_hora, situacao, observacoes) VALUES
(1, 1, '2025-01-10 09:00', 'agendada', 'Consulta inicial'),
(2, 2, '2025-01-10 10:00', 'agendada', ''),
(3, 3, '2025-01-11 11:00', 'agendada', 'Revisão'),
(4, 4, '2025-01-11 14:00', 'agendada', ''),
(5, 5, '2025-01-12 09:30', 'agendada', ''),
(6, 6, '2025-01-12 11:15', 'agendada', 'Paciente novo'),
(7, 7, '2025-01-13 08:45', 'agendada', ''),
(8, 8, '2025-01-13 13:30', 'agendada', ''),
(9, 9, '2025-01-14 15:00', 'agendada', ''),
(10, 10, '2025-01-14 16:00', 'agendada', 'Retorno');

INSERT INTO consulta_agendamento (fk_id_paciente, fk_id_medico, data_hora)
SELECT
    (RANDOM() * 3000)::int + 1,
    (RANDOM() * 10)::int + 1,
    NOW() + (RANDOM() * interval '30 days')
FROM generate_series(1, 3000);


INSERT INTO consulta_atendimento (fk_id_agendamento, fk_id_paciente, fk_id_medico, data_hora_atendimento, diagnostico, conduta, receita_medica) VALUES
(1, 1, 1, '2025-01-10 09:10', 'Hipertensão', 'Monitorar pressão', 'Losartana 50mg'),
(2, 2, 2, '2025-01-10 10:10', 'Gripe', 'Hidratação', 'Antigripal'),
(3, 3, 3, '2025-01-11 11:10', 'Alergia', 'Evitar alérgenos', 'Antialérgico'),
(4, 4, 4, '2025-01-11 14:10', 'Dor no ombro', 'Fisioterapia', 'Analgésico'),
(5, 5, 5, '2025-01-12 09:40', 'Exame anual', 'Check-up geral', ''),
(6, 6, 6, '2025-01-12 11:20', 'Enxaqueca', 'Repouso', 'Analgésico'),
(7, 7, 7, '2025-01-13 08:55', 'Miopia', 'Ajuste de óculos', ''),
(8, 8, 8, '2025-01-13 13:40', 'Diabetes', 'Controle glicêmico', 'Metformina'),
(9, 9, 9, '2025-01-14 15:10', 'Ansiedade', 'Psicoterapia', ''),
(10, 10, 10, '2025-01-14 16:10', 'Infecção urinária', 'Antibiótico', 'Nitrofurantoína');

INSERT INTO exame_solicitacao (fk_id_paciente, fk_id_medico, tipo_exame, resultado, status) VALUES
(1, 1, 'Eletrocardiograma', 'Normal', 'concluído'),
(2, 2, 'Hemograma', 'Dentro da normalidade', 'concluído'),
(3, 3, 'Teste alérgico', 'Alergia a pólen', 'concluído'),
(4, 4, 'Raio X do ombro', 'Pequena inflamação', 'concluído'),
(5, 5, 'Ultrassom pélvico', 'Normal', 'concluído'),
(6, 6, 'Ressonância craniana', 'Sem anomalias', 'concluído'),
(7, 7, 'Exame de vista', 'Miopia leve', 'concluído'),
(8, 8, 'Exame de tireoide', 'TSH elevado', 'concluído'),
(9, 9, 'Avaliação psicológica', 'Estresse leve', 'concluído'),
(10, 10, 'Urina tipo 1', 'Infecção detectada', 'concluído');

INSERT INTO internacao (fk_id_paciente, data_internacao, data_alta, motivo, leito) VALUES
(1, '2025-01-05 08:00', '2025-01-07 10:00', 'Cirurgia cardíaca', 'A01'),
(2, '2025-01-08 14:00', '2025-01-10 09:00', 'Infecção', 'B02'),
(3, '2025-01-09 10:00', '2025-01-11 12:00', 'Crise alérgica', 'C03'),
(4, '2025-01-10 09:00', NULL, 'Fratura', 'D04'),
(5, '2025-01-11 15:00', NULL, 'Cirurgia ginecológica', 'E05'),
(6, '2025-01-12 08:00', '2025-01-15 13:00', 'Enxaqueca intensa', 'F06'),
(7, '2025-01-12 16:00', NULL, 'Cirurgia ocular', 'G07'),
(8, '2025-01-13 07:30', NULL, 'Crise glicêmica', 'H08'),
(9, '2025-01-14 18:00', NULL, 'Surto ansioso', 'I09'),
(10, '2025-01-15 09:00', NULL, 'Infecção urinária grave', 'J10');

INSERT INTO faturamento (fk_id_paciente, tipo, referencia_id, valor, pago) VALUES
(1, 'consulta', 1, 150.00, TRUE),
(2, 'consulta', 2, 150.00, FALSE),
(3, 'exame', 1, 80.00, TRUE),
(4, 'consulta', 4, 200.00, TRUE),
(5, 'internacao', 1, 1200.00, FALSE),
(6, 'exame', 6, 90.00, TRUE),
(7, 'consulta', 7, 150.00, FALSE),
(8, 'exame', 8, 110.00, TRUE),
(9, 'internacao', 3, 1800.00, TRUE),
(10, 'consulta', 10, 150.00, FALSE);

INSERT INTO auditoria_logs (tabela_nome, tipo_operacao, usuario, detalhes) VALUES
('paciente', 'INSERT', 'admin', 'Cadastro de novo paciente João Silva'),
('consulta_agendamento', 'UPDATE', 'secretaria', 'Situação atualizada para: atendida'),
('medico', 'INSERT', 'admin', 'Inclusão do médico Dr. Paulo Santos'),
('faturamento', 'INSERT', 'financeiro', 'Gerado faturamento de R$150,00, paciente 1'),
('internacao', 'UPDATE', 'enfermagem', 'Atualizada alta do paciente 4'),
('exame_solicitacao', 'INSERT', 'medico', 'Solicitado exame de sangue para paciente 5'),
('consulta_atendimento', 'INSERT', 'medico', 'Atendimento finalizado com diagnóstico: enxaqueca'),
('usuario_sistema', 'UPDATE', 'admin', 'Alteração de senha do usuário secretaria'),
('faturamento', 'UPDATE', 'financeiro', 'Pagamento registrado para fatura 5'),
('paciente', 'DELETE', 'admin', 'Exclusão de paciente duplicado');

--Índices
CREATE INDEX idx_paciente_nome
ON paciente (nome);

SELECT * FROM paciente WHERE nome = 'Maria Oliveira';

CREATE INDEX idx_consulta_agendamento_medico_data
ON consulta_agendamento (fk_id_medico, data_hora);

ANALYZE consulta_agendamento;

SELECT *
FROM consulta_agendamento
WHERE fk_id_medico = 5
  AND data_hora > NOW() - interval '10 days';

CREATE UNIQUE INDEX idx_usuario_username
ON usuario_sistema (username);


SELECT * FROM usuario_sistema WHERE username = 'Maria Oliveira';

--Consultas, select, join, having, group by, agregação, subconsulta, relatorio 

SELECT id, nome, sexo, data_nascimento
FROM paciente
LIMIT 10;

SELECT
    ca.id,
    p.nome AS paciente,
    m.nome AS medico,
    ca.data_hora,
    ca.situacao
FROM consulta_agendamento ca
JOIN paciente p ON ca.fk_id_paciente = p.id
JOIN medico m   ON ca.fk_id_medico   = m.id
ORDER BY ca.data_hora;-

--Group by 
SELECT m.nome,
   COUNT(ca.id) AS total_consultas
FROM medico m
LEFT JOIN consulta_agendamento ca ON ca.fk_id_medico = m.id
GROUP BY m.nome;

--Having 
SELECT m.nome,
   COUNT(ca.id) AS total
FROM medico m
JOIN consulta_agendamento ca ON ca.fk_id_medico = m.id
GROUP BY m.id
HAVING COUNT(ca.id) > 50

--Agregação
SELECT p.nome,
(SELECT MAX(ca.data_hora)
FROM consulta_agendamento ca
WHERE ca.fk_id_paciente = p.id)
FROM paciente p;

--subconsulta
SELECT p.nome,
       (
         SELECT MAX(ca.data_hora)
         FROM consulta_agendamento ca
         WHERE ca.fk_id_paciente = p.id
       ) AS ultima_consulta
FROM paciente p
ORDER BY ultima_consulta DESC NULLS LAST;

--Relatório
SELECT p.nome
FROM paciente p
LEFT JOIN consulta_atendimento c
       ON c.fk_id_paciente = p.id
WHERE c.id IS NULL
LIMIT 50;

--VIEWS

CREATE OR REPLACE VIEW v_pacientes_basico AS
SELECT
    id,
    nome,
    sexo,
    data_nascimento,
    telefone,
endereco
FROM paciente;

CREATE OR REPLACE VIEW v_total_consultas_por_medico
(medico, total_consultas) AS
SELECT
    m.nome,
    COUNT(ca.id)
FROM medico AS m
LEFT JOIN consulta_agendamento AS ca
       ON m.id = ca.fk_id_medico
GROUP BY m.nome;

CREATE OR REPLACE VIEW v_ultima_consulta_paciente
(nome_paciente, ultima_consulta) AS
SELECT
    p.nome,
    (
        SELECT MAX(ca.data_hora)
        FROM consulta_agendamento AS ca
        WHERE ca.fk_id_paciente = p.id
    ) AS ultima_consulta
FROM paciente AS p;

CREATE MATERIALIZED VIEW mv_pacientes_exames_concluidos
(nome_paciente, tipo_exame, medico_responsavel) AS
SELECT
    p.nome,
    e.tipo_exame,
    m.nome
FROM paciente AS p
JOIN exame_solicitacao AS e
     ON p.id = e.fk_id_paciente
JOIN medico AS m
     ON e.fk_id_medico = m.id
WHERE e.status = 'concluído';

--TRIGGERS E FUNÇOES 

CREATE OR REPLACE FUNCTION fn_auditar_paciente()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        INSERT INTO auditoria_logs (tabela_nome, tipo_operacao, usuario, detalhes)
        VALUES (
            'paciente', 
            'INSERT', 
            CURRENT_USER,
            'Novo registro: ' || NEW::text
        );
        RETURN NEW;

    ELSIF TG_OP = 'UPDATE' THEN
        INSERT INTO auditoria_logs (tabela_nome, tipo_operacao, usuario, detalhes)
        VALUES (
            'paciente', 
            'UPDATE', 
            CURRENT_USER,
            'Antes: ' || OLD::text || ' / Depois: ' || NEW::text
        );
        RETURN NEW;

    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO auditoria_logs (tabela_nome, tipo_operacao, usuario, detalhes)
        VALUES (
            'paciente', 
            'DELETE', 
            CURRENT_USER,
            'Registro removido: ' || OLD::text
        );
        RETURN OLD;
    END IF;

    RETURN NULL;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER trg_auditoria_paciente
AFTER INSERT OR UPDATE OR DELETE
ON paciente
FOR EACH ROW
EXECUTE FUNCTION fn_auditar_paciente();


CREATE OR REPLACE FUNCTION fn_validar_agendamento()
RETURNS TRIGGER AS $$
DECLARE
    conflito INTEGER;
BEGIN
    SELECT COUNT(*) INTO conflito
    FROM consulta_agendamento
    WHERE fk_id_medico = NEW.fk_id_medico
      AND data_hora = NEW.data_hora
      AND id <> COALESCE(NEW.id, -1);

    IF conflito > 0 THEN
        RAISE EXCEPTION 'Conflito de agenda: o médico já possui consulta neste horário.';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_validar_agendamento
BEFORE INSERT OR UPDATE
ON consulta_agendamento
FOR EACH ROW
EXECUTE FUNCTION fn_validar_agendamento();


CREATE OR REPLACE FUNCTION fn_validar_faturamento()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.valor < 0 THEN
        RAISE EXCEPTION 'Valor de faturamento não pode ser negativo.';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_validar_faturamento
BEFORE INSERT OR UPDATE
ON faturamento
FOR EACH ROW
EXECUTE FUNCTION fn_validar_faturamento();

--Consulta VIEWS

SELECT * FROM v_pacientes_basico LIMIT 10;

SELECT * FROM v_total_consultas_por_medico;

SELECT * FROM v_ultima_consulta_paciente LIMIT 10;

SELECT * FROM mv_pacientes_exames_concluidos LIMIT 10;

--Consultas TRIGGERS E FUNCCITIONS 
--Teste auditoria 
INSERT INTO paciente (nome, data_nascimento, telefone)
VALUES ('João Silva', '1990-05-10', '11988887777');

SELECT * FROM auditoria_logs;

UPDATE paciente
SET telefone = '11999998888'
WHERE id = 1;

SELECT * FROM auditoria_logs ORDER BY id DESC LIMIT 1;


DELETE FROM consulta_atendimento
WHERE fk_id_agendamento IN (
    SELECT id FROM consulta_agendamento WHERE fk_id_paciente = 1
);

DELETE FROM consulta_agendamento WHERE fk_id_paciente = 1;

DELETE FROM exame_solicitacao
WHERE fk_id_paciente = 1;

DELETE FROM internacao
WHERE fk_id_paciente = 1;

DELETE FROM faturamento
WHERE fk_id_paciente = 1;

DELETE FROM paciente WHERE id = 1;

SELECT * FROM auditoria_logs ORDER BY id DESC LIMIT 1;

--Teste agendamento colidiu  

INSERT INTO consulta_agendamento (fk_id_paciente, fk_id_medico, data_hora)
VALUES (2, 1, '2025-01-01 10:00');

INSERT INTO consulta_agendamento (fk_id_paciente, fk_id_medico, data_hora)
VALUES (3, 1, '2025-01-01 10:00');

--Teste faturamento 

INSERT INTO faturamento (fk_id_paciente, tipo, referencia_id, valor)
VALUES (4, 'consulta', 10, 150.00);

INSERT INTO faturamento (fk_id_paciente, tipo, referencia_id, valor)
VALUES (4, 'exame', 11, -50);

--Função calcula total gasto por paciente
CREATE OR REPLACE FUNCTION fn_total_gasto_paciente(p_id_paciente INT)
RETURNS NUMERIC AS $$
DECLARE
    total NUMERIC := 0;
BEGIN
    SELECT COALESCE(SUM(valor), 0)
    INTO total
    FROM faturamento
    WHERE fk_id_paciente = p_id_paciente;

    RETURN total;
END;
$$ LANGUAGE plpgsql;

SELECT fn_total_gasto_paciente(5);

--2função para calcular idade paciente
CREATE OR REPLACE FUNCTION fn_calcular_idade(p_data_nascimento DATE)
RETURNS INTEGER AS $$
DECLARE
    idade INTEGER;
BEGIN
    IF p_data_nascimento IS NULL THEN
        RETURN NULL;
    END IF;

    idade := DATE_PART('year', AGE(NOW(), p_data_nascimento));

    RETURN idade;
END;
$$ LANGUAGE plpgsql;

--3função para criar um agendamento automaticamente com validação
CREATE OR REPLACE FUNCTION fn_criar_agendamento(
    p_id_paciente INT,
    p_id_medico INT,
    p_data TIMESTAMP
)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
DECLARE
    conflito INT;
    mensagem TEXT;
BEGIN
    -- Verifica conflito
    SELECT COUNT(*) INTO conflito
    FROM consulta_agendamento
    WHERE fk_id_medico = p_id_medico
      AND data_hora = p_data;
    IF conflito > 0 THEN
        RETURN 'Erro: horário já ocupado para este médico.';
    END IF;
    -- Insere agendamento
    INSERT INTO consulta_agendamento (fk_id_paciente, fk_id_medico, data_hora)
    VALUES (p_id_paciente, p_id_medico, p_data);
    RETURN 'Agendamento criado com sucesso!';
END;
$$;

--Testes função
SELECT fn_calcular_idade('1990-05-12');

SELECT fn_total_gasto_paciente(5);

SELECT fn_criar_agendamento(6, 3, '2025-02-01 09:00');

--Controle de acesso
CREATE USER admin_sistema WITH PASSWORD '123456';

CREATE USER secretaria_clinica WITH PASSWORD '123456';

CREATE USER auditor_financeiro WITH PASSWORD '123456';

-- O adiministrador vai criar/remover usuários, manter o banco e acesso total
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_sistema;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_sistema;

-- A secretaria vai cadastrar pacientes, marcar consultas e atualizar dados
GRANT SELECT, INSERT, UPDATE ON paciente, consulta_agendamento, consulta_atendimento
TO secretaria_clinica;-- tabelas que serão utilizadas pela secretaria
GRANT SELECT ON medico, especialidade, exame_solicitacao, internacao,
             faturamento, auditoria_logs, usuario_sistema
TO secretaria_clinica;-- apenas select nas outras tabelas
REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM secretaria_clinica; -- não pode excluir nada

--O auditor vai consultar faturamento e verificar inconsistências
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_financeiro;
REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public FROM auditor_financeiro; -- apenas select em tudo, não pode excluir, alterar e excluir

--Ajuste de Propriedade das Tabelas
ALTER TABLE paciente OWNER TO postgres;
ALTER TABLE consulta_agendamento OWNER TO postgres;
ALTER TABLE consulta_atendimento OWNER TO postgres;
ALTER TABLE medico OWNER TO postgres;
ALTER TABLE especialidade OWNER TO postgres;
ALTER TABLE exame_solicitacao OWNER TO postgres;
ALTER TABLE internacao OWNER TO postgres;
ALTER TABLE faturamento OWNER TO postgres;
ALTER TABLE auditoria_logs OWNER TO postgres;
ALTER TABLE usuario_sistema OWNER TO postgres;

--Função Auditar 
CREATE OR REPLACE FUNCTION fn_auditar_paciente()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
    INSERT INTO auditoria_logs (tabela_nome, tipo_operacao, usuario, detalhes)
    VALUES (
        'paciente',
        TG_OP,
        CURRENT_USER,
        'Novo registro: ' || COALESCE(NEW::text, OLD::text)
    );

    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    ELSE
        RETURN NEW;
    END IF;
END;
$$;



ALTER FUNCTION fn_auditar_paciente() OWNER TO postgres;
