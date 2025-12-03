CREATE DATABASE qodex;
Use qodex;
CREATE TABLE utilisateurs(
 id_utilisateur INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
 nom VARCHAR(50),
 email VARCHAR(300) UNIQUE,
 motdepasse VARCHAR(300) NOT NULL,
 role_user ENUM('etudiant','enseignant') NOT NULL DEFAULT 'etudiant' 
);

CREATE TABLE categories(
 id_categorie INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
 nom_categorie VARCHAR(100) NOT NULL
);








INSERT INTO Utilisateurs (nom, email, motdepasse, role_user) VALUES
('Amina El Haddad', 'amina@qodex.com', 'hashedpass1', 'enseignant'),
('Youssef Karim', 'youssef@qodex.com', 'hashedpass2', 'enseignant'),
('Salma Benali', 'salma@qodex.com', 'hashedpass3', 'etudiant'),
('Omar Idrissi', 'omar@qodex.com', 'hashedpass4', 'etudiant'),
('Karim Malki', 'karim@qodex.com', 'hashedpass5', 'etudiant'),
('Aya El Fassi', 'aya@qodex.com', 'hashedpass6', 'etudiant');

INSERT INTO Quiz (titre_quiz, description, id_categorie, id_enseignant, duree_minutes) VALUES
('Algèbre Linéaire', 'Matrices et vecteurs', 1, 1, 45),
('Programmation JS', 'Bases du JavaScript moderne', 2, 2, 30),
('Seconde Guerre Mondiale', 'Événements importants', 3, 1, 40),
('Énergie et Mouvement', 'Concepts fondamentaux', 4, 2, 50);

INSERT INTO Categories (nom_categorie) VALUES
('Mathématiques'),
('Informatique'),
('Histoire'),
('Physique');

INSERT INTO questions(text_question,reponse_correcte,points,id_quiz) VALUES
('Qu’est-ce qu’un vecteur ?', 'Objet défini par une direction et une norme', 10, 1),
('Définir une matrice.', 'Tableau de nombres organisés en lignes et colonnes', 15, 1),
('Que signifie let en JS ?', 'Déclare une variable modifiable', 5, 2),
('Quelle méthode transforme JSON en objet JS ?', 'JSON.parse()', 10, 2),
('Quelle année marque la fin de la guerre ?', '1945', 10, 3),
('Qui était Winston Churchill ?', 'Premier ministre du Royaume-Uni', 15, 3),
('Formule de l’énergie cinétique ?', 'Ec = 1/2 m v^2', 10, 4),
('Unité du travail en physique ?', 'Joule', 5, 4);

--1 : Ajouter un nouveau quiz créé par un enseignant
INSERT INTO Resultats (score, date_passage, id_etudiant, id_quiz) VALUES
(75, '2025-01-10 14:00:00', 3, 1),
(50, '2025-01-14 10:30:00', 4, 1),
(90, '2025-02-01 09:15:00', 5, 2),
(45, '2025-02-03 11:00:00', 3, 2),
(60, '2025-02-04 13:00:00', 6, 3),
(85, '2025-02-10 16:20:00', 4, 3),
(30, '2025-02-12 15:00:00', 5, 3),
(95, '2025-02-20 09:45:00', 6, 4),
(55, '2025-02-21 10:10:00', 3, 4);

--2 : Modifier la durée d'un quiz existant
UPDATE quiz
SET duree_minutes = 43 
WHERE id_quiz = 4;

--3 : afficher tous les utilisateurs
SELECT * FROM utilisateurs;

--4 : Afficher uniquement les noms et emails des utilisateurs
SELECT nom,email FROM utilisateurs;

--5 :  Afficher tous les quiz
SELECT * FROM quiz;

-- 6 : Afficher uniquement les titres des quiz
SELECT titre_quiz FROM quiz;

--7 : Afficher toutes les catégories
SELECT * FROM categories;

--8 : Afficher les utilisateurs qui sont enseignants
SELECT * FROM utilisateurs 
WHERE role_user = 'enseignant';

--9 : Afficher les utilisateurs qui sont étudiants
SELECT * FROM utilisateurs 
WHERE role_user = 'etudiant';

--10 : Afficher les quiz de durée supérieure à 30 minutes
SELECT * FROM quiz 
WHERE duree_minutes > 30;

--11 : Afficher les quiz de durée inférieure ou égale à 45 minutes
SELECT * FROM quiz 
WHERE duree_minutes <= 45;

--12 : Afficher les questions valant plus de 5 points
SELECT * FROM questions 
WHERE points > 5;

--13 : Afficher les quiz de durée entre 20 et 40 minutes
SELECT * FROM quiz 
WHERE duree_minutes BETWEEN 20 AND 40;

--14 : Afficher les résultats avec un score supérieur ou égal à 60
SELECT * FROM resultas 
WHERE score >= 60;

--15 : Afficher les résultats avec un score inférieur à 50
SELECT * FROM resultas 
WHERE score < 50;

--16 : Afficher les questions valant entre 5 et 15 points
SELECT * FROM questions 
WHERE points BETWEEN 5 AND 15;

--17 : Afficher les quiz créés par l'enseignant avec id_enseignant = 1
SELECT * FROM quiz 
WHERE id_enseignant = 1;

--18 : Afficher tous les quiz triés par durée (du plus court au plus long)
SELECT * FROM quiz 
ORDER BY duree_minutes;

--19 : Afficher tous les résultats triés par score (du plus élevé au plus faible)
SELECT * FROM resultas 
ORDER BY score;

--20 : Afficher les 5 meilleurs scores
SELECT * FROM resultas 
ORDER BY score DESC 
LIMIT 5;

--21 : Afficher les questions triées par points (du plus faible au plus élevé)
SELECT * FROM questions
ORDER BY points;

--22 : Afficher les 3 derniers résultats (triés par date_passage décroissante)
SELECT * FROM resultas
ORDER BY date_passage DESC
LIMIT 3;

--23 : Afficher le nom de chaque quiz avec sa catégorie
SELECT titre_quiz,nom_categorie 
FROM quiz
JOIN categories 
ON quiz.id_categorie=categories.id_categorie