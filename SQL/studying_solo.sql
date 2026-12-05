drop database if exists solo1;
create databse if not exists solo1;
use solo1;

create table eleve(
    id_eleve int auto_increment primary key,
    nom varchar(150) not null,
    prenom varchar(150) not null,
    classe enum("CFC30","CFC20") not null
);
create table voiture(
    id_voiture int auto_increment primary key, 
    modele enum("bmw", "audi") not null,
    plaque varchar(150)
);

insert into eleve (nom, prenom, classe)
("Marques", "Noah", "CFC30");

insert into voiture (modele, plaque)
("bmw", "WK-AWI918-12"),
("audi", "ERTQ-QUQ19");
