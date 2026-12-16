create database bibliotech;
use bibliotech;
create table Adherents (
    id_adherent int PRIMARY KEY AUTO_INCREMENT ,
    nom varchar(100)not null,
    prenom varchar(100) not null,
    email varchar(150) not null unique,
    telephone varchar(10) not null,
    statut ENUM("actif","suspendu") default "actif" not null,
    date_inscription date not null
);
create table ouvrage(
    id_ouvrage int PRIMARY KEY AUTO_INCREMENT ,
    titre varchar(100) not null,
    auteur varchar(50) not null,
    annee_publication SMALLINT UNSIGNED  not null ,
    isbn  varchar(15) not null UNIQUE,
    nombre_exemplaires int not null  check(nombre_exemplaires>=1)
   
);

create table prets(
    id_pret int  PRIMARY KEY AUTO_INCREMENT ,
    id_adherent  int not null ,
    id_ouvrage int not null,
    date_sortie date not null,
    date_retour_prevue date not null ,
    date_retour_reelle date,
    FOREIGN KEY (id_adherent) REFERENCES adherents(id_adherent) ON DELETE RESTRICT,
    FOREIGN KEY (id_ouvrage) REFERENCES ouvrage(id_ouvrage) ON DELETE RESTRICT,
    CHECK (date_retour_prevue >= date_sortie),
    CHECK (date_retour_reelle IS NULL OR date_retour_reelle >= date_sortie)  
);

create table categories(
    id_categorie int PRIMARY KEY auto_increment ,
    libelle varchar(20) not null unique ,
    description varchar(150) 
);

create table ouvrage_categories(
    id_ouvrage int not null ,
    id_categorie int not null,
    FOREIGN KEY(id_categorie) REFERENCES categories(id_categorie) on delete CASCADE,
    FOREIGN KEY(id_ouvrage) REFERENCES ouvrage(id_ouvrage) on delete CASCADE,
    PRIMARY KEY(id_ouvrage,id_categorie)
    );