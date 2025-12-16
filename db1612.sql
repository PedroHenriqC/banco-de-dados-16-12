create database DB1612;
use DB1612;

create table campus(
codCampus int not null auto_increment,
nomeCampus varchar(45),
endereco varchar(45),
telefone varchar (45),

constraint pkcodCampus primary key (codCampus));

create table departamento(
codDepartamento int not null auto_increment,
nomeDepartamento varchar(45),
codCampus int,

constraint pkcodDepartamento primary key(codDepartamento),
constraint fkcodCampus foreign key (codCampus) references campus(codCampus));


create table sala(
codSala int not null auto_increment,
numeroSala int,
tipoSala varchar(45),
capacidade varchar(45),
codCampus int,

constraint pkcodSala primary key (codSala),
constraint fkcodCampus_sala foreign key (codCampus) references campus(codCampus));



create table professor (
codProfessor int not null auto_increment,
nomeProfessor varchar(45),
email varchar (45),
dataCadastro date ,
codDepartamento int,

constraint pkcodProfessor primary key (codProfessor),
constraint fkcodDepartamento foreign key (codDepartamento) references departamento(codDepartamento));



create table aluno (
codAluno int not null auto_increment,
matricula varchar(45) unique,
nomeAluno varchar (45),
dataNascimento date,
codCampus int,

constraint pkcodAluno primary key (codAluno),
constraint fkcodCampus_aluno foreign key (codCampus) references campus(codCampus));


create table cargo (
codCargo int not null auto_increment,
nomeCargo varchar(45),
descricaoCargo varchar(45),

constraint pkcodCargo primary key (codCargo));


create table funcionario (
codFuncionario int not null auto_increment,
nomeFuncionario varchar(45),
email varchar(45),
dataContratacao date,
codCampus int,
codCargo int,

constraint pkcodFuncionario primary key (codFuncionario),
constraint fkcodCampus_funcionario foreign key (codCampus) references campus(codCampus),
constraint fkcodCargo_funcionario foreign key (codCargo) references cargo(codCargo));


create table curso (
codCurso int not null auto_increment ,
nomeCurso varchar(45),
cargaHoraria varchar(45),
codDepartamento int,

constraint pkcodCurso primary key (codCurso),
constraint fkcodDepartamento_curso foreign key (codDepartamento) references departamento(codDepartamento));


create table disciplina (
codDisciplina int not null auto_increment,
nomeDisciplina varchar(45),
cargaHoraria int,
codCurso int ,

constraint pkcodDisciplina primary key (codDisciplina),
constraint fkcodCurso_disciplina foreign key (codCurso) references curso (codCurso));



create table turma (
codTurma int not null auto_increment,
semestre varchar(45),
ano date,
codDisciplina int,
codProfessor int,
codSala int,

constraint pkcodTurma primary key (codTurma),
constraint fkcodDisciplina_turma foreign key(codDisciplina) references disciplina (codDisciplina),
constraint fkcodProfessor_turma foreign key (codProfessor) references professor (codProfessor),
constraint fkcodSala_turma foreign key (codSala) references sala (codSala));


create table matricula (
codMatricula int not null auto_increment,
codAluno int,
codTurma int,
dataMatricula date,
statusMatricula varchar(45),

constraint pkcodMatricula primary key(codMatricula),
constraint fkcodAluno_matricula foreign key (codAluno) references aluno (codAluno),
constraint fkcodTurma_matricula foreign key (codTurma) references turma (codTurma));


create table historicoNota (
codHistoricoNota int not null auto_increment ,
codMatricula int,
nota decimal(10,2),
frequencia decimal(10,2),
situacao varchar(45),

constraint pkcodHistoricoNota primary key (codHistoricoNota),
constraint fkcodMatricula_historicoNota foreign key (codMatricula) references matricula(codMatricula));

show tables;
alter table curso modify cargaHoraria int;

alter table sala modify capacidade int;

alter table turma modify ano int;

alter table turma modify semestre int;


INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (1, 'Campus Centro', 'Av. Central, 100', '3299838-4567');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (2, 'Campus Norte', 'Rua A, 150', '3299123-4567');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (3, 'Campus Sul', 'Rua B, 200', '3299765-4321');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (4, 'Campus Leste', 'Av. das Flores, 300', '3299234-5678');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (5, 'Campus Oeste', 'Rua E, 250', '3299678-1234');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (6, 'Campus Industrial', 'Av. Industrial, 500', '3299876-2345');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (7, 'Campus Tecnologico', 'Rua G, 400', '3299222-1111');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (8, 'Campus Saude', 'Rua H, 600', '3299988-9999');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (9, 'Campus Humanas', 'Rua J, 700', '3299444-5555');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (10, 'Campus Exatas', 'Rua K, 800', '3299666-7777');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (11, 'Campus Central II', 'Av. Central, 150', '3299911-2233');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (12, 'Campus Norte II', 'Rua A, 170', '3299123-9876');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (13, 'Campus Sul II', 'Rua B, 220', '3299765-9988');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (14, 'Campus Leste II', 'Av. das Flores, 350', '3299234-7766');
INSERT INTO campus (codCampus, nomeCampus, endereco, telefone) VALUES (15, 'Campus Oeste II', 'Rua E, 300', '3299678-8888');



INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (1, 'Informatica', 5);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (2, 'Engenharia', 12);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (3, 'Administracao', 1);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (4, 'Direito', 9);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (5, 'Saude', 3);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (6, 'Educacao', 14);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (7, 'Arquitetura', 7);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (8, 'Matematica', 2);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (9, 'Historia', 11);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (10, 'Fisica', 6);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (11, 'Quimica', 15);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (12, 'Biologia', 4);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (13, 'Economia', 8);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (14, 'Contabilidade', 10);
INSERT INTO departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (15, 'Letras', 13);



INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (1, 101, 'Laboratorio', '30', 5);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (2, 202, 'Sala Teorica', '40', 9);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (3, 303, 'Auditorio', '120', 1);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (4, 104, 'Laboratorio', '25', 11);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (5, 205, 'Sala Teorica', '35', 2);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (6, 306, 'Sala Teorica', '45', 14);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (7, 107, 'Laboratorio', '20', 4);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (8, 208, 'Auditorio', '150', 6);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (9, 309, 'Sala Teorica', '50', 12);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (10, 110, 'Laboratorio', '28', 3);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (11, 211, 'Sala Teorica', '38', 7);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (12, 312, 'Auditorio', '180', 15);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (13, 113, 'Laboratorio', '22', 8);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (14, 214, 'Sala Teorica', '42', 10);
INSERT INTO sala (codSala, numeroSala, tipoSala, capacidade, codCampus) VALUES (15, 315, 'Laboratorio', '26', 13);



INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (1, 'Ana Silva', 'ana@uni.com', '2023-01-10', 5);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (2, 'Carlos Lima', 'carlos@uni.com', '2022-03-15', 9);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (3, 'Marcos Souza', 'marcos@uni.com', '2021-06-20', 1);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (4, 'Juliana Rocha', 'juliana@uni.com', '2020-08-05', 12);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (5, 'Paulo Mendes', 'paulo@uni.com', '2019-02-18', 3);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (6, 'Renata Alves', 'renata@uni.com', '2024-04-01', 14);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (7, 'Lucas Pires', 'lucas@uni.com', '2023-11-11', 6);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (8, 'Fernanda Costa', 'fernanda@uni.com', '2022-09-09', 10);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (9, 'Ricardo Nunes', 'ricardo@uni.com', '2021-07-07', 2);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (10, 'Patricia Melo', 'patricia@uni.com', '2020-12-12', 15);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (11, 'Bruno Teixeira', 'bruno@uni.com', '2019-10-10', 4);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (12, 'Camila Rios', 'camila@uni.com', '2024-02-02', 8);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (13, 'Eduardo Faria', 'eduardo@uni.com', '2023-05-05', 11);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (14, 'Sandra Lopes', 'sandra@uni.com', '2022-06-06', 7);
INSERT INTO professor (codProfessor, nomeProfessor, email, dataCadastro, codDepartamento) VALUES (15, 'Diego Martins', 'diego@uni.com', '2021-01-01', 13);








INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (1, '2023001', 'Joao Silva', '2002-05-10', 6);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (2, '2023002', 'Maria Santos', '2001-03-22', 11);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (3, '2023003', 'Pedro Lima', '2003-07-18', 1);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (4, '2023004', 'Ana Costa', '2000-09-30', 9);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (5, '2023005', 'Lucas Rocha', '2002-12-12', 3);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (6, '2023006', 'Juliana Alves', '2001-01-25', 14);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (7, '2023007', 'Rafael Pires', '2003-04-08', 2);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (8, '2023008', 'Fernanda Nunes', '2002-06-14', 10);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (9, '2023009', 'Bruno Teixeira', '2001-11-19', 5);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (10, '2023010', 'Patricia Melo', '2000-08-02', 13);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (11, '2023011', 'Diego Martins', '2003-02-27', 4);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (12, '2023012', 'Camila Rios', '2002-10-06', 15);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (13, '2023013', 'Eduardo Faria', '2001-05-15', 8);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (14, '2023014', 'Sandra Lopes', '2000-03-03', 7);
INSERT INTO aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampus) VALUES (15, '2023015', 'Ricardo Nunes', '2003-09-21', 12);




INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (1, 'Diretor', 'Responsavel geral');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (2, 'Coordenador', 'Coordena cursos');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (3, 'Secretario', 'Atendimento academico');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (4, 'Tecnico TI', 'Suporte sistemas');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (5, 'Bibliotecario', 'Gerencia biblioteca');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (6, 'Auxiliar Administrativo', 'Rotinas administrativas');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (7, 'Analista Sistemas', 'Analise de software');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (8, 'Assistente Financeiro', 'Controle financeiro');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (9, 'Supervisor', 'Supervisao equipe');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (10, 'Recepcionista', 'Atendimento publico');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (11, 'Auxiliar Limpeza', 'Servicos gerais');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (12, 'Seguranca', 'Seguranca patrimonial');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (13, 'Motorista', 'Transporte interno');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (14, 'Analista RH', 'Recursos humanos');
INSERT INTO cargo (codCargo, nomeCargo, descricaoCargo) VALUES (15, 'Zelador', 'Manutencao predial');







INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (1, 'Marcio Silva', 'marcio@uni.com', '2020-02-10', 6, 3);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (2, 'Aline Costa', 'aline@uni.com', '2021-05-18', 11, 5);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (3, 'Rogério Lima', 'rogerio@uni.com', '2019-03-22', 1, 9);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (4, 'Paula Mendes', 'paula@uni.com', '2022-07-01', 9, 2);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (5, 'Thiago Rocha', 'thiago@uni.com', '2018-11-12', 3, 7);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (6, 'Luciana Alves', 'luciana@uni.com', '2023-01-09', 14, 6);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (7, 'Bruno Pires', 'bruno@uni.com', '2020-06-30', 2, 10);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (8, 'Fernanda Nunes', 'fernanda@uni.com', '2019-09-17', 10, 8);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (9, 'Diego Teixeira', 'diego@uni.com', '2021-04-05', 5, 4);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (10, 'Patricia Melo', 'patricia@uni.com', '2022-10-20', 13, 14);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (11, 'Eduardo Faria', 'eduardo@uni.com', '2018-08-14', 4, 12);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (12, 'Camila Rios', 'camila@uni.com', '2023-03-03', 15, 1);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (13, 'Sandra Lopes', 'sandra@uni.com', '2020-12-12', 8, 11);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (14, 'Ricardo Nunes', 'ricardo@uni.com', '2019-01-25', 7, 13);
INSERT INTO funcionario (codFuncionario, nomeFuncionario, email, dataContratacao, codCampus, codCargo) VALUES (15, 'Julio Martins', 'julio@uni.com', '2021-06-06', 12, 15);

/*parei aqui*/
delete from campus;
SET SQL_SAFE_UPDATES = 0;
select*from campus;










