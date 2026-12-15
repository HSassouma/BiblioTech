create database bibliotech;
use bibliotech;
create table Adherents (
    id_adherent int PRIMARY KEY AUTO_INCREMENT ,
    nom varchar(100),
    prenom varchar(100),
    email varchar(150),
    telephone varchar(10),
    statut ENUM("actif","suspendu") default "actif",
    date_inscription date 
)
create table ouvrage(
    id_ouvrage int PRIMARY KEY AUTO_INCREMENT ,
    titre varchar(100),
    auteur varchar(50),
    annee_publication year ,
    isbn UNIQUE varchar(15) not null,
    nombre_exemplaires int 
)

create table prets(
    id_pret int  PRIMARY KEY AUTO_INCREMENT ,
    id_adherent not null int ,
    id_ouvrage not null int ,
    date_sortie date not null,
    date_retour_prevue date not null ,
    date_retour_reelle date not null,
    FOREIGN KEY (id_adherent) REFERENCES adherents(id_adherent) ON DELETE RESTRICT,
    FOREIGN KEY (id_ouvrage) REFERENCES ouvrages(id_ouvrage) ON DELETE RESTRICT  
)

create table categories(
    id_categorie int PRIMARY KEY auto_increment ,
    libelle varchar(20) not null unique ,
    description varchar(150) , 
)

create table ouvrage_categories(
    id_ouvrage int not null ,
    id_categorie int not null,
    FOREIGN KEY(id_categorie) REFERENCES categories(id_categorie) on delete CASCADE,
    FOREIGN KEY(id_ouvrage) REFERENCES ouvrage(id_ouvrage) on delete CASCADE,
    PRIMARY KEY(id_ouvrage,id_categorie)
    )