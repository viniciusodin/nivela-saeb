-- ============================================================
-- Expande a tabela Alunos para o cadastro completo do frontend
-- ============================================================
USE NivelaSAEB;
GO

ALTER TABLE Alunos ADD
    escola NVARCHAR(150) NULL,
    cidade NVARCHAR(100) NULL,
    estado CHAR(2) NULL,
    responsavel_nome NVARCHAR(150) NULL,
    responsavel_cpf CHAR(11) NULL,   -- CPF do responsável, não da criança
    responsavel_email NVARCHAR(150) NULL,
    consentimento_lgpd BIT NOT NULL DEFAULT 0,
    consentimento_data DATETIME NULL;
GO

PRINT 'Tabela Alunos expandida para cadastro completo.';
