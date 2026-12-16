-- query 1

use bibliotech;
select nom ,prenom,email from adherents where statut ="actif";

-- query2

select titre, auteur, annee_publication from ouvrage order by annee_publication desc limit 5  ;

-- query3

select adherents.nom,adherents.prenom , prets.date_sortie from prets inner join adherents on adherents.id_adherent=prets.id_adherent ;

-- query4

select prets.id_pret,ouvrage.titre ,prets.date_sortie,prets.date_retour_prevue from ouvrage LEFT JOIN prets on ouvrage.id_ouvrage=prets.id_ouvrage ;

-- query5

select ouvrage.id_ouvrage,ouvrage.titre,count(prets.id_ouvrage) as nombre_prets from ouvrage left join prets on ouvrage.id_ouvrage=prets.id_ouvrage group by ouvrage.id_ouvrage;

-- query6

select ouvrage.id_ouvrage,ouvrage.titre,count(prets.id_ouvrage) as nombre_prets from ouvrage left join prets on ouvrage.id_ouvrage=prets.id_ouvrage group by ouvrage.id_ouvrage HAVING nombre_prets>1;

-- query7

select categories.libelle, avg(ouvrage.nombre_exemplaires) as moyenne_categorie from categories left join ouvrage_categories on categories.id_categorie=ouvrage_categories.id_categorie left join ouvrage on ouvrage_categories.id_ouvrage=ouvrage.id_ouvrage group by  categories.libelle ; 

-- query8

select categories.libelle, sum(ouvrage.nombre_exemplaires) as total_ouvrage_pour_chaque_categorie from categories left join ouvrage_categories on categories.id_categorie=ouvrage_categories.id_categorie left join ouvrage on ouvrage_categories.id_ouvrage=ouvrage.id_ouvrage group by  categories.libelle ; 

-- query9

select concat(adherents.nom," ",adherents.prenom) as nom_complet , ouvrage.titre , prets.date_retour_prevue from adherents inner join prets on adherents.id_adherent=prets.id_adherent inner join ouvrage on prets.id_ouvrage=ouvrage.id_ouvrage  where prets.date_retour_reelle IS NULL  order by date_retour_prevue asc;

-- --query10

-- UPDATE  adherents set statut="suspendu" where id_adherent=5;

-- --query11

-- delete from adherents where id_adherent=10;