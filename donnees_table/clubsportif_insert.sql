SET search_path TO clubsportif;
--Données
TRUNCATE TABLE
    reservationEquipement,
    inscriptionSeance,
    instructeurActivite,
    paiement,
    seance,
    abonnement,
    equipement,
    activite,
    instructeur,
    typeAbonnement,
    membre
    RESTART IDENTITY CASCADE;
--membre
INSERT INTO membre (nom, prenom, courriel, telephone, date_naissance, date_inscription)
VALUES ('Germain', 'Junior', 'junior.germain@gmail.com', '819-555-0101', '1995-12-12', '2026-01-10'),
       ('Gagnon', 'Sophie', 'sophie.gagnon@email.com', '819-555-0102', '1998-09-23', '2026-02-05'),
       ('Roy', 'Alex', 'alex.roy@email.com', '819-555-0103', '2001-11-30', '2026-03-01');

INSERT into typeAbonnement(nom_formule, tarif, duree_jour, description)
VALUES ('Passe journalière', 15.00, 1, 'Accès aux installations pour une journée'),
       ('Mensuel standard', 49.99, 30, 'Accès de base aux équipements et activités');

INSERT INTO instructeur(nom, prenom, courriel, telephone, specialite)
VALUES ('Laurence', 'John', 'jlaurence@gmail.com', 81945602020, 'Entraîneur basket'),
       ('Kane', 'Moussa', 'm.kane@gmail.com', 8199786432, 'Entraîneur soccer');

INSERT INTO activite(nom, description, niveau)
VALUES ('Basketball', 'Entraînement général de basketball (tirs, dribble et déplacements)', 'Intermédaire'),
       ('Soccer', 'Entraînement général de soccer (passes, contrôle, dribble et finition)', 'Avancé');

INSERT INTO equipement(nom, categorie, etat, quantite_disponible)
VALUES ('Ballon de basketball', 'Basketball', 'Bon état', 15),
       ('Ballon de soccer', 'Soccer', 'Neuf', 20);