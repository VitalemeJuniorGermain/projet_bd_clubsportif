DROP TABLE IF EXISTS membre;
DROP TABLE IF EXISTS typeAbonnement;
DROP TABLE IF EXISTS instructeur;
DROP TABLE IF EXISTS activite;
DROP TABLE IF EXISTS equipement;

create schema if not exists clubsportif;
set
search_path to clubsportif;

CREATE TABLE membre
(
    membre_id        INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom              VARCHAR(20)  NOT NULL,
    prenom           VARCHAR(20)  NOT NULL,
    courriel         VARCHAR(100) NOT NULL UNIQUE,
    telephone        VARCHAR(20)  NOT NULL,
    date_naissance   DATE,
    date_inscription DATE
);

CREATE TABLE typeAbonnement
(
    typeAbonnement_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom_formule       VARCHAR(50)    NOT NULL,
    tarif             DECIMAL(10, 2) NOT NULL,
    duree_jour        INT            NOT NULL,
    description       TEXT
);

CREATE TABLE instructeur
(
    instructeur_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom            VARCHAR(20) NOT NULL,
    prenom         VARCHAR(20) NOT NULL,
    courriel       VARCHAR(100),
    telephone      VARCHAR(20),
    specialite     VARCHAR(100)
);

CREATE TABLE activite
(
    activite_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom         VARCHAR(100) NOT NULL,
    description TEXT,
    niveau      VARCHAR(30)  NOT NULL
);

CREATE TABLE equipement
(
    equipement_id       INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom                 VARCHAR(100) NOT NULL,
    categorie           VARCHAR(50)  NOT NULL,
    etat                VARCHAR(30)  NOT NULL,
    quantite_disponible INT          NOT NULL
);

