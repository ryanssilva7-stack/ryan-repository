-- Banco de Hoje
create database if not exists empresa2025;
use empresa2025;

create table clientes (
idclientes int primary key auto_increment,
nome varchar(100) not null,
cidade varchar(100) not null
);

create table produtos (
idprodutos int primary key auto_increment,
nome varchar(100) not null,
estoque int default 10,
preco float not null
);

create table pedidos (
idpedidos int primary key auto_increment,
id_cliente int,
id_produto int,
quantidade int,
valortotal float,
datapedido datetime default current_timestamp(),
foreign key (id_cliente) references clientes(idclientes),
foreign key (id_produto) references produtos(idprodutos)
);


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

-- Left Join
select clientes.nome, clientes.cidade, pedidos.idpedidos, pedidos.quantidade, pedidos.valortotal
from clientes
left join pedidos on clientes.idclientes = pedidos.id_cliente;

-- Right Join
select  produtos.nome, produtos.preco, pedidos.idpedidos, pedidos.quantidade
from pedidos
right join produtos on pedidos.id_produto = produtos.idprodutos;

-- Trigger
delimiter //
create trigger atualizar_estoque
after insert on pedidos
for each row
begin
update produtos
set estoque = estoque- new.quantidade
where idprodutos = new.id_produto;
end //

insert into pedidos
(id_cliente, id_produto,quantidade,valortotal)
values (1,2,3,7500);

select * from produtos;

delimiter //
create procedure listar_clientes()
begin
select * from clientes;
end //

call listar_clientes()

delimiter //
create procedure pedidos_cliente1(in codigo int)
begin
select
clientes.nome as cliente,
produtos.nome as produto,
pedidos.quantidade,
pedidos.valortotal
from pedidos
inner join clientes on pedidos.id_cliente = clientes.idclientes
inner join produtos
on pedidos.id_produto = produtos.idprodutos
where clientes.idclientes = codigo;
end //

call pedidos_cliente1(1);


-- view
create view visualizar_pedidos as
select pedidos.idpedidos, clientes.nome as cliente,
produtos.nome as produto, pedidos.quantidade,
pedidos.datapedido
from pedidos inner join clientes
on pedidos.id_cliente = clientes.idclientes
inner join produtos
on pedidos.id_produto = produtos.idprodutos;

select * from visualizar_pedidos;

-- Para ver cliente especifico
select * from visualizar_pedidos
where cliente = 'Edieno';