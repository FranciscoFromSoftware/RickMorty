-- Tabela dimensão para armazenar os dados de personagem 
CREATE TABLE personagens_rick_morty (
    id_personagem INTEGER NOT NULL,
    nome VARCHAR(255),
    status VARCHAR(50),
    species VARCHAR(100),
    type VARCHAR(100),
    genero VARCHAR(50),
    origem VARCHAR(255),
    url_origem VARCHAR(500),
    localizacao VARCHAR(255),
    url_localizacao VARCHAR(500),
    imagem VARCHAR(500),
    criado DATETIME,
    PRIMARY KEY (id_personagem)
);

-- Tabela fato com os dados sobre os episódios
CREATE TABLE episodios_rickmorty (
    id INT PRIMARY KEY,
    nome VARCHAR(255),
    data_lancamento VARCHAR(50),
    episodio VARCHAR(20),
    url VARCHAR(500),
    id_personagen INT,
    FOREIGN KEY (id_personagen) REFERENCES personagens_rick_morty(id_personagem)
);

-- Tabela fato para armazenar dados das localizações
CREATE TABLE localizacoes_rickmorty (
    id INT,
    nome VARCHAR(255),
    tipo VARCHAR(255),
    dimensao VARCHAR(255),
    criado DATE,
    residents_id INT,
    FOREIGN KEY (residents_id) REFERENCES personagens_rick_morty(id_personagem)
    )