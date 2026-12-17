select niveau, count(*) as nbr_activites
from activite
group by niveau
order by nbr_activites desc;
