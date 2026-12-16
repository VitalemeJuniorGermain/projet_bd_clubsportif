DROP TABLE IF EXISTS reservationEquipement;
DROP TABLE IF EXISTS inscriptionSeance;
DROP TABLE IF EXISTS instructeurActivite;

DROP TABLE IF EXISTS paiement;
DROP TABLE IF EXISTS seance;
DROP TABLE IF EXISTS abonnement;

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

CREATE TABLE abonnement
(
    abonnement_id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    date_debut        DATE        NOT NULL,
    date_fin          DATE        NOT NULL,
    statut            VARCHAR(30) NOT NULL,
    membre_id         INT         NOT NULL,
    typeAbonnement_id INT         NOT NULL,
    FOREIGN KEY (membre_id) REFERENCES membre (membre_id) ON DELETE RESTRICT,
    FOREIGN KEY (typeAbonnement_id) REFERENCES typeAbonnement (typeAbonnement_id) ON DELETE RESTRICT,
    CHECK (date_fin >= date_debut)
);

CREATE TABLE paiement
(
    paiement_id      INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    montant          DECIMAL(10, 2) NOT NULL,
    date_paiement    DATE           NOT NULL,
    mode_de_paiement VARCHAR(30)    NOT NULL,
    statut           VARCHAR(30)    NOT NULL,
    abonnement_id    INT            NOT NULL,
    FOREIGN KEY (abonnement_id) REFERENCES abonnement (abonnement_id) ON DELETE RESTRICT,
    CHECK (montant > 0)
);

CREATE TABLE seance
(
    seance_id      INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    date_seance    DATE NOT NULL,
    heure_debut    TIME NOT NULL,
    heure_fin      TIME NOT NULL,
    capacite_max   INT  NOT NULL CHECK (capacite_max > 0),
    activite_id    INT  NOT NULL,
    instructeur_id INT  NOT NULL,
    FOREIGN KEY (activite_id) REFERENCES activite (activite_id) ON DELETE RESTRICT,
    FOREIGN KEY (instructeur_id) REFERENCES instructeur (instructeur_id) ON DELETE RESTRICT,
    CHECK (heure_fin >= heure_debut)
);

CREATE TABLE instructeurActivite
(
    instructeur_id INT NOT NULL,
    activite_id    INT NOT NULL,
    PRIMARY KEY (instructeur_id, activite_id),
    FOREIGN KEY (instructeur_id) REFERENCES instructeur (instructeur_id) ON DELETE RESTRICT,
    FOREIGN KEY (activite_id) REFERENCES activite (activite_id) ON DELETE RESTRICT,
    UNIQUE (instructeur_id, activite_id)
);

CREATE TABLE inscriptionSeance
(
    inscriptionSeance_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    date_inscription     DATE        NOT NULL,
    statut               VARCHAR(30) NOT NULL,
    membre_id            INT         NOT NULL,
    seance_id            INT         NOT NULL,
    FOREIGN KEY (membre_id) REFERENCES membre (membre_id) ON DELETE RESTRICT,
    FOREIGN KEY (seance_id) REFERENCES seance (seance_id) ON DELETE RESTRICT
);

CREATE TABLE reservationEquipement
(
    reservationEquipement_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    date_reservation         DATE        NOT NULL,
    heure_debut              TIME        NOT NULL,
    heure_fin                TIME        NOT NULL,
    statut                   VARCHAR(30) NOT NULL,
    membre_id                INT         NOT NULL,
    equipement_id            INT         NOT NULL,
    FOREIGN KEY (membre_id) REFERENCES membre (membre_id) ON DELETE RESTRICT,
    FOREIGN KEY (equipement_id) REFERENCES equipement (equipement_id) ON DELETE RESTRICT,
    CHECK (heure_fin >= heure_debut)
);
