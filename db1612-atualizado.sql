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





INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (1, 'Sistemas de Informacao', '3000', 5);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (2, 'Engenharia Civil', '3600', 12);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (3, 'Administracao', '3200', 1);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (4, 'Direito', '4000', 9);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (5, 'Enfermagem', '4200', 3);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (6, 'Pedagogia', '3400', 14);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (7, 'Arquitetura e Urbanismo', '3800', 4);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (8, 'Matematica', '3000', 2);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (9, 'Historia', '2800', 11);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (10, 'Fisica', '3200', 6);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (11, 'Quimica', '3000', 15);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (12, 'Biologia', '3000', 8);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (13, 'Economia', '3000', 10);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (14, 'Contabilidade', '2800', 7);
INSERT INTO curso (codCurso, nomeCurso, cargaHoraria, codDepartamento) VALUES (15, 'Letras', '2600', 13);






INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (1, 'Algoritmos', 80, 5);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (2, 'Calculo I', 80, 12);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (3, 'Contabilidade Basica', 60, 1);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (4, 'Direito Constitucional', 80, 9);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (5, 'Fundamentos Enfermagem', 100, 3);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (6, 'Didatica', 60, 14);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (7, 'Desenho Tecnico', 80, 4);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (8, 'Algebra Linear', 80, 2);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (9, 'Historia Antiga', 60, 11);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (10, 'Fisica Geral', 80, 6);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (11, 'Quimica Organica', 80, 15);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (12, 'Biologia Celular', 60, 8);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (13, 'Macroeconomia', 60, 10);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (14, 'Custos Empresariais', 60, 7);
INSERT INTO disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (15, 'Literatura Brasileira', 60, 13);








INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (1, '1', 2023, 5, 9, 12);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (2, '2', 2022, 11, 3, 7);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (3, '1', 2024, 2, 14, 9);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (4, '2', 2021, 8, 5, 13);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (5, '1', 2020, 14, 11, 2);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (6, '2', 2023, 3, 1, 10);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (7, '1', 2022, 9, 6, 15);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (8, '2', 2024, 12, 4, 1);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (9, '1', 2021, 6, 10, 14);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (10, '2', 2020, 15, 2, 8);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (11, '1', 2023, 1, 13, 6);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (12, '2', 2022, 10, 7, 4);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (13, '1', 2024, 4, 15, 11);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (14, '2', 2021, 7, 8, 5);
INSERT INTO turma (codTurma, semestre, ano, codDisciplina, codProfessor, codSala) VALUES (15, '1', 2020, 13, 12, 3);









INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (1, 6, 12, '2023-02-10', 'Ativa');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (2, 11, 3, '2022-03-15', 'Ativa');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (3, 1, 9, '2024-01-20', 'Ativa');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (4, 9, 5, '2021-08-05', 'Concluida');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (5, 3, 14, '2020-02-18', 'Cancelada');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (6, 14, 2, '2023-07-01', 'Ativa');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (7, 2, 15, '2022-11-11', 'Ativa');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (8, 10, 6, '2024-04-09', 'Ativa');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (9, 5, 1, '2021-09-17', 'Concluida');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (10, 13, 8, '2020-12-12', 'Cancelada');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (11, 7, 4, '2023-03-03', 'Ativa');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (12, 4, 10, '2022-06-06', 'Concluida');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (13, 15, 7, '2024-05-05', 'Ativa');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (14, 8, 11, '2021-01-25', 'Concluida');
INSERT INTO matricula (codMatricula, codAluno, codTurma, dataMatricula, statusMatricula) VALUES (15, 12, 13, '2020-10-20', 'Cancelada');





INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (1, 6, 8.50, 85.00, 'Aprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (2, 11, 6.80, 75.00, 'Aprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (3, 1, 9.20, 92.00, 'Aprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (4, 9, 5.40, 68.00, 'Reprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (5, 3, 4.90, 60.00, 'Reprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (6, 14, 7.30, 80.00, 'Aprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (7, 2, 8.00, 88.00, 'Aprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (8, 10, 6.20, 70.00, 'Aprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (9, 5, 5.00, 65.00, 'Reprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (10, 13, 9.50, 95.00, 'Aprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (11, 7, 7.00, 78.00, 'Aprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (12, 4, 6.00, 72.00, 'Aprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (13, 15, 4.50, 58.00, 'Reprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (14, 8, 8.70, 90.00, 'Aprovado');
INSERT INTO historicoNota (codHistoricoNota, codMatricula, nota, frequencia, situacao) VALUES (15, 12, 6.40, 74.00, 'Aprovado');



/*questão 1*/
select nomeProfessor, email, dataCadastro from professor order by dataCadastro asc;

/*questão 2*/
select nomeAluno from aluno where dataNascimento > '2005-01-01';

/*questão 3*/
select nomeCurso,cargaHoraria  from curso order by cargaHoraria desc;

/*questão 4*/
select *from sala where not codCampus = 4;

/*questão 5*/
select nomeProfessor from professor where email is null;

/*questão 6*/
select codMatricula from historicoNota where nota > 8.5;

/*questão 7*/
select nomeCurso, cargaHoraria from curso where cargaHoraria between 80 and 120;

/*questão 8*/
select nomeFuncionario, email from funcionario where codCargo in (1,3,5);

/*questão 9*/
select nomeProfessor from professor where nomeProfessor like 'a%';

/*questão 10*/
select nomeAluno from aluno where dataNascimento not between '2000-01-01' and '2004-12-31';

/*questão 11*/
select nomeDisciplina from disciplina where nomeDisciplina like '%básica%';

/*questão 12*/
/*adicionando coluna salario na tabela funcionario*/
alter table funcionario add column salarioFuncionario decimal(10,2);

/*preenchendo os valores na coluna de salario para fazer o exercicio*/

update funcionario set salarioFuncionario = 5000.00 where codFuncionario = 1;
update funcionario set salarioFuncionario = 4200.00 where codFuncionario = 2;
update funcionario set salarioFuncionario = 3800.00 where codFuncionario = 3;
update funcionario set salarioFuncionario = 4500.00 where codFuncionario = 4;
update funcionario set salarioFuncionario = 5200.00 where codFuncionario = 5;
update funcionario set salarioFuncionario = 3100.00 where codFuncionario = 6;
update funcionario set salarioFuncionario = 2800.00 where codFuncionario = 7;
update funcionario set salarioFuncionario = 4000.00 where codFuncionario = 8;
update funcionario set salarioFuncionario = 3600.00 where codFuncionario = 9;
update funcionario set salarioFuncionario = 4800.00 where codFuncionario = 10;
update funcionario set salarioFuncionario = 2600.00 where codFuncionario = 11;
update funcionario set salarioFuncionario = 5500.00 where codFuncionario = 12;
update funcionario set salarioFuncionario = 2400.00 where codFuncionario = 13;
update funcionario set salarioFuncionario = 3000.00 where codFuncionario = 14;
update funcionario set salarioFuncionario = 2700.00 where codFuncionario = 15;

/*executando o exercicio da questão 12*/
select nomeFuncionario from funcionario where salarioFuncionario = 5000.00;

/*questão 13*/

select nomeProfessor from professor where nomeProfessor like '%a';

/*questão 14*/
/*adicionando coluna email na tabela aluno*/
alter table aluno add column emailAluno varchar(45);

/*preenchendo os valores na coluna de email para fazer o exercicio*/

update aluno set emailAluno = 'JoaoSilva@email.com' where codAluno = 1;
update aluno set emailAluno = 'MariaSantos@email.com' where codAluno = 2;
update aluno set emailAluno = 'PedroLima@email.com' where codAluno = 3;
update aluno set emailAluno = 'AnaCosta@email.com' where codAluno = 4;
update aluno set emailAluno = 'LucasRocha@email.com' where codAluno = 5;
update aluno set emailAluno = 'JulianaAlves@email.com' where codAluno = 6;
update aluno set emailAluno = 'RafaelPires@email.com' where codAluno = 7;
update aluno set emailAluno = 'FernandaNunes@email.com' where codAluno = 8;
update aluno set emailAluno = 'BrunoTexeira@email.com' where codAluno = 9;
update aluno set emailAluno = 'PatriciaMelo@email.com' where codAluno = 10;
update aluno set emailAluno = 'DiegoMartins@email.com' where codAluno = 11;
update aluno set emailAluno = 'CamilaRios@email.com' where codAluno = 12;
update aluno set emailAluno = 'EduardoFaria@email.com' where codAluno = 13;
update aluno set emailAluno = 'SandraLopes@email.com' where codAluno = 14;
update aluno set emailAluno = 'RicardoNunes@email.com' where codAluno = 15;

/*executando o exercicio da questão 14*/
select nomeAluno, emailAluno, dataNascimento from aluno where dataNascimento = '2003-05-15';

/*questão 15*/
select nomeDepartamento from departamento where nomeDepartamento like 'engenharia%' and codCampus = 1;

/*questão 16*/
select nomeCargo from cargo order by nomeCargo desc;

/*questão 17*/
select * from turma where codSala in (10,20);

/*questão 18*/
select * from campus where codCampus in (2,5);

/*questão 19*/
select nomeAluno from aluno where nomeAluno like '_____';

/*questão 20*/
select nota from historicoNota where nota between 5.0 and 7.0 order by nota asc;


/*questão 21*/
select aluno.nomeAluno as 'Nome do aluno', campus.nomeCampus as 'Nome do campus' from aluno inner join campus on aluno.codCampus = campus.codCampus;

/*questão 22*/
select professor.nomeProfessor as 'Nome do Professor', departamento.nomeDepartamento as 'Departamento' from professor inner join departamento on professor.codDepartamento = departamento.codDepartamento;

/*questão 23*/
select curso.nomeCurso as 'Nome do Curso', disciplina.nomeDisciplina as 'Nome da Disciplina' from curso inner join disciplina on curso.codCurso = disciplina.codCurso;

/*questão 24*/
select disciplina.nomeDisciplina as 'Nome da Disciplina', professor.nomeProfessor as 'Nome do Professor', sala.numeroSala as 'Numero da Sala' from turma inner join disciplina on turma.codDisciplina = disciplina.codDisciplina inner join professor on turma.codProfessor = professor.codProfessor inner join sala on turma.codSala = sala.codSala;

/*questão 25*/
select aluno.nomeAluno as 'Nome do Aluno', disciplina.nomeDisciplina as 'Nome da Disciplina', historicoNota.nota from aluno inner join matricula on aluno.codAluno = matricula.codAluno inner join historicoNota on matricula.codMatricula = historicoNota.codMatricula inner join turma on matricula.codTurma = turma.codTurma inner join disciplina on turma.codDisciplina = disciplina.codDisciplina;

/*questão 26*/
select funcionario.nomeFuncionario as 'Nome do Funcionario', funcionario.codCargo'código do Cargo', campus.endereco 'Endereço do Campus' from funcionario inner join campus on funcionario.codCampus = campus.codCampus;

/*questão 27*/
select curso.nomeCurso as 'Nome do Curso', disciplina.nomeDisciplina as 'Nome da Disciplina' from curso left join disciplina on curso.codCurso = disciplina.codCurso;

/*questão 28*/
select professor.nomeProfessor as 'Nome do Professor', turma.codTurma as 'Código da Turma' from professor left join turma on professor.codProfessor = turma.codProfessor;

/*questão 29*/
select departamento.nomeDepartamento as 'Nome do Departamento', professor.nomeProfessor as 'Nome do Professor' from professor right join departamento on professor.codDepartamento = departamento.codDepartamento;

/*questão 30*/
select aluno.nomeAluno as 'Nome do Aluno', matricula.codTurma as 'Código da Turma' from aluno left join matricula on aluno.codAluno = matricula.codAluno;

/*questão 31*/
select campus.nomeCampus as 'Nome do Campus', professor.nomeProfessor as 'Nome do Professor', sala.numeroSala as 'Numero da Sala' from campus inner join sala on campus.codCampus = sala.codCampus inner join turma on sala.codSala = turma.codSala inner join professor on turma.codProfessor = professor.codProfessor;

/*questão 32*/
select funcionario.nomeFuncionario as 'Nome do Funcionario', campus.nomeCampus as 'Nome do Campus' from funcionario left join campus on funcionario.codCampus = campus.codCampus;

/*questão 33*/
select disciplina.nomeDisciplina as 'Nome da Disciplina', departamento.nomeDepartamento as 'Nome do Departamento' from disciplina inner join curso on disciplina.codCurso = curso.codCurso inner join departamento on curso.codDepartamento = departamento.codDepartamento;

/*questão 34*/
select curso.nomeCurso as 'Nome do Curso', professor.nomeProfessor as 'Nome do Professor' from curso inner join disciplina on curso.codCurso = disciplina.codCurso inner join turma on disciplina.codDisciplina = turma.codDisciplina inner join professor on turma.codProfessor = professor.codProfessor;

/*questão 35*/
select aluno.nomeAluno as 'Nome do Aluno', departamento.nomeDepartamento as 'Nome do Departamento' from aluno inner join matricula on aluno.codAluno = matricula.codAluno inner join turma on matricula.codTurma = turma.codTurma inner join disciplina on turma.codDisciplina = disciplina.codDisciplina inner join curso on disciplina.codCurso = curso.codCurso inner join departamento on curso.codDepartamento = departamento.codDepartamento;

/*questão 36*/
select funcionario.nomeFuncionario as 'Nome do Aluno', cargo.descricaoCargo as 'Descrição do Cargo' from funcionario inner join cargo on funcionario.codCargo = cargo.codCargo;

/*questão 37*/
select sala.numeroSala as 'Numero da Sala' from sala inner join campus on sala.codCampus = campus.codCampus inner join departamento on campus.codCampus = departamento.codCampus where departamento.codDepartamento = 5;

/*questão 38*/
select aluno.nomeAluno as 'Nome do Aluno', disciplina.nomeDisciplina as 'Nome da Disciplina', historicoNota.nota  from aluno inner join matricula on aluno.codAluno = matricula.codAluno inner join historicoNota on matricula.codMatricula = historicoNota.codMatricula inner join turma on matricula.codTurma = turma.codTurma inner join disciplina on turma.codDisciplina = disciplina.codDisciplina where historicoNota.nota < 6.0;

/*questão 39*/
select professor.nomeProfessor as 'Nome do Professor', campus.nomeCampus as 'Nome do Campus' from professor inner join departamento on professor.codDepartamento = departamento.codDepartamento inner join campus on departamento.codCampus = campus.codCampus;

/*questão 40*/
select funcionario.nomeFuncionario as 'Nome do Funcionario', campus.nomeCampus as 'Nome do Campus' from funcionario inner join cargo on funcionario.codCargo = cargo.codCargo inner join campus on funcionario.codCampus = campus.codCampus where cargo.nomeCargo = 'coordenador';

/*questão 41*/
insert into professor (nomeProfessor, email, dataCadastro, codDepartamento) values ('joao silva', 'joao.silva@email.com', '2025-01-10', 4);

/*questão 42*/
insert into curso (nomeCurso, cargaHoraria, codDepartamento) values ('análise de dados', 360, 2);

/*questão 43*/
update aluno set emailAluno = 'novoemail12@email.com' where codAluno = 12;

/*questão 44*/
update funcionario set salarioFuncionario = salarioFuncionario * 1.15 where codCargo = 1;

/*questão 45*/
delete from funcionario where codFuncionario = 7;

/*questão 46*/
insert into campus (nomeCampus, endereco, telefone) values ('globaltech virtual', 'plataforma online', '3297399-8518');

/*questão 47*/
update aluno set codCampus = 16 where codAluno = 25;

/*questão 48*/
update campus set telefone = '0000-0000' where nomeCampus like '%norte%';

/*questão 49*/
/*Colocando a coluna dataTermino na tabela turma*/
alter table turma add dataTermino date;

/*Colocando valores na coluna dataTermino*/
update turma set dataTermino = '2021-12-10' where codTurma = 1;
update turma set dataTermino = '2021-12-15' where codTurma = 2;
update turma set dataTermino = '2022-06-20' where codTurma = 3;
update turma set dataTermino = '2022-12-05' where codTurma = 4;
update turma set dataTermino = '2022-07-01' where codTurma = 5;
update turma set dataTermino = '2022-12-18' where codTurma = 6;
update turma set dataTermino = '2023-06-30' where codTurma = 7;
update turma set dataTermino = '2023-12-20' where codTurma = 8;
update turma set dataTermino = '2023-06-25' where codTurma = 9;
update turma set dataTermino = '2023-12-10' where codTurma = 10;
update turma set dataTermino = '2024-06-30' where codTurma = 11;
update turma set dataTermino = '2024-12-15' where codTurma = 12;
update turma set dataTermino = '2024-06-28' where codTurma = 13;
update turma set dataTermino = '2024-12-18' where codTurma = 14;
update turma set dataTermino = '2025-06-30' where codTurma = 15;

/*Apagando valores para executar o exercicio*/

delete from historicoNota where codMatricula in (select codMatricula from matricula where codTurma in (select codTurma from turma where dataTermino < '2023-01-01'));


delete from matricula where codTurma in (select codTurma from turma where dataTermino < '2023-01-01');


delete from turma where dataTermino < '2023-01-01';

/*questão 50*/
delete from disciplina where codCurso is null;



/*parei aqui*/
select*from a;
describe historicoNota;
delete from campus;
show tables;
SET SQL_SAFE_UPDATES = 0;
use DB1612;











