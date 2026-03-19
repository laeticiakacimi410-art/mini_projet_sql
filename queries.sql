-- 1. Afficher les étudiants avec leurs cours -- 
SELECT e.nom AS etudiant, c.nom AS cours
FROM Etudiant e
JOIN Inscription i ON e.id = i.etudiant_id
JOIN Cours c ON c.id = i.cours_id;

-- 2. Nombre de cours par étudiant
SELECT e.nom, COUNT(i.cours_id) AS nb_cours
FROM Etudiant e
LEFT JOIN Inscription i ON e.id = i.etudiant_id
GROUP BY e.nom;

-- 3. Étudiants inscrits au cours SQL
SELECT e.nom
FROM Etudiant e
JOIN Inscription i ON e.id = i.etudiant_id
JOIN Cours c ON c.id = i.cours_id
WHERE c.nom = 'SQL';