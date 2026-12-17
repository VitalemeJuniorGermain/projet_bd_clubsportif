select a.nom as activite, s.seance_id, count(ins.membre_id) as total_inscriptions
from activite a inner join seance s on a.activite_id = s.activite_id
left join inscriptionSeance ins on  s.seance_id = ins.seance_id
group by a.nom, s.seance_id 
having count(ins.membre_id) >= (
select avg(nb)
from (
select count(*) as nb
from inscriptionSeance
group by seance_id
)sous_comptage
)
order by total_inscriptions desc;