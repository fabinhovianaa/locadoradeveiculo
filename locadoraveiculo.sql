create database locadora;
use locadora;
create table cliente(
id_cliente int not null auto_increment,
nome_cli varchar(100),
sexo char(1),
data_nasc date,
rg varchar(20),
cpf varchar(20),
primary key(id_cliente)
create database locadoraaa;
use locadoraaa;
create table cliente(
id_cliente int not null auto_increment,
nome_cli varchar(100),
sexo char(1),
data_nasc date,
rg varchar(20),
cpf varchar(20),
primary key(id_cliente)
);

create table endereco(
id_endereco int not null auto_increment,
cod_cliente int,
rua varchar(100),
num_casa varchar(20),
bairro varchar(100),
cidade varchar(100),
estado varchar(100),
cep varchar(50),
primary key(id_endereco)
);


create table telefone(
id_tel int not null auto_increment,
cod_cliente int,
numero_tel varchar(50),
primary key(id_tel)
);



create table veiculo(
id_veiculo int not null auto_increment,
nome_car varchar(100),
modelo varchar(100),
fabricante varchar(50),
data_fab date,
cor varchar(50),
placa varchar(15),
primary key(id_veiculo)
);

create table atendente(
id_atend int not null auto_increment,
nome_atend varchar(100),
primary key(id_atend)
);
desc atendente;

create table contrato(
id_contrato int not null auto_increment,
nome_contrato varchar(100),
cod_cliente int,
cod_aten int,
cod_carro int,
preco float,
data_aluguel date,
primary key(id_contrato)
);

create table manutencao(
id_manutencao int not null auto_increment,
servico varchar(100),
cod_carro int,
valor_reparo float,
primary key(id_manutencao)
);

desc cliente;
desc endereco;
desc telefone;
desc veiculo;
desc contrato; 
desc atendente;

ALTER TABLE endereco
ADD FOREIGN KEY (cod_cliente) REFERENCES cliente(id_cliente); 

ALTER TABLE telefone
ADD FOREIGN KEY (cod_cliente) REFERENCES cliente(id_cliente); 

ALTER TABLE contrato
ADD FOREIGN KEY (cod_cliente) REFERENCES cliente(id_cliente); 

ALTER TABLE contrato
ADD FOREIGN KEY (cod_aten) REFERENCES atendente(id_atend); 

ALTER TABLE contrato
ADD FOREIGN KEY (cod_carro) REFERENCES veiculo(id_veiculo); 

insert into cliente values
("1","Macário josé","M", "2000/12/30", "12345678-9", "123.456.789-89");

insert into cliente values
("2","Angelina Fernades","F","2005/06/10","98765432-1","456.789.123-12");

select * from cliente;

insert into endereco values
("1","1","Rua das Rosas","50","Jardim América","Paranaguá","Paraná","83209-210");

insert into endereco values
("2","2""Rua Alípio dos Santos","1001","Bockman","Paranaguá","Paraná","83209-201");

select * from endereco;

insert into telefone (cod_cliente, numero_tel) values ("1","41-98431-5520");
insert into telefone (cod_cliente, numero_tel) values ("1","41-98431-2221");
insert into telefone (cod_cliente, numero_tel) values ("2","41-98851-1011");

select * from telefone;

insert into veiculo values
 ("1","Jetta","2.0 TSI","VW","2014/12/30","reto","PGUA1234");
 
 insert into veiculo values
 ("2","Corolla","1.8","TY","1966/8/21","reto","PGUA1234");

select * from veiculo;

insert into manutencao values
(1, 'Troca de óleo e filtro', '2025-09-15', 250.00, 1, 1),
(2, 'Alinhamento e balanceamento', '2025-09-20', 180.00, 2, 2);

select * from manutencao;
create table endereco(
id_endereco int not null auto_increment,
cod_cliente int,
rua varchar(100),
num_casa varchar(20),
bairro varchar(100),
cidade varchar(100),
estado varchar(100),
cep varchar(50),
primary key(id_endereco)
);


create table telefone(
id_tel int not null auto_increment,
cod_cliente int,
numero_tel varchar(50),
primary key(id_tel)
);



create table veiculo(
id_veiculo int not null auto_increment,
nome_car varchar(100),
modelo varchar(100),
fabricante varchar(50),
data_fab date,
cor varchar(50),
placa varchar(15),
primary key(id_veiculo)
);

create table atendente(
id_atend int not null auto_increment,
nome_atend varchar(100),
primary key(id_atend)
);
desc atendente;

create table contrato(
id_contrato int not null auto_increment,
nome_contrato varchar(100),
cod_cliente int,
cod_aten int,
cod_carro int,
preco float,
data_aluguel date,
primary key(id_contrato)
);

create table manutencao(
id_manutencao int not null auto_increment,
servico varchar(100),
cod_carro int,
valor_reparo float,
primary key(id_manutencao)
);

desc cliente;
desc endereco;
desc telefone;
desc veiculo;
desc contrato; 
desc atendente;

ALTER TABLE endereco
ADD FOREIGN KEY (cod_cliente) REFERENCES cliente(id_cliente); 

ALTER TABLE telefone
ADD FOREIGN KEY (cod_cliente) REFERENCES cliente(id_cliente); 

ALTER TABLE contrato
ADD FOREIGN KEY (cod_cliente) REFERENCES cliente(id_cliente); 

ALTER TABLE contrato
ADD FOREIGN KEY (cod_aten) REFERENCES atendente(id_atend); 

ALTER TABLE contrato
ADD FOREIGN KEY (cod_carro) REFERENCES veiculo(id_veiculo); 

insert into cliente (nome_cli, sexo, data_nasc, rg, cpf) values
("Macário josé","M", "2000/12/30", "12345678-9", "123.456.789-89");

insert into cliente(nome_cli, sexo, data_nasc, rg, cpf) values
("Angelina Fernades","F","2005/06/10","98765432-1","456.789.123-12");

select * from cliente;

insert into endereco(cod_cliente, rua, num_casa, bairro, cidade, estado, cep)values
("1", "Rua das Rosas","50","Jardim América","Paranaguá","Paraná","83209-210");

insert into endereco(cod_cliente, rua, num_casa, bairro, cidade, estado, cep)values
("2", "Rua Alípio dos Santos","1001","Bockman","Paranaguá","Paraná","83209-201");

select * from endereco;

insert into telefone (cod_cliente, numero_tel) values ("1","41-98431-5520");
insert into telefone (cod_cliente, numero_tel) values ("1","41-98431-2221");
insert into telefone (cod_cliente, numero_tel) values ("2","41-98851-1011");

select * from telefone;

insert into veiculo (nome_car, modelo, fabricante, data_fab, cor, placa) values
 ("Jetta","2.0 TSI","VW","2014/12/30","reto","PGUA1234");

select * from veiculo;
