create database bibliotech;
use bibliotech;
create table Adherents (
    id_adherent PRIMARY KEY AUTO_INCREMENT ,
    nom varchar(100),
    prenom varchar(100),
    email varchar(150),
    telephone varchar(10),
    statut ENUM("actif","suspendu") default "actif",
    date_inscription date 
)