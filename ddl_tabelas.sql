-- Database Schema para o pipeline de CNPJs dos Dados Abertos da Receita Federal
-- Necessário executar o script antes de iniciar a extração, ou adicionar ao docker-compose para executar ao iniciar

-------------------------------------------------------
-- Tabelas de Referencia
-------------------------------------------------------

create table if not exists cnaes (
    codigo varchar(7) primary key,
    descricao text,
    data_criacao timestamp default now() not null,
    data_atualizacao timestamp default now() not null
);

create table if not exists motivos (
    codigo varchar(2) primary key,
    descricao text,
    data_criacao timestamp default now() not null,
    data_atualizacao timestamp default now() not null
);

create table if not exists municipios (
    codigo varchar(7) primary key,
    descricao text,
    data_criacao timestamp default now() not null,
    data_atualizacao timestamp default now() not null
);

create table if not exists naturezas_juridicas (
    codigo varchar(4) primary key,
    descricao text,
    data_criacao timestamp default now() not null,
    data_atualizacao timestamp default now() not null
);

create table if not exists paises (
    codigo varchar(3) primary key,
    descricao text,
    data_criacao timestamp default now() not null,
    data_atualizacao timestamp default now() not null
);

create table if not exists qualificacoes_socios (
    codigo varchar(2) primary key,
    descricao text,
    data_criacao timestamp default now() not null,
    data_atualizacao timestamp default now() not null
);

-------------------------------------------------------
-- Tabelas principais
-------------------------------------------------------

create table if not exists empresas (
    cnpj_basico varchar(8) primary key,
    razao_social text,
    natureza_juridica varchar(4),
    qualificacao_responsavel varchar(2),
    capital_social double precision,
    porte varchar(2),
    ente_federativo_responsavel text,
    data_criacao timestamp default now() not null,
    data_atualizacao timestamp default now() not null
);

create table if not exists estabelecimentos (
    cnpj_basico varchar(8) not null,
    cnpj_ordem varchar(4) not null,
    cnpj_dv varchar(2) not null,
    identificador_matriz_filial integer,
    nome_fantasia text,
    situacao_cadastral varchar(2),
    data_situacao_cadastral date,
    motivo_situacao_cadastral varchar(2),
    nome_cidade_exterior text,
    pais varchar(3),
    data_inicio_atividade date,
    cnae_fiscal_principal varchar(7),
    cnae_fiscal_secundaria text,
    tipo_logradouro text,
    logradouro text,
    numero text,
    complemento text,
    bairro text,
    cep varchar(8),
    uf varchar(2),
    municipio varchar(7),
    ddd_1 varchar(4),
    telefone_1 varchar(8),
    ddd_2 varchar(4),
    telefone_2 varchar(8),
    ddd_fax varchar(4),
    fax varchar(8),
    correio_eletronico text,
    situacao_especial text,
    data_situacao_especial date,
    data_criacao timestamp default now() not null,
    data_atualizacao timestamp default now() not null,
    primary key (cnpj_basico, cnpj_ordem, cnpj_dv)
);

create table if not exists socios (
    cnpj_basico varchar(8) not null,
    identificador_de_socio varchar(1) not null,
    nome_socio text,
    cnpj_cpf_do_socio varchar(14) not null,
    qualificacao_do_socio varchar(2),
    data_entrada_sociedade date,
    pais varchar(3),
    representante_legal varchar(11),
    nome_do_representante text,
    qualificacao_do_representante_legal varchar(2),
    faixa_etaria varchar(1),
    data_criacao timestamp default now() not null,
    data_atualizacao timestamp default now() not null,
    primary key (cnpj_basico, identificador_de_socio, cnpj_cpf_do_socio)
);

create table if not exists dados_simples (
    cnpj_basico varchar(8) primary key,
    opcao_pelo_simples varchar(1),
    data_opcao_pelo_simples date,
    data_exclusao_do_simples date,
    opcao_pelo_mei varchar(1),
    data_opcao_pelo_mei date,
    data_exclusao_do_mei date,
    data_criacao timestamp default now() not null,
    data_atualizacao timestamp default now() not null
);

-------------------------------------------------------
-- Indices
-------------------------------------------------------

create index if not exists idx_estabelecimentos_uf on estabelecimentos(uf);
create index if not exists idx_estabelecimentos_municipio on estabelecimentos(municipio);
create index if not exists idx_estabelecimentos_situacao on estabelecimentos(situacao_cadastral);
create index if not exists idx_estabelecimentos_cnae on estabelecimentos(cnae_fiscal_principal);
create index if not exists idx_socios_cnpj_basico on socios(cnpj_basico);

-------------------------------------------------------
-- Tabrla de monitoramento
-------------------------------------------------------

create table if not exists processamento_arquivos (
    diretorio varchar(50) not null,
    arquivo varchar(255) not null,
    created_at timestamp default now(),
    primary key (diretorio, arquivo)
);
