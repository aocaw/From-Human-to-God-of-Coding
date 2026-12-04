drop database if exists Gestion_vehicule;
create database if not exists Gestion_vehicule ;
use Gestion_vehicule;

create table gvoiture(
    id_gvoiture int auto_increment primary key,
    marque enum("BMW", "FIAT", "TESLA") not null,
    model varchar(60) not null,
    annee date not null,
    couleur varchar(80),
    kilometres decimal(8, 3)
);

create table proprietaire(
    id_proprietaire int auto_increment primary key,
    nom varchar(100),
    tel varchar(50) not null,
    permis varchar(60)
);

create table proprietaire_voiture(
    id_voiture int auto_increment primary key,
    id_proprietaire int,
    prix decimal(50, 4) not null
);

alter table proprietaire_voiture add (
    foreign key (id_proprietaire) references proprietaire(id_proprietaire)
);

alter table proprietaire_voiture add (
    foreign key (id_voiture) references gvoiture(id_gvoiture)
);
alter table proprietaire add(
    adresse varchar(30)
);
alter table gvoiture drop couleur;

create table couleur(
    id_couleur int auto_increment primary key,
    nom varchar(150)
);
alter table gvoiture add (
    id_couleur int,
    foreign key (id_couleur) references couleur(id_couleur)
);
alter table couleur rename to option;

alter table option change id_couleur
    id_option int auto_increment;
