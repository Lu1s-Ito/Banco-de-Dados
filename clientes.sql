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