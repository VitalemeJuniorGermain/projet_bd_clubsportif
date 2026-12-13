```plantuml
@startuml
!define TABLE(name,desc) class name as "desc" << (T,#FFAAAA) >>
!define PK(x) <u>x</u>
!define FK(x) <i>x</i>

skinparam classIconStyle false
hide empty methods
hide empty fields

TABLE(membre, "membre"){
*PK(membre_id) : INT
*nom : VARCHAR(20)
*prenom : VARCHAR(20)
*courriel : VARCHAR(100)
*telephone : VARCHAR(20)
*date_naissance : DATE
*date_inscription : DATE
}

TABLE(typeAbonnement, "typeAbonnement"){
*PK(typeAbonnement_id) : INT
*nom_formule : VARCHAR(50)
*tarif : DECIMAL(10,2)
*duree_jour : INT
description : TEXT
}

TABLE(abonnement, "abonnement"){
*PK(abonnement_id) : INT
*date_debut : DATE
*date_fin : DATE
*statut : varchar(30)
*FK(membre_id) : INT
*FK(typeAbonnement_id) : INT
}

TABLE(paiement, "paiement"){
*PK(paiement_id) : INT
*montant : DECIMAL(10,2) 
*date_paiement : DATE
*mode_de_paiement : VARCHAR(30)
*statut : VARCHAR(30)
*FK(abonnement_id) : INT
}

TABLE(instructeur, "instructeur"){
*PK(instructeur_id) : INT
*nom : VARCHAR(20)
*prenom : VARCHAR(20)
*courriel : VARCHAR(100)
*telephone : VARCHAR(20)
specialite : VARCHAR(100)
}

TABLE(activite, "activite"){
*PK(activite_id) : INT
*nom : VARCHAR(100)
description : TEXT
niveau : VARCHAR(30)
}

TABLE(instructeur_activite, "instructeur_activite"){
*PK(FK(instructeur_id)) : INT
*PK(FK(activite_id)) : INT
}

TABLE(seance, "seance"){
*PK(seance_id) : INT
*date_seance : DATE
*heure_debut : TIME
*heure_fin : TIME
*capacite_max : INT
*FK(activite_id) : INT
*FK(instructeur_id) : INT
}

TABLE(inscription_seance, "inscription_seance"){
*PK(inscription_id) : INT
*date_inscription : DATETIME
*statut : VARCHAR(30)
*FK(membre_id) : INT
*FK(seance_id) : INT
}

TABLE(equipement, "equipement"){
*PK(equipement_id) : INT
*nom : VARCHAR(100)
*categorie : VARCHAR(50)
*etat : VARCHAR(30)
*quantite_disponible : INT
}

TABLE(reservation_equipement, "reservation_equipement"){
*PK(reservation_id) : INT
*date_reservation : DATE
*heure_debut : TIME
*heure_fin : TIME
*statut : VARCHAR(30)
*FK(membre_id) : INT
*FK(equipement_id) : INT
}

' Relations (PK -> FK)
membre "1" -- "1..*" abonnement : membre_id >
typeAbonnement "1" -- "1..*" abonnement : typeAbonnement_id >
abonnement "1" -- "1..*" paiement : abonnement_id >

instructeur "1" -- "0..*" instructeur_activite : instructeur_id >
activite "1" -- "0..*" instructeur_activite : activite_id >

activite "1" -- "0..*" seance : activite_id >
instructeur "1" -- "0..*" seance : instructeur_id >

membre "1" -- "0..*" inscription_seance : membre_id >
seance "1" -- "0..*" inscription_seance : seance_id >

membre "1" -- "0..*" reservation_equipement : membre_id >
equipement "1" -- "0..*" reservation_equipement : equipement_id >

@enduml
```