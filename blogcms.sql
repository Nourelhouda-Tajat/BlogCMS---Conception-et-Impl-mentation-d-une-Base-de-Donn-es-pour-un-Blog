CREATE DATABASE blogcms;
use blogcms;


CREATE TABLE category(
	ID_Category int AUTO_INCREMENT PRIMARY KEY,
    name_category varchar(50) NOT NULL UNIQUE,
    description varchar(80)
);
INSERT INTO category(name_category,description)
VALUES
('Technologie',"Actualités, tutoriels et analyses sur les nouvelles technologies"),
('Santé',"Conseils santé, bien-être et médecine préventive"),
('Voyage',"Récits de voyage, guides pratiques et conseils touristiques"),
('Cuisine',"Recettes, techniques culinaires et astuces de cuisine"),
('Sport', "Actualités sportives, conseils d'entraînement et nutrition"),
('Éducation', "Pédagogie, conseils d'apprentissage et innovations éducatives"),
('Finance', "Gestion budgétaire, investissements et actualités économiques"),
('Mode',"Tendances, conseils style et actualités de la mode");




CREATE TABLE utilisateur(
    id_user int AUTO_INCNOTREMENT PRIMARY KEY,
	email varchar(100) NOT NULL UNIQUE ,
    userName varchar(80) NOT NULL UNIQUE,
    userPassword varchar(255) NOT NULL,
    role varchar(20)  NULL,
    created_at DATETIME NOT NULL
);
ALTER TABLE utilisateur
MODIFY COLUMN created_at DATETIME DEFAULT NOW();
INSERT INTO utilisateur (userName, email, userPassword, role, created_at)
VALUES
('admin_blog','admin@blogcms.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','admin','2024-01-15 10:00:00'),
('marie_dubois','marie.dubois@email.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-02-10 11:30:00'),
('pierre_leroy','pierre.leroy@gmail.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-02-15 09:15:00'),
('sophie_martin','sophie.martin@protonmail.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-03-01 14:20:00'),
('jean_dupont','jean.dupont@yahoo.fr','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-03-10 16:45:00'),
('lucie_bernard','lucie.bernard@email.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-03-15 08:00:00'),
('thomas_petit','thomas.petit@gmail.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-03-20 10:30:00'),
('julie_roux','julie.roux@blogcms.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','admin','2024-04-01 12:00:00'),
('marc_vincent','marc.vincent@yahoo.fr','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-04-05 15:45:00'),
('isabelle_leroy','isabelle.leroy@gmail.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-04-10 18:20:00'),
('david_morel','david.morel@email.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-04-15 09:30:00'),
('caroline_duval','caroline.duval@blogcms.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','admin','2024-05-02 14:10:00'),
('nicolas_lambert','nicolas.lambert@gmail.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-05-10 11:45:00'),
('elodie_garnier','elodie.garnier@email.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-05-20 16:30:00'),
('antoine_chevalier','antoine.chevalier@yahoo.fr','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-06-01 08:15:00'),
('clara_royer','clara.royer@protonmail.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-06-10 10:40:00'),
('quentin_menard','quentin.menard@blogcms.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','admin','2024-06-15 13:25:00'),
('amelie_colin','amelie.colin@email.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-07-03 17:50:00'),
('vincent_gauthier','vincent.gauthier@protonmail.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-07-12 12:05:00'),
('marine_lebrun','marine.lebrun@gmail.com','$2y$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW','author','2024-07-20 15:20:00');





CREATE TABLE article(
	ID_article int AUTO_INCREMENT PRIMARY KEY,
    title varchar(200) NOT NULL,
    content text NOT NULL,
    created_at DATETIME NOT NULL,
    updated_at DATETIME ,
    id_user int,
    id_categoy int,
    status varchar(20),
    view_count int DEFAULT 0,
    FOREIGN KEY (id_user) REFERENCES utilisateur(id_user),
    FOREIGN KEY (id_categoy) REFERENCES category(ID_Category)
);
INSERT INTO article(title, content, created_at, updated_at, id_user, id_categoy,status, view_count)
VALUES
("Les Nouvelles Tensions Technologiques en 2024","Explorez les technologies émergentes qui vont transformer notre quotidien cette année...","2024-02-20 10:00:00","2024-02-21 11:00:00",3,1,"published",1245),
("Comment Maintenir une Bonne Santé au Travail","Des conseils pratiques pour préserver votre santé physique et mentale...","2024-02-25 14:30:00","2024-02-25 14:30:00",4,2,"published",876),
("Les 10 Destinations à Visiter Absolument en 2024","Découvrez les destinations qui vont marquer l'année 2024...","2024-03-05 09:15:00","2024-03-06 10:30:00",5,3,"draft",0),
("Recette du Gâteau au Chocolat Fondant","Une recette simple et rapide pour un gâteau au chocolat irrésistible...","2024-03-10 16:45:00","2024-03-11 08:30:00",6,4,"published",2345),
("Préparation Marathon : Guide Complet du Débutant","Tout ce qu'il faut savoir pour préparer son premier marathon...","2024-03-15 08:00:00","2024-03-16 09:15:00",9,5,"published",1567),
("Apprendre à Coder en 6 Mois : Mon Parcours","Comment j'ai appris la programmation web en moins de 6 mois...","2024-03-20 10:30:00","2024-03-21 11:45:00",11,6,"published",3210),
("Investir dans la Cryptomonnaie en 2024","Guide pour débutants sur les opportunités et risques...","2024-04-01 12:00:00","2024-04-02 13:30:00",13,7,"published",1890),
("Les Tendances Mode Printemps-Été 2024","Découvrez les must-have de la saison prochaine...","2024-04-05 15:45:00","2024-04-06 16:20:00",15,8,"published",943),
("Les Avantages du Télétravail pour la Productivité","Comment le travail à distance peut booster vos performances...","2024-04-10 18:20:00","2024-04-11 10:15:00",18,1,"published",1123),
("Les Superaliments pour Renforcer l'Immunité","10 aliments à intégrer dans votre alimentation pour être en forme...","2024-04-15 09:30:00","2024-04-16 14:20:00",16,2,"published",765),
("Voyager en Solo : Mes Conseils Sécurité","Guide pratique pour voyager seul en toute sécurité...","2024-04-20 11:45:00","2024-04-21 09:30:00",19,3,"published",890),
("Les Bases de la Pâtisserie Française","Apprenez les techniques fondamentales de la pâtisserie...","2024-05-02 14:10:00","2024-05-03 16:40:00",20,4,"draft",0),
("Yoga pour Débutants : Programme sur 30 Jours","Un programme progressif pour découvrir le yoga...","2024-05-10 11:45:00","2024-05-11 12:30:00",5,5,"published",654),
("Les Méthodes d'Apprentissage des Langues Efficaces","Comparatif des différentes approches pour apprendre une langue...","2024-05-20 16:30:00","2024-05-21 17:15:00",6,6,"published",432),
("Économiser pour Son Premier Achat Immobilier","Stratégies pour constituer son apport personnel...","2024-06-01 08:15:00","2024-06-02 10:20:00",9,7,"published",987),
("Le Style Minimaliste : Less is More","Comment adopter une garde-robe minimaliste et élégante...","2024-06-10 10:40:00","2024-06-11 11:50:00",11,8,"published",543),
("Introduction à l'Intelligence Artificielle","Comprendre les bases de l'IA et ses applications...","2024-06-15 13:25:00","2024-06-16 14:30:00",13,1,"published",1876),
("La Méditation pour Réduire le Stress","Techniques de méditation accessibles à tous...","2024-07-03 17:50:00","2024-07-04 18:45:00",15,2,"draft",0),
("Voyager avec un Petit Budget","Astuces pour voyager sans se ruiner...","2024-07-12 12:05:00","2024-07-13 13:10:00",16,3,"published",765),
("Les Plats Typiques de la Cuisine Marocaine","Découverte des saveurs et traditions culinaires du Maroc...","2024-07-20 15:20:00","2024-07-21 16:25:00",18,4,"published",1098),
("Préparation Physique pour le Ski","Conseils pour se préparer avant la saison de ski...","2024-08-01 09:30:00","2024-08-02 10:35:00",19,5,"draft",0),
("Les Outils Numériques pour l'Éducation","Les meilleures applications pour apprendre et enseigner...","2024-08-10 14:45:00","2024-08-11 15:50:00",20,6,"published",876),
("Comprendre les Marchés Boursiers","Guide pour débutants en bourse...","2024-08-20 11:20:00","2024-08-21 12:25:00",3,7,"published",654),
("Le Style Casual Chic au Bureau","Comment être élégant tout en restant confortable...","2024-09-01 16:30:00","2024-09-02 17:35:00",4,8,"published",432),
("La Sécurité Informatique pour les Particuliers","Protégez vos données et votre vie privée en ligne...","2024-09-10 08:15:00","2024-09-11 09:20:00",5,1,"published",1567),
("L'Importance du Sommeil pour la Santé","Comment améliorer la qualité de son sommeil...","2024-09-20 10:25:00","2024-09-21 11:30:00",6,2,"published",765),
("Les Plus Beaux Villages de France","Découverte des villages classés parmi les plus beaux de France...","2024-10-01 14:35:00","2024-10-02 15:40:00",9,3,"published",987),
("Les Techniques de Cuisson Santé","Cuire ses aliments tout en préservant les nutriments...","2024-10-10 16:45:00","2024-10-11 17:50:00",11,4,"published",543),
("Le CrossFit : Avantages et Risques","Analyse complète de cette discipline sportive...","2024-10-20 12:55:00","2024-10-21 13:00:00",13,5,"published",876),
("Apprendre par le Jeu : La Ludopédagogie","Utiliser le jeu comme outil d'apprentissage...","2024-11-01 09:05:00","2024-11-02 10:10:00",15,6,"published",654);





 
CREATE TABLE commentaire(
	ID_comment int AUTO_INCREMENT PRIMARY KEY,
    content text NOT NULL,
    created_at datetime NOT NULL,
    id_article int,
    status varchar(20) CHECK (status IN ('approved','pending','spam')),
    id_user int NULL,
    FOREIGN KEY (id_article) REFERENCES article(ID_article),
    FOREIGN KEY (id_user) REFERENCES utilisateur(id_user)
);

INSERT INTO commentaire(content, created_at, id_article,status, id_user)
VALUES
("Excellent article, très bien documenté !","2024-02-21 12:30:00",1,"approved",2),
("Je ne suis pas tout à fait d'accord sur certains points.","2024-02-22 15:45:00",1,"approved",4),
("Cela m'a beaucoup aidé, merci pour ces conseils.","2024-02-25 16:00:00",2,"approved",5),
("Très bel article, les photos sont magnifiques !","2024-02-26 10:15:00",3,"pending",9),
("Je trouve que certains conseils sont dangereux.","2024-02-27 14:20:00",4,"spam",12),
("Parfait pour les débutants comme moi, merci !","2024-02-28 11:30:00",5,"approved",1),
("Très détaillé, j'ai appris beaucoup de choses.","2024-02-29 09:45:00",6,"approved",15),
("C'est exactement ce que je cherchais, merci !","2024-03-01 13:00:00",7,"approved",8),
("Je ne comprends pas la partie sur les investissements.","2024-03-02 16:15:00",8,"pending",19),
("Super article, j'ai hâte de lire la suite !","2024-03-03 10:30:00",9,"approved",3),
("Les tendances présentées sont déjà dépassées.","2024-03-04 14:45:00",10,"spam",13),
("Je vais essayer la recette ce week-end !","2024-03-05 09:00:00",11,"approved",10),
("Bonnes astuces pour économiser, merci.","2024-03-06 12:15:00",12,"approved",6),
("Le style minimaliste n'est pas pour tout le monde.","2024-03-07 15:30:00",13,"pending",17),
("Très bon tutoriel sur l'IA pour débutants.","2024-03-08 11:45:00",14,"approved",7),
("La méditation a changé ma vie, merci pour l'article.","2024-03-09 09:00:00",15,"approved",14),
("Voyager avec un petit budget c'est possible !","2024-03-10 13:15:00",16,"approved",20),
("Les plats marocains sont délicieux, merci.","2024-03-11 16:30:00",17,"pending",11),
("Je me prépare pour le ski, merci pour les conseils.","2024-03-12 10:45:00",18,"approved",16),
("Quelles applications recommandez-vous pour les enfants ?","2024-03-13 14:00:00",19,"approved",18),
("La bourse me fait peur, merci pour les explications.","2024-03-14 09:15:00",20,"approved",5),
("Je cherche justement un style casual chic, merci !","2024-03-15 12:30:00",21,"pending",14),
("Important de parler de sécurité informatique.","2024-03-16 15:45:00",22,"approved",7),
("Je dors mal, merci pour ces conseils.","2024-03-17 11:00:00",23,"approved",12),
("J'ai visité certains villages, ils sont magnifiques !","2024-03-18 09:15:00",24,"approved",19);