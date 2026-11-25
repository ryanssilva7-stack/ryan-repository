create database if not exists Senai;
use Senai;

create table Curso (
idCurso int primary key auto_increment,
nomec varchar(100) not null,
professor_id int,
foreign key (professor_id) references Professor(idProfessor)
);

create table Professor(
idProfessor int primary key auto_increment,
nomep varchar(100) not null,
email varchar(45) not null,
cpf varchar(45) not null unique,
endereco varchar(45) not null,
numero int not null,
complemento varchar(45),
cidade varchar(45) not null,
estado varchar(45) not null);

create table Aluno(
idAluno int primary key auto_increment,
nomea varchar(100) not null,
email varchar(45) not null,
cpf varchar(45) not null unique,
endereco varchar(45) not null,
numero int not null,
complemento varchar(45),
cidade varchar(45) not null,
estado varchar(45) not null);

create table CursoAluno(
aluno_id int,
curso_id int,
foreign key (aluno_id) references Aluno(idAluno),
foreign key (curso_id) references Curso(idCurso)
);

alter table Professor
modify cpf varchar(45) not null unique;

alter table Professor
drop column complemento;

alter table Aluno
add column datanascimento date not null;

insert into Aluno(nomea,email,cpf,endereco,numero,complemento,cidade,estado,datanascimento)
values('Samuel', 'Samuel@gmail.com', '11111111111', 'sapucaiaba', 12, 'E', 'Salvador', 'BA', '2007-05-06'),
('Alice', 'Alice@gmail.com', '22222222222', 'Morça', 28, '', 'Simões Filho', 'BA', '2004-06-22'),
('Lucas', 'Lucas@gmail.com', '33333333333', 'Piranga', 44, 'F', 'Castelo Branco', 'BA', '2000-12-14');

insert into Professor(nomep,email,cpf,endereco,numero,cidade,estado)
values('Joshua', 'joshua@gmail.com', '44444444444', 'lenga', 22, 'Goias', 'Rio de Janeiro'),
('Miguel', 'miguel@gmail.com', '55555555555', 'Sunga', 17, 'Noronha', 'Maranhão'),
('João', 'joão@gmail.com', '6666666666', 'XUxu', 11, 'Honga', 'Filipa');

insert into Curso(nomec,professor_id)
values('DS', 1),
('Administração', 2);

insert into CursoAluno(aluno_id, curso_id)
values(8, 1),
(7,2);

select * from Aluno;


delete from Aluno 
where idAluno = 8;

update Curso
set nomec = 'botânica'
where idCurso = 2;

update Aluno
set nomea = 'Zé da vida',
cpf = '119999'
where idAluno = 7;

describe Curso;



