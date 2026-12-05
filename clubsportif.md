```plantuml
@startuml

entity membre{
*id_membre : int <<pk>>

*nom : varchar(20)
*prenom : varchar(20)
*courriel : varchar(100)
*telephone : varchar(20)
*date_naissance : date
*date_inscription : date
}

entity typeAbonnement{
*id_typeAbonnement : int <<pk>>

*nom_formule : varchar(20)
*tarif : numeric
*duree_jour : int
description : text
}

entity abonnement{
*id_abonnement : int <<pk>>

*date_debut : date
*date_fin : date
*statut : varchar
}

entity paiement{
*id_paiement : int <<pk>>

*montant : numeric 
*date_paiement : date
*mode_de_paiement : varchar(30specialite)
*statut : varchar
}

entity instructeur{
*id_instructeur : int <<pk>>

*nom : varchar(20)
*prenom : varchar(20)
*specialite : varchar(50)
*taux_horaire : numeric
*date_embauche : date
}

entity activite{
*id_activite : int <<pk>>

*nom : varchar(20)
description : text
*niveau : varchar
*capacite_max : int
}

entity seance{
*id_seance : int <<pk>>

*date_heure_debut : timestamp
*duree_minutes : int
*salle : varchar
}

entity equipement{
*id_equipement : int <<pk>>

*nom_equipement : varchar(20)
*categorie : varchar
*etat : varchar
*disponibilite : boolean
}

entity inscription_seance{
id_inscription : int <<pk>>

*date_inscription : date
*statut_presence : varchar
}

entity reservation_equipement{
*id_reservation : int <<pk>>

*date_debut : timestamp
*date_fin : timestamp
*statut : varchar
}

@enduml
```
