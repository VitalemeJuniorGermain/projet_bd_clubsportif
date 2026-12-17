# Système de gestion d'un Club sportif

## 1. Description générale

### Contexte et objectifs

Ce projet vise à concevoir et à implémenter une base de données relationnelle **PostgreSQL** pour la gestion
opérationnelle d'un club sportif multisports. L'objectif est de centraliser les informations liées aux membres, aux
abonnements, à la programmation des séances, aux instructeurs, à la réservation d'équipements ainsi qu'au suivi des
paiements.

Une base de données bien structurée permet au club de :

1. **Gestion des membres et des abonnements :** gérer les fiches des membres, les formules d'abonnement (mensuel,
   annuel, étudiant) et leur statut (actif ou expiré)
2. **Gestion des paiements :** enregistrer les paiements liés aux abonnements, leur mode de paiement et leur statut.
3. **Gestion des instructeurs et des activités :** gérer le répertoire des instructeurs (spécialté) et le catalogue
   d'activités (niveau, capacité maximale).
4. **Planification des scéances et présences : planifier les scéances (date, heure, salle, instructeur), gérer les
   inscriptions des membres et suivre les présences**
5. **Réservation d'équipements :** suivre l'inventaire du matériel disponible et gérer les réservations effectuées par
   les membres.

### Principales entités et associations

#### Entités principales (8 entités)

- **`Membre`** : nom, prénom, courriel, téléphone, date de naissance et date d'inscription
- **`TypeAbonnement`** : nom de la formule, tarif, durée en jours et description
- **`Abonnement`** : contrat d'un membre avec dates de début et de fin, et statut.
- **`Paiement`** : montant, date, mode de paiement, statut de la transaction.
- **`Instructeur`** : nom, prénom, spécialté, taux horaire et date d'embauche.
- **`Activite`** : discipline offerte (nom, description, niveau et capacité maximale).
- **`Seance`** : créneau planifié d'une activité (date/heure, durée et salle).
- **`Equipement`** : matérial du club (nom, catégorie, état et disponibilité).

### Associations clés

- **`InscriptionSeance`** (N-N entre `Membre` et `Seance`) : inscription d'un membre à une scéance et suivi de sa
  présence.
- **`ReservationEquipement`** (N-N entre `Membre` et `Equipement`) : Réservation d'un équipement par un membre avec
  plage horaire et statut.
-
- **`InstructeurActivite`** (N-N entre `Instructeur` et `Activite`) : association des instructeurs aux activités
      qu'ils sont qualifiés pour enseigner.

- **Associations 1-N :**
- Un `Membre` souscrit à un ou plusieurs `Abonnement`s.
- Un `TypeAbonnement` définit plusieurs `Abonnement`s.
- Un `Abonnement` génère un ou plusieurs `Paiement`s.
- Un `Activite` se décline en plusieurs `Seance`s.
- Un `Instructeur` anime plusieurs `Seance`s.
