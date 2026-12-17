select m.membre_id, m.prenom || ' ' || m.nom as membre, 
coalesce(sum(p.montant), 0) as total_paye,
rank() over (order by coalesce(sum(p.montant), 0) desc) as rang_depenses
from membre m
left join abonnement ab on m.membre_id = ab.membre_id
left join paiement p on ab.abonnement_id = p.abonnement_id and  p.statut = 'payé'
group by m.membre_id, m.prenom, m.nom
order by rang_depenses asc, m.nom asc;
