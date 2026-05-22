#DDL DATA DEFINETION LEAANGUAGE

drop database oficina_mecanica;

#CRIAR BANCO
create database oficina_mecanica;

#USAR O BANCO
use oficina_mecanica;

#CRIAR A TABELA OFICINA
create table oficina(
	cnpj char(11) primary key,
    nome_oficina varchar(50),
	telefone_oficina char(10),
    endereco varchar(50)
);

#CRIAR A TABELA CLIENTES
create table clientes(
	codigo_produto int primary key,
	nome_cliente varchar(50),
    telefone_residencial char(10),
    telefone_ppessoal char(10),
    residencia_cliente varchar(50),
    cnpj_fk char(11),
    foreign key (cnpj_fk) 
    references oficina(cnpj)
);

#CRIAR A TABELA VEICULOS
create table veiculos(
	codigo_veiculos int primary key,
    placa char(7),
    descricao_veiculo varchar(50),
	codigo_produto_fk int,
    foreign key (codigo_produto_fk) 
    references clientes(codigo_produto)
);

#CRIAR A TABELA MECANICO(A)
create table mecanico_a(
	codigo_mec int primary key,
    nome_mec varchar(50),
    residencia_mac varchar(50),
    especialidade varchar(30),
    codigo_veiculos_fk int,
    foreign key (codigo_veiculos_fk) 
    references veiculos(codigo_veiculos)
);

#CRIAR A TABELA ORDEM DE SERVIÇO
create table os(
	numero_os int primary key,
    data_emissao char(8),
    data_conclusao char(8),
    valor decimal (12,2)
);

#CRIAR A TABELA DE ESPECIALIZACAO PEÇAS
create table peca(
	codigo_peca int primary key,
    numero_os_fk int,
    id_pecas_fk int,
    foreign key (codigo_peca)
    references os(numero_os),
    foreign key (id_pecas_fk)
    references pecas(id_pecas)
);

#CRIAR A TABELA DE ESPECIALIZAÇÃO MAO DE OBRA
create table mao_obras(
	codigo_mo int primary key,
	numero_os_fk int,
    codigo_mo_fk int,
    codigo_m_o_fk int,
    foreign key (codigo_mo)
    references os(numero_os),
    foreign key (codigo_m_o_fk)
    references mao_obra(codigo_m_o)
);

#CRIAR TABELA MAO_OBRA
create table mao_obra(
	codigo_m_o int primary key,
    relatorio varchar(30),
    codigo_mec_fk int,
    foreign key (codigo_mec_fk)
    references mecanico_a(codigo_mec)
);

#CRIAR A TABELA PECAS
create table pecas(
	id_pecas int primary key,
    valor_pecas decimal (12,2),
    descricao_pecas varchar(20),
    cnpj_fk char(11),
    foreign key (cnpj_fk)
    references oficina(cnpj)
);

drop table equipe_mec;

#CRIAR A TABELA EQUIPE_MECANICA
create table equipe_mec(
	numero_equipe int primary key,
    especializacao varchar(10),
    cnpj_fk char(11),
    codigo_mec_fk int,
    numero_os_fk int,
    foreign key (cnpj_fk)
    references oficina(cnpj),
    foreign key (codigo_mec_fk)
    references mecanico_a(codigo_mec),
    foreign key (numero_os_fk)
    references os(numero_os)
);

#CRIAR A TABELA SERVICO
create table servico(
	codigo_servico int primary key,
    valor_servico decimal(12,2),
    descricao_servico varchar(25),
    numero_os_fk int,
    foreign key (numero_os_fk)
    references os(numero_os)
);

#DML DATA MODIFICATION LENGUAGE

#INSERIR DADOS A TABELA OFICINA
insert into oficina (cnpj, nome_oficina,
 telefone_oficina, endereco)
values (12345678910, 'Chave de Fenda', 
0123456789, 'Rua do seu Zé, Jardim cabaço');

#INSERIR OS DADOS NA TABELA CLIENTES
insert into clientes (codigo_produto,nome_cliente,
    telefone_residencial,telefone_ppessoal,
    residencia_cliente,cnpj_fk)
values (01, 'Ana Terra', '1140028922', '1191234567', 
'Rua Augusta, 1500, SP', '12345678901'),
(02, 'Bruno Mars', '2125551234', '2198888777', 
'Av. Copacabana, 20, RJ', '12345678901'),
(03, 'Carla Diaz', '3132224444', '3197777666', 
'Rua da Bahia, 300, MG', '22334455667'),
(04, 'Diego Ivo', '1932321010', '1996666555', 
'Rua Culto à Ciência, 5, SP', '12345678901'),
(05, 'Elena Roer', '4130302020', '4195555444', 
'Rua XV de Novembro, 10, PR', '22334455667');

#SELECIONAR A TABELA OFICINA
select * from oficina;

#SELECIONAR A TABELA CLIENTES
select * from clientes;