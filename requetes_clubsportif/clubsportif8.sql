select m.membre_id,
m.prenom || ' ' || m.nom as membre,
count(ins.seance_id) as nb_inscriptions
from inscriptionSeance ins
right join membre m on ins.membre_id = m.membre_id
group by m.membre_id, m.prenom, m.nom
order by nb_inscriptions desc, m.nom asc;