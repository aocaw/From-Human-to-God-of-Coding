drop database if exists FilmDB;
create database if not exists FilmDB;
use FilmDB;

create table Film(
    id_film int auto_increment primary key,
    titre varchar(150),
    duree smallint,
    resume text,
    annee smallint
);
create table Genre(
    id_genre int auto_increment primary key,
    libelle varchar(150)
);
create table Realisateur(
    id_realisateur int auto_increment primary key,
    nom varchar(150),
    prenom varchar(150)
);
create table Acteur(
    id_acteur int auto_increment primary key,
    nom varchar(150),
    prenom varchar(150),
    date_naissance date
);
create table Nationalite(
    id_nationalite int auto_increment primary key,
    nom varchar(150)
);
create table GenreFilm(
    id_film int,
    id_genre int,
    foreign key (id_film) references Film(id_film),
    foreign key (id_genre) references Genre(id_genre)
);
create table creer(
    id_film int,
    id_realisateur int,
    foreign key (id_film) references Film (id_film),
    foreign key (id_realisateur) references Realisateur(id_realisateur)
);
create table Casting(
    id_film int,
    id_acteur int,
    foreign key (id_film) references Film(id_film),
    foreign key (id_acteur) references Acteur(id_acteur)
);
create table posseder(
    id_acteur int,
    id_nationalite int,
    foreign key (id_acteur) references Acteur(id_acteur),
    foreign key (id_nationalite) references Nationalite(id_nationalite) 
);

alter table Casting add (
    role enum("Premier", "Second", "Troisième")
);


drop table posseder;
drop table Nationalite;

alter table Genre modify libelle varchar(255);