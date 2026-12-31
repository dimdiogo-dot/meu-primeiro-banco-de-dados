-- Criação das tabelas
CREATE TABLE autores (
    id_autor INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nacionalidade VARCHAR(50)
);

CREATE TABLE livros (
    id_livro INT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    ano_publicacao INT,
    id_autor INT,
    FOREIGN KEY (id_autor) REFERENCES autores(id_autor)
);

-- Inserção de dados de exemplo
INSERT INTO autores (id_autor, nome, nacionalidade) VALUES
(1, 'Machado de Assis', 'Brasileira'),
(2, 'José Saramago', 'Portuguesa');

INSERT INTO livros (id_livro, titulo, ano_publicacao, id_autor) VALUES
(101, 'Dom Casmurro', 1899, 1),
(102, 'Ensaio sobre a Cegueira', 1995, 2);

-- Consulta unindo as duas tabelas
SELECT livros.titulo, livros.ano_publicacao, autores.nome AS autor
FROM livros
JOIN autores ON livros.id_autor = autores.id_autor;
