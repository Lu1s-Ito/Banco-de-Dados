# DML - DATA MANIPULATION LANGUAGE


#INSERIR DADOS DE CLIENTES
insert into clientes(cpf, nome_cliente, endereco_cliente, telefone_cliente)
values (12345678901, "marcão", "rua dos alfineiros, n°4, Little Whinging, londres", 1140004000);

insert into clientes (cpf, nome_cliente, endereco_cliente, telefone_cliente)
values (21324354657, "Reinaldo", "Rua dos repetentes, N°78, JD VIrapuru, Cotia", 01989177744);


#ATUALIZAR OS DADOS DAS TABELAS

#ATUALIZAR A COLUNA CNPJ
update clientes set cnpj = 12345678910120
where os = 1;

update clientes set cnpj = 12345678910120
where os = 2;

#atualizar vendas id_funcionarios
update vendas set id_funcionarios = 4729
where os = 1;

#ATUALIZAR A COLUNA ID_FUNCIONARIOS
update clientes set id_funcionarios = 3467
where os = 1;

update clientes set id_funcionarios = 2578
where os = 2;

#ATUALIZAR A ######## ENDERECO_CLIENTE
update clientes set endereco_cliente = "Rua dos repetentes, N°78, JD Irapuru, Cotia"
where cpf = '21324354657';

update clientes set endereco_cliente = "rua dos alfineiros, n°4, Little Whinging, Londres"
where cpf = '12345678901';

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

select * from vendas;