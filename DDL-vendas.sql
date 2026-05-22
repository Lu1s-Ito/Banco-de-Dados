#DDL- DATA DEFINETION LEANGUAGE


#CRIAR O BANCO DE DADOS DE VENDAS
create database vendas;

	#DERRUBA O BANCO
	drop database vendas;


#USAR O BANCO DE DADOS DE VENDAS
use vendas;


#CRIAR AS TABELAS PARA O BANCO DE DADOS DE VENDAS

	#DERRUBA AS TABELA  

		#DERRUBA A TABELA ENDERECO
		drop table endereco; 

		#DERRUBA A TABELA DE PEDIDOS
		drop table pedidos;

#CRIAR A TABELA DE PRODUTOS
create table produtos(
	cod_produtos int unsigned
    auto_increment primary key,

    nome_produto varchar(100) not null,
    desc_produtos varchar(100) not null,
    unid_medida char(2) not null,
    estoque_atual int default 0,
    estoque_min int default 0,
    estoque_max int default 0,
    valor_produto decimal(10,2) not null
);

#CRIAR A TABELA DE ENDERECO
create table endereco(
    cep int(9) not null primary key,

	id_endereco int(10)not null,
    logradouro varchar(30) not null,
    bairro varchar(50) not null,
    cidade varchar(50) not null,
    estado char(2) not null
);

#CRIAR A TABELA DE CLIENTES
create table clientes(
	cod_cliente int unsigned
    auto_increment primary key,
    
    nome_cliente varchar(50) not null,
    cpf int(11) default 0,
    data_nasc date,
    cep int(9) not null,
    numero char(3) not null,
    complemento varchar(20) not null,
    constraint foreign key fk_cep
    (cep) references endereco
    (cep)
);

#CRIAR A TABELA DE PEDIDOS
create table pedidos(
	cod_pedidos int unsigned
    auto_increment primary key,
    
    data_pedido date,
    data_entrega date,
    cod_cliente int unsigned
    not null,
    
    constraint foreign key fk_clientes
    (cod_cliente) references clientes
    (cod_cliente)
);

#CRIAR A TABELA DE ITENS DOS PEDIDOS
create table items_pedidos(
	qtde int unsigned not null,
	fk_cod_produtos int unsigned not null,
    fk_cod_pedidos int unsigned not null,
    valor_produto decimal(10,2) not null,
    
    constraint i_fk_cod_produtos
    foreign key (fk_cod_produtos)
    references produtos(cod_produtos),
    
	constraint i_fk_cod_pedidos
    foreign key (fk_cod_pedidos)
    references pedidos(cod_pedidos)
);