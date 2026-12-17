SET search_path TO clubsportif;
--Données

-- Nettoyage et remise à zéro des identifiants avant réinsertion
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

-- TABLES INDÉPENDANTES (5 rangées chacune)

INSERT INTO membre (nom, prenom, courriel, telephone, date_naissance, date_inscription)
VALUES ('Germain', 'Junior', 'junior.germain@gmail.com', '819-555-0101', '1995-12-12', '2026-01-10'),
       ('Gagnon', 'Sophie', 'sophie.gagnon@email.com', '819-555-0102', '1998-09-23', '2026-02-05'),
       ('Roy', 'Alex', 'alex.roy@email.com', '819-555-0103', '2001-11-30', '2026-03-01'),
       ('Rinfret', 'Denis', 'rinfretdenis@gmail.com', '819-555-0104', '1999-05-14', '2026-03-04'),
       ('Pelletier', 'Chloé', 'chloe.pelletier@email.com', '819-555-0105', '2000-07-19', '2026-03-06');

INSERT into typeAbonnement(nom_formule, tarif, duree_jour, description)
VALUES ('Passe journalière', 15.00, 1, 'Accès aux installations pour une journée'),
       ('Mensuel standard', 49.99, 30, 'Accès de base aux équipements et activités'),
       ('Trimestriel actif', 129.99, 90, 'Accès complet aux séances et équipements pendant 90 jours'),
       ('Annuel club', 449.99, 365, 'Accès illimité à lannée aux activités et réservations'),
       ('Étudiant mensuel', 34.99, 30, 'Tarif réduit pour étudiants avec preuve valide');

INSERT INTO instructeur(nom, prenom, courriel, telephone, specialite)
VALUES ('Laurence', 'John', 'jlaurence@gmail.com', '81945602020', 'Entraîneur basket'),
       ('Kane', 'Moussa', 'm.kane@gmail.com', '8199786432', 'Entraîneur soccer'),
       ('Turner', 'Patrice', 'patrice.turner@gmail.com', '819-555-0114', 'Préparation physique et agilité'),
       ('Claude', 'Schneider', 'schneider.claude@gmail.com', '819-123-2243', 'Entraîneur multisports'),
       ('Lavoie', 'David', 'david.lavoie@email.com', '819-555-0115', 'Entraîneur volleyball');

INSERT INTO activite(nom, description, niveau)
VALUES ('Basketball', 'Entraînement général de basketball (tirs, dribble et déplacements)', 'Intermédiaire'),
       ('Soccer', 'Entraînement général de soccer (passes, contrôle, dribble et finition)', 'Avancé'),
       ('Conditionnement physique', 'Séance axée sur l''endurance, la vitesse et le renforcement', 'Débutant'),
       ('Match amical futsal / basket', 'Jeu dirigé et mise en situation réelle en groupe', 'Intermédiaire'),
       ('Volleyball', 'Entraînement général de volleyball (service, passe, manchette et jeu d''équipe)',
        'Tous niveaux');

INSERT INTO equipement(nom, categorie, etat, quantite_disponible)
VALUES ('Ballon de basketball', 'Basketball', 'Bon état', 15),
       ('Ballon de soccer', 'Soccer', 'Neuf', 20),
       ('Cône dagilité', 'Accessoires / Terrain', 'Bon état', 40),
       ('Chasubles dentraînement', 'Accessoires / Terrain', 'Bon état', 24),
       ('Ballon de volleyball', 'Volleyball', 'Neuf', 12);

-- 2. TABLES DÉPENDANTES (4 rangées chacune)

INSERT INTO abonnement(membre_id, typeabonnement_id, date_debut, date_fin, statut)
VALUES (1, 2, '2026-01-10', '2026-02-09', 'expiré'),
       (2, 1, '2026-02-05', '2026-02-05', 'expiré'),
       (3, 2, '2026-03-01', '2026-03-01', 'actif'),
       (4, 3, '2026-03-04', '2026-06-02', 'actif'),
       (5, 5, '2026-03-06', '2026-04-05', 'actif');

INSERT INTO paiement(abonnement_id, montant, date_paiement, mode_de_paiement, statut)
VALUES (1, 49.99, '2026-01-10', 'Carte de crédit', 'payé'),
       (2, 15.00, '2026-02-05', 'Débit', 'payé'),
       (3, 49.99, '2026-03-01', 'Carte de crédit', 'payé'),
       (4, 129.99, '2026-03-04', 'Débit', 'payé'),
       (5, 34.99, '2026-03-06', 'Carte de crédit', 'payé');

INSERT INTO seance(activite_id, instructeur_id, date_seance, heure_debut, heure_fin, capacite_max)
VALUES (1, 1, '2026-03-10', '18:00:00', '19:00:00', 12),
       (2, 2, '2026-03-11', '19:00:00', '20:15:00', 16),
       (3, 3, '2026-03-12', '17:30:00', '18:30:00', 14),
       (4, 4, '2026-03-14', '14:00:00', '15:30:00', 18),
       (5, 5, '2026-03-15', '15:00:00', '16:30:00', 10);

-- 3. TABLES D'ASSOCIATION

INSERT INTO inscriptionSeance (membre_id, seance_id, date_inscription, statut)
VALUES (1, 1, '2026-03-08', 'confirmée'),
       (2, 2, '2026-03-09', 'confirmée'),
       (3, 1, '2026-03-09', 'confirmée'),
       (4, 3, '2026-03-10', 'confirmée'),
       (5, 5, '2026-03-11', 'confirmée');

INSERT INTO reservationEquipement(membre_id, equipement_id, date_reservation, heure_debut, heure_fin, statut)
VALUES (1, 1, '2026-03-10', '18:00:00', '19:00:00', 'confirmée'),
       (2, 2, '2026-03-11', '19:00:00', '20:15:00', 'confirmée'),
       (4, 3, '2026-03-12', '17:30:00', '18:30:00', 'confirmée'),
       (3, 4, '2026-03-14', '14:00:00', '15:30:00', 'confirmée'),
       (5, 5, '2026-03-15', '15:00:00', '16:30:00', 'confirmée');

INSERT INTO instructeuractivite(instructeur_id, activite_id)
VALUES (1, 1),
       (2, 2),
       (3, 3),
       (4, 4),
       (5, 5);