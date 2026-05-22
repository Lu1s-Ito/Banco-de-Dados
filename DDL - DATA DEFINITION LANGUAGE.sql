# DDL - DATA DEFINITION LANGUAGE

#USAR O BANCO
use marcos12_aula;


#CRIAR A TABLELA CLIENTES
create table clientes(
	#Primary key
    os int auto_increment primary key,
    #Informações
	data_atendimento datetime not null,
    cpf char(11), constraint chk_cpf check(cpf regexp '^[0-9]+$'),
    nome_cliente varchar(50) not null,
    endereco_cliente varchar(50) not null,
    telefone_cliente char(11), constraint chk_telefone_cliente check(telefone_cliente regexp '^[0-9]+$'),
    #Foreign Keys
    cnpj char(14),foreign key(cnpj) references loja(cnpj),
    id_funcionarios char(15), foreign key (id_funcionarios) references funcionarios (id_funcionarios),
    Id_produtos int, foreign key (Id_produtos) references Produtos(Id_produtos)
);


# DML - DATA MANIPULATION LANGUAGE

#INSERIR DADOS DE CLIENTES
insert into clientes(data_atendimento, cpf, nome_cliente, endereco_cliente, telefone_cliente)
values ('2001-05-21', 12345678901, "marcão", "rua dos alfineiros, n°4, Little Whinging, londres", 1140004000);

insert into clientes (data_atendimento, cpf, nome_cliente, endereco_cliente, telefone_cliente)
values ('2006-08-14', 21324354657, "Reinaldo", "Rua dos repetentes, N°78, JD VIrapuru, Cotia", 01989177744);

#ATUALIZAR OS DADOS DAS TABELAS

#ATUALIZAR A COLUNA CNPJ
update clientes set cnpj = 12345678910120
where os = 1;

update clientes set cnpj = 12345678910120
where os = 2;


#ATUALIZAR A COLUNA ID_FUNCIONARIOS
update clientes set id_funcionarios = 3467
where os = 1;

update clientes set id_funcionarios = 2578
where os = 2;


#ATUALIZAR A COLUNA ID_PRODUTOS
update clientes set id_produtos = 2
where os = 1;

#DELETAR UMA COLUNA
delete from clientes where os = 4;

#SELECIONAR TABELA
select * from clientes;

select * from loja;

select * from Produtos;

select * from funcionarios;