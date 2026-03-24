CREATE TABLE alunos (
id INTERGER PRIMARY KEY,
nome TEXT,
idade INTERGER
);

INSERT INTO alunos (nome, idade)
VALUES ('Ana', 20);

INSERT INTO alunos (nome, idade)
VALUES ('Carlos', 25);

INSERT INTO alunos (nome, idade)
VALUES ('Marina', 22);


CREATE TABLE cursos (nome)
VALUES ('Banco de Dados');

INSERT INTO cursos (nome)
VALUES ('Programação');

ALTER TABLE alunos
ADD COLUMN curso_id INTERGER;

UPDATE alunos 
SET curso_id = 1
WHERE nome = 'Ana';

UPDATE alunos 
SET curso_id = 2
WHERE nome = 'Carlos';

UPDATE alunos 
SET curso_id = 1
WHERE nome = 'Marina';

SELECT alunos.nome, cursos.nome 
FROM alunos
INNER JOIN cursos
ON alunos.curso_id = cursos.id;