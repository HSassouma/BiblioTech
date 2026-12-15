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
create table ouvrage(
    id_ouvrage PRIMARY KEY AUTO_INCREMENT ,
    titre varchar(100),
    auteur varchar(50),
    annee_publication year ,
    isbn UNIQUE varchar(15) not null,
    nombre_exemplaires int 
)