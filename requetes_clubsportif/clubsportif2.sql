select i.instructeur_id, i.prenom, i.nom 
from activite a
inner join instructeurActivite ia on a.activite_id = ia.activite_id
inner join instructeur i on ia.instructeur_id = i.instructeur_id
where a.nom = 'Basketball';
