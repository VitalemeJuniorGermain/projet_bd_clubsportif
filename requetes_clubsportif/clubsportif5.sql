select s.seance_id, s.date_seance, s.heure_debut, a.nom as activite, a.niveau, i.prenom || ' ' || i.nom as instructeur
from seance s
inner join activite a on s.activite_id = a.activite_id
inner join instructeur  i on s.instructeur_id = i.instructeur_id
order by a.niveau desc, s.seance_id asc;