#DDL DATA DEFINETION LENGUAGE

#REFAZ O BANCO
drop database rastreador_felino;

#CRIAR O BANCO RASTREADOR FELINO
create database rastreador_felino;

#USAR O BANCO
use rastreador_felino;

#CRIAR A TABELA DE DISPOSITIVOS
create table dispositivos(
	id_dispositivo int auto_increment primary key,
    nome_amiguinho varchar(10),
    data_ativacao datetime,
    utima_ativacao datetime
);

#CRIAR A TABELA DE LOGS
create table logs_localizacao(
	cod_logs int primary key,
    periodo datetime,
	id_dispositivo_fk int auto_increment,
    cod_logs_fk int,
    foreign key(id_dispositivo_fk)
    references dispositivos(id_dispositivo),
    foreign key(cod_logs_fk)
    references logs_localizacao(cod_logs)
);

#CRIAR O ATRIBUTO MUTIVALORADO
create table localizacao(
	latitude int,
    longitude int,
    cod_logs_fk int,
    foreign key(cod_logs_fk)
    references logs_localizacao(cod_logs)
);

