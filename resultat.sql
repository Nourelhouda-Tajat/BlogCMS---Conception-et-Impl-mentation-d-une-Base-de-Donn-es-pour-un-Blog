-- Q1: Création d'un nouvel utilisateur
INSERT INTO utilisateur (userName, email, userPassword, role)
VALUES
("jdupont","jean.dupont@email.com","$2y$10$eOu8F1pC4zT7RmMwJqLhU.O7zZ9k9o6e5d4c3b2a1YxWvUvT","editor");

-- Q2: Récupération d'articles
SELECT title, created_at,status FROM article;

-- Q3: Modification de statut
INSERT INTO article(title, content, created_at, updated_at, id_user, id_categoy,status, view_count)
VALUES
("Les Bases de la Pâtisserie Française","Apprenez les techniques fondamentales de la pâtisserie...","2023-05-02 14:10:00","2024-05-03 16:40:00",20,4,"draft",0);

UPDATE article SET status="achieved" WHERE status="draft" AND YEAR(created_at) <'2024';

-- Q4: Nettoyage des commentaires
INSERT INTO commentaire(content, created_at, id_article,status, id_user)
VALUES
("comment article  !","2020-09-21 12:30:00",1,"spam",2);
DELETE FROM commentaire WHERE status='spam' AND DATEDIFF(NOW(), created_at) > 365;

-- Q5: Filtrage temporel
INSERT INTO article(title, content, created_at, updated_at, id_user, id_categoy,status, view_count) 
VALUES
("Les Bases de la langue Française","Apprenez les techniques fondamentales de la langue ...","2024-12-22 14:10:00","2024-12-23 16:40:00",20,4,"published",0);
SELECT * FROM article WHERE DATE(created_at)>'2024-12-01' AND status='published';
---supp add article null pour user invité  dans commentaire <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

-- Q6: Tri chronologique
SELECT * FROM utilisateur 
ORDER BY created_at;

-- Q7: Articles récents 
SELECT title,created_at FROM article
ORDER BY created_at LIMIT 5;

-- Q8: Rôles uniques
SELECT DISTINCT role FROM utilisateur;

-- Q9: Articles par catégorie et statut
SELECT * FROM article WHERE id_categoy=1 AND status="published" OR status="draft";

-- Q10:  Commentaires par période
INSERT INTO commentaire(content, created_at, id_article,status, id_user)
VALUES
("SUPER cotent","2024-12-9 12:30:00",1,"spam",2);
SELECT * FROM commentaire WHERE date(created_at) BETWEEN '2024-12-01' AND '2024-12-15';

-- Q11: Articles par catégories multiples
SELECT * FROM article WHERE id_categoy IN (SELECT ID_Category FROM category WHERE name_category IN ('Mode','Cuisine','Santé'));

-- Q12: Recherche par email
SELECT * FROM utilisateur WHERE email LIKE "%@gmail.com";

-- Q13: Statistique articles
-- Compter le nombre total d'articles publiés
SELECT COUNT(*) FROM article WHERE status ='published';

-- Q14:  COUNT() avec GROUP BY - Articles par catégorie
SELECT id_categoy, COUNT(*) FROM article GROUP BY id_categoy;

-- Q15: AVG() - Longueur moyenne des articles
SELECT AVG(LENGTH(content)) FROM article WHERE status='published';

-- Q16: MAX()/MIN() - Dates extrêmes
-- dernier article publié
SELECT MAX(created_at) FROM article;
SELECT title, created_at FROM article WHERE created_at = (SELECT MAX(created_at) FROM article);

-- premier commentaire du système
SELECT MIN(created_at) FROM commentaire;
SELECT content, created_at FROM commentaire WHERE created_at=(SELECT MIN(created_at) FROM commentaire);

-- Q17: Total des vues
SELECT SUM(view_count) AS Total FROM article;
