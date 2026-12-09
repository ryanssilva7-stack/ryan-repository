create database if not exists empresa2025;
use empresa2025;

create table clientes(
idclientes int primary key auto_increment,
nome varchar(100) not null,
cidade varchar(100) not null
);

create table produtos(
idprodutos int primary key auto_increment,
nome varchar(100) not null,
estoque int default 10,
preco float not null
);

create table pedidos(
idpedidos int primary key auto_increment,
id_cliente int,
id_produto int,
quantidade int,
valortotal float,
datapedido datetime default current_timestamp(),
foreign key (id_cliente) references clientes(idclientes),
foreign key (id_produto) references produtos(idprodutos)
);

-- Criando usuário
create user 'usuario_leitura'@'localhost'
identified by '1234';

create user 'vendedor'@'localhost'
identified by '4321';

create user 'Admin_empresa'@'localhost'
identified by '1248';

-- Permissão para o usuário ler
grant select on empresa2025.*
to 'usuario_leitura'@'localhost';

-- Só o vendedor pode inserir ou atualizar pedidos
grant insert, update on empresa2025.pedidos
to 'vendedor'@'localhost';

-- Permite total acesso ao banco de dados
grant all privileges on empresa2025.*
to 'Admin_empresa'@'localhost';		

-- Permite acesso a uma coluna especifica
create user 'usuario'@'localhost'
identified by '24816';

 grant select (nome,cidade) on empresa2025.clientes
 to 'usuario'@'localhost';

-- Remove permissão de inserir do vendedor na tabela pedidos
revoke insert on empresa2025.pedidos
from 'vendedor'@'localhost';

-- Remove todos os privilégios do ADM
revoke all privileges on empesa2025.*
from 'Admin_empresa'@'localhost';

-- Remove privilégios de leitura
revoke select on empresa2025.*
from 'usuario_leitura'@'localhost';

-- Remove a permissão de leitura do atributo (cidade) do usuario
-- na tabela cliente
revoke select (cidade) on empresa2025.*
from 'usuario'@'localhost';

show grants for 'Admin_empresa'@'localhost';

show tables;

insert into clientes (nome,cidade) 
values ('Edieno','Salvador'),
('Malu', 'Rio de Janeiro'),
('Diane','São Paulo');

select * from clientes;

insert into produtos (nome,preco)
values ('Mouse',12);

insert into produtos (nome,estoque,preco)
values 
('computador',50,2500),
('power banck',16,50);

select * from produtos;

insert into pedidos (id_cliente,id_produto,quantidade,valortotal)
values 
(1,1,2,24),
(2,3,1,50);