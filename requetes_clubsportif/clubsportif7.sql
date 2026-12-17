select mode_de_paiement,
count(*) as nb_paiements,
max(montant) as montant_max,
min(montant) as montant_min,
avg(montant) as montant_moyen
from paiement
where statut = 'payé'
group by mode_de_paiement
order by montant_moyen desc;