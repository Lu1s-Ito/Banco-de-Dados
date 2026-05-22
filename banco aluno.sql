use marcos12_aula;

#insert into distribuidora values('239054678128215', 'Japa sem erva');
#insert into distribuidora values('758485872931599', 'Simba');
#select * from distribuidora;

/*insert into cinema 
	values('572931599', '34795343485', 'Cinecoteca',
	'100', 'Rua da varza. n°45', 'Avenida do Jão', 'Jd Balacobaco');
*/

create table alunos_luis(
	rg char(10) primary key,
    
    nome_completo varchar(20),
    
    data_nacimento date,
    
    matricula int,
    
    endereco varchar(20),
    
    numero char(3),
    
    bairro varchar(20),
    
    cidade varchar(10),
    
    uf char(2)
);

/*
create table endereco(
	endereco varchar(20),
	numero char(3),
	bairro varchar(20),
	cidade varchar(10),
	uf char(2)
);
*/