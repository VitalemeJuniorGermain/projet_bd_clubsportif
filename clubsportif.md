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
*mode_de_paiement : varchar(30)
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

equipement "1" -- "0..*" reservation_equipement : concerne > 
membre "1" -- "0..*" reservation_equipement : effectue >

seance "1" -- "0..1" inscription_seance : > recoit 
membre "1" -- "0..1" inscription_seance : > effectue

abonnement "0..*" -- "1" typeAbonnement
abonnement "1" -- "0..*" paiement : génère >

membre "1" -- "1..*" abonnement  : souscrit >

instructeur "1" -- "0..*" seance : encadre >
instructeur "0..*" -- "0..*" activite : anime >  
seance "0..*" -- "1" activite : appartient >

@enduml
```
