
CREATE DATABASE IF NOT EXISTS hs;

USE hs;

CREATE TABLE Giocatore (
    id_giocatore INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE Profilo (
    id_giocatore INT PRIMARY KEY,
    oro INT NOT NULL DEFAULT 0 CHECK (oro >= 0),
    dust INT NOT NULL DEFAULT 0 CHECK (dust >= 0),
    CONSTRAINT fk_profilo_giocatore
        FOREIGN KEY (id_giocatore) REFERENCES Giocatore(id_giocatore)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Mazzo (
    id_mazzo INT AUTO_INCREMENT PRIMARY KEY,
    id_giocatore INT NOT NULL,
    nome VARCHAR(120) NOT NULL,
    CONSTRAINT fk_mazzo_giocatore
        FOREIGN KEY (id_giocatore) REFERENCES Giocatore(id_giocatore)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Carta_Magia (
    id_carta INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    costo_mana INT NOT NULL CHECK (costo_mana BETWEEN 0 AND 10),
    effetto TEXT,
    tipo_magia VARCHAR(100)
);

CREATE TABLE Carta_Seguace (
    id_carta INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    costo_mana INT NOT NULL CHECK (costo_mana BETWEEN 0 AND 10),
    effetto TEXT,
    attacco INT NOT NULL DEFAULT 0 CHECK (attacco >= 0),
    vita INT NOT NULL DEFAULT 1 CHECK (vita >= 0),
    tipologia VARCHAR(100),
    fazione VARCHAR(100),
    specie VARCHAR(100)
);

CREATE TABLE Keyword (
    keyword VARCHAR(100) PRIMARY KEY,
    effetto TEXT
);

CREATE TABLE Colleziona_Magia (
    id_giocatore INT NOT NULL,
    id_carta INT NOT NULL,
    num_copie INT NOT NULL DEFAULT 1 CHECK (num_copie >= 0),
    PRIMARY KEY (id_giocatore, id_carta),
    CONSTRAINT fk_cm_giocatore
        FOREIGN KEY (id_giocatore) REFERENCES Giocatore(id_giocatore)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_cm_carta
        FOREIGN KEY (id_carta) REFERENCES Carta_Magia(id_carta)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Colleziona_Seguace (
    id_giocatore INT NOT NULL,
    id_carta INT NOT NULL,
    num_copie INT NOT NULL DEFAULT 1 CHECK (num_copie >= 0),
    PRIMARY KEY (id_giocatore, id_carta),
    CONSTRAINT fk_cs_giocatore
        FOREIGN KEY (id_giocatore) REFERENCES Giocatore(id_giocatore)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_cs_carta
        FOREIGN KEY (id_carta) REFERENCES Carta_Seguace(id_carta)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Mazzo_Magia (
    id_mazzo INT NOT NULL,
    id_carta INT NOT NULL,
    quantita INT NOT NULL DEFAULT 1 CHECK (quantita BETWEEN 1 AND 2),
    PRIMARY KEY (id_mazzo, id_carta),
    CONSTRAINT fk_cntm_mazzo
        FOREIGN KEY (id_mazzo) REFERENCES Mazzo(id_mazzo)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_cntm_carta
        FOREIGN KEY (id_carta) REFERENCES Carta_Magia(id_carta)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Mazzo_Seguace (
    id_mazzo INT NOT NULL,
    id_carta INT NOT NULL,
    quantita INT NOT NULL DEFAULT 1 CHECK (quantita BETWEEN 1 AND 2),
    PRIMARY KEY (id_mazzo, id_carta),
    CONSTRAINT fk_cnts_mazzo
        FOREIGN KEY (id_mazzo) REFERENCES Mazzo(id_mazzo)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_cnts_carta
        FOREIGN KEY (id_carta) REFERENCES Carta_Seguace(id_carta)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Carta_Seguace_Keyword (
    id_carta INT NOT NULL,
    keyword VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_carta, keyword),
    CONSTRAINT fk_csk_carta
        FOREIGN KEY (id_carta) REFERENCES Carta_Seguace(id_carta)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_csk_keyword
        FOREIGN KEY (keyword) REFERENCES Keyword(keyword)
        ON DELETE CASCADE ON UPDATE CASCADE
);
