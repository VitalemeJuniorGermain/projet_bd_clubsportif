select a.activite_id, a.nom, a.niveau
from activite a
left join  instructeurActivite ia on  a.activite_id = ia.activite_id
where ia.instructeur_id is null;