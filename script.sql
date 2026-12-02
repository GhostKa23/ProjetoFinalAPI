IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
GO

CREATE TABLE [TB_LOCAIS] (
    [Id] int NOT NULL IDENTITY,
    [Nome] nvarchar(max) NOT NULL,
    [Endereco] nvarchar(max) NOT NULL,
    [Cidade] nvarchar(max) NOT NULL,
    [Capacidade] int NOT NULL,
    CONSTRAINT [PK_TB_LOCAIS] PRIMARY KEY ([Id])
);
GO

CREATE TABLE [TB_ORGANIZADORES] (
    [Id] int NOT NULL IDENTITY,
    [Nome] nvarchar(max) NOT NULL,
    [Email] nvarchar(max) NOT NULL,
    [Telefone] nvarchar(max) NULL,
    [Empresa] nvarchar(max) NULL,
    [DataCadastro] datetime2 NOT NULL,
    CONSTRAINT [PK_TB_ORGANIZADORES] PRIMARY KEY ([Id])
);
GO

CREATE TABLE [TB_PARTICIPANTES] (
    [Id] int NOT NULL IDENTITY,
    [Nome] nvarchar(max) NOT NULL,
    [Email] nvarchar(max) NOT NULL,
    [Telefone] nvarchar(max) NULL,
    CONSTRAINT [PK_TB_PARTICIPANTES] PRIMARY KEY ([Id])
);
GO

CREATE TABLE [TB_EVENTOS] (
    [Id] int NOT NULL IDENTITY,
    [Titulo] nvarchar(max) NOT NULL,
    [Descricao] nvarchar(max) NULL,
    [DataInicio] datetime2 NOT NULL,
    [DataFim] datetime2 NOT NULL,
    [Preco] decimal(18,2) NOT NULL,
    [CapacidadeMaxima] int NOT NULL,
    [Status] int NOT NULL,
    [DataCriacao] datetime2 NOT NULL,
    [OrganizadorId] int NOT NULL,
    [LocalId] int NOT NULL,
    CONSTRAINT [PK_TB_EVENTOS] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_TB_EVENTOS_TB_LOCAIS_LocalId] FOREIGN KEY ([LocalId]) REFERENCES [TB_LOCAIS] ([Id]) ON DELETE NO ACTION,
    CONSTRAINT [FK_TB_EVENTOS_TB_ORGANIZADORES_OrganizadorId] FOREIGN KEY ([OrganizadorId]) REFERENCES [TB_ORGANIZADORES] ([Id]) ON DELETE NO ACTION
);
GO

CREATE TABLE [TB_INSCRICOES] (
    [Id] int NOT NULL IDENTITY,
    [EventoId] int NOT NULL,
    [ParticipanteId] int NOT NULL,
    [DataInscricao] datetime2 NOT NULL,
    [Status] int NOT NULL,
    [Presente] bit NOT NULL,
    CONSTRAINT [PK_TB_INSCRICOES] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_TB_INSCRICOES_TB_EVENTOS_EventoId] FOREIGN KEY ([EventoId]) REFERENCES [TB_EVENTOS] ([Id]) ON DELETE CASCADE,
    CONSTRAINT [FK_TB_INSCRICOES_TB_PARTICIPANTES_ParticipanteId] FOREIGN KEY ([ParticipanteId]) REFERENCES [TB_PARTICIPANTES] ([Id]) ON DELETE CASCADE
);
GO

IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Capacidade', N'Cidade', N'Endereco', N'Nome') AND [object_id] = OBJECT_ID(N'[TB_LOCAIS]'))
    SET IDENTITY_INSERT [TB_LOCAIS] ON;
INSERT INTO [TB_LOCAIS] ([Id], [Capacidade], [Cidade], [Endereco], [Nome])
VALUES (1, 200, N'São Paulo', N'Rua Augusta, 1500', N'Auditório Central'),
(2, 500, N'São Paulo', N'Av. Paulista, 900', N'Parque Municipal');
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Capacidade', N'Cidade', N'Endereco', N'Nome') AND [object_id] = OBJECT_ID(N'[TB_LOCAIS]'))
    SET IDENTITY_INSERT [TB_LOCAIS] OFF;
GO

IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'DataCadastro', N'Email', N'Empresa', N'Nome', N'Telefone') AND [object_id] = OBJECT_ID(N'[TB_ORGANIZADORES]'))
    SET IDENTITY_INSERT [TB_ORGANIZADORES] ON;
INSERT INTO [TB_ORGANIZADORES] ([Id], [DataCadastro], [Email], [Empresa], [Nome], [Telefone])
VALUES (1, '2026-11-01T10:00:00.0000000Z', N'mariana@eventos.com', N'Mariana Eventos', N'Mariana Souza', N'(11) 91234-5678'),
(2, '2026-11-01T10:00:00.0000000Z', N'carlos@eventos.com', N'CL Produções', N'Carlos Lima', N'(11) 98765-4321');
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'DataCadastro', N'Email', N'Empresa', N'Nome', N'Telefone') AND [object_id] = OBJECT_ID(N'[TB_ORGANIZADORES]'))
    SET IDENTITY_INSERT [TB_ORGANIZADORES] OFF;
GO

IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Email', N'Nome', N'Telefone') AND [object_id] = OBJECT_ID(N'[TB_PARTICIPANTES]'))
    SET IDENTITY_INSERT [TB_PARTICIPANTES] ON;
INSERT INTO [TB_PARTICIPANTES] ([Id], [Email], [Nome], [Telefone])
VALUES (1, N'ana@email.com', N'Ana Paula', N'(11) 90000-0001'),
(2, N'bruno@email.com', N'Bruno Reis', N'(11) 90000-0002'),
(3, N'carla@email.com', N'Carla Dias', N'(11) 90000-0003'),
(4, N'diego@email.com', N'Diego Melo', N'(11) 90000-0004');
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Email', N'Nome', N'Telefone') AND [object_id] = OBJECT_ID(N'[TB_PARTICIPANTES]'))
    SET IDENTITY_INSERT [TB_PARTICIPANTES] OFF;
GO

IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CapacidadeMaxima', N'DataCriacao', N'DataFim', N'DataInicio', N'Descricao', N'LocalId', N'OrganizadorId', N'Preco', N'Status', N'Titulo') AND [object_id] = OBJECT_ID(N'[TB_EVENTOS]'))
    SET IDENTITY_INSERT [TB_EVENTOS] ON;
INSERT INTO [TB_EVENTOS] ([Id], [CapacidadeMaxima], [DataCriacao], [DataFim], [DataInicio], [Descricao], [LocalId], [OrganizadorId], [Preco], [Status], [Titulo])
VALUES (1, 150, '2026-11-01T10:00:00.0000000Z', '2027-03-15T22:00:00.0000000Z', '2027-03-15T19:00:00.0000000Z', N'Palestras e oficinas de programação.', 1, 1, 50.0, 2, N'Workshop de Tecnologia'),
(2, 300, '2026-11-01T10:00:00.0000000Z', '2027-04-20T18:00:00.0000000Z', '2027-04-20T09:00:00.0000000Z', N'Estandes, networking e mentorias.', 2, 1, 0.0, 2, N'Feira de Empreendedorismo'),
(3, 400, '2026-11-01T10:00:00.0000000Z', '2027-05-30T23:00:00.0000000Z', '2027-05-30T16:00:00.0000000Z', N'Shows ao ar livre com bandas locais.', 2, 2, 80.0, 1, N'Festival de Música');
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CapacidadeMaxima', N'DataCriacao', N'DataFim', N'DataInicio', N'Descricao', N'LocalId', N'OrganizadorId', N'Preco', N'Status', N'Titulo') AND [object_id] = OBJECT_ID(N'[TB_EVENTOS]'))
    SET IDENTITY_INSERT [TB_EVENTOS] OFF;
GO

IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'DataInscricao', N'EventoId', N'ParticipanteId', N'Presente', N'Status') AND [object_id] = OBJECT_ID(N'[TB_INSCRICOES]'))
    SET IDENTITY_INSERT [TB_INSCRICOES] ON;
INSERT INTO [TB_INSCRICOES] ([Id], [DataInscricao], [EventoId], [ParticipanteId], [Presente], [Status])
VALUES (1, '2026-11-01T10:00:00.0000000Z', 1, 1, CAST(0 AS bit), 1),
(2, '2026-11-01T10:00:00.0000000Z', 1, 2, CAST(0 AS bit), 1),
(3, '2026-11-01T10:00:00.0000000Z', 2, 3, CAST(0 AS bit), 1),
(4, '2026-11-01T10:00:00.0000000Z', 2, 1, CAST(0 AS bit), 1);
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'DataInscricao', N'EventoId', N'ParticipanteId', N'Presente', N'Status') AND [object_id] = OBJECT_ID(N'[TB_INSCRICOES]'))
    SET IDENTITY_INSERT [TB_INSCRICOES] OFF;
GO

CREATE INDEX [IX_TB_EVENTOS_LocalId] ON [TB_EVENTOS] ([LocalId]);
GO

CREATE INDEX [IX_TB_EVENTOS_OrganizadorId] ON [TB_EVENTOS] ([OrganizadorId]);
GO

CREATE UNIQUE INDEX [IX_TB_INSCRICOES_EventoId_ParticipanteId] ON [TB_INSCRICOES] ([EventoId], [ParticipanteId]);
GO

CREATE INDEX [IX_TB_INSCRICOES_ParticipanteId] ON [TB_INSCRICOES] ([ParticipanteId]);
GO

INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20261202225713_itinialcreate', N'8.0.11');
GO

COMMIT;
GO

