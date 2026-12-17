select i.instructeur_id, i.prenom, i.nom
from instructeur i
	left join instructeuractivite ia on i.instructeur_id = ia.instructeur_id
group by i.instructeur_id, i.prenom, i.nom
having count(ia.activite_id) = 0;
