
CREATE DATABASE IF NOT EXISTS streaming;
USE streaming;

CREATE TABLE titulos (
    id INT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    genero VARCHAR(50) NOT NULL,
    ano INT NOT NULL,
    nota_media DECIMAL(3,1) NOT NULL
);

CREATE TABLE avaliacoes (
    id INT PRIMARY KEY,
    titulo_id INT NOT NULL,
    usuario VARCHAR(50) NOT NULL,
    nota INT NOT NULL,
    comentario VARCHAR(255),
    FOREIGN KEY (titulo_id) REFERENCES titulos(id)
);

INSERT INTO titulos (id, titulo, tipo, genero, ano, nota_media) VALUES
(1, 'Cidade de Deus', 'Filme', 'Drama', 2002, 8.6),
(2, 'Interestelar', 'Filme', 'Ficção Científica', 2014, 8.7),
(3, 'Breaking Bad', 'Série', 'Drama', 2008, 9.5),
(4, 'A Viagem de Chihiro', 'Filme', 'Animação', 2001, 8.6),
(5, 'Parasita', 'Filme', 'Suspense', 2019, 8.5),
(6, 'The Office', 'Série', 'Comédia', 2005, 9.0),
(7, 'O Auto da Compadecida', 'Filme', 'Comédia', 2000, 8.6),
(8, 'Dark', 'Série', 'Ficção Científica', 2017, 8.7),
(9, 'Homem-Aranha no Aranhaverso', 'Filme', 'Animação', 2018, 8.4),
(10, 'Stranger Things', 'Série', 'Suspense', 2016, 8.7);

INSERT INTO avaliacoes (id, titulo_id, usuario, nota, comentario) VALUES
(1, 1, 'lucas_sp', 10, 'Clássico absoluto do cinema brasileiro.'),
(2, 2, 'mariana_rj', 9, 'Trilha sonora absurda e final emocionante.'),
(3, 3, 'rafael_mg', 10, 'Melhor evolução de personagem já escrita.'),
(4, 5, 'carla_pr', 9, 'Reviravolta impecável do começo ao fim.'),
(5, 6, 'bruno_ba', 10, 'Impossível assistir sem rir em todo episódio.'),
(6, 8, 'ana_rs', 9, 'Dá nó na cabeça, mas amarra tudo muito bem.');