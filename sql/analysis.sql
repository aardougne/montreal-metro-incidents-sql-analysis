--Création de la table pour les incidents de métro.
CREATE TABLE incidents_metro (
    numero_incident            VARCHAR2(20),
    type_incident              VARCHAR2(100),
    cause_primaire             VARCHAR2(100),
    cause_secondaire           VARCHAR2(100),
    symptome                   VARCHAR2(200),
    ligne                      VARCHAR2(50),
    numero_tournee             VARCHAR2(10),
    heure_incident             VARCHAR2(20),
    heure_reprise              VARCHAR2(20),
    incident_minutes           VARCHAR2(50),
    vehicule                   VARCHAR2(50),
    porte_voiture              VARCHAR2(50),
    type_materiel              VARCHAR2(100),
    code_lieu                  VARCHAR2(100),
    dommage_materiel           VARCHAR2(50),
    kfs                        VARCHAR2(10),
    porte                      VARCHAR2(10),
    urgence_metro              VARCHAR2(10),
    cat                        VARCHAR2(10),
    evacuation                 VARCHAR2(10),
    annee_civile               NUMBER,
    annee_civile_mois          VARCHAR2(10),
    mois_calendrier            VARCHAR2(20),
    jour_du_mois               NUMBER,
    jour_semaine               NUMBER,
    jour_calendaire            VARCHAR2(20)
);

--Petit test pour voir si SQLloader a bien fonctionné.
SELECT COUNT(*) FROM incidents_metro;


--Voici 12 requêtes intéressantes par rapport à notre table d'incidents de métro.
--1. Trouver le nombre total d'incidents dans le réseau de métro
SELECT COUNT(*) AS nombre_total_incidents
FROM incidents_metro;

--2. Trouver le nombre d'incidents par type d'incident.
SELECT type_incident, COUNT(*) AS nombre_incidents
FROM incidents_metro
GROUP BY type_incident
ORDER BY nombre_incidents DESC;

--3. Trouver le nombre d'incidents par ligne de métro.
SELECT ligne, COUNT(*) AS nombre_incidents
FROM incidents_metro
GROUP BY ligne
ORDER BY nombre_incidents DESC;

--4. Trouver le nombre d'incidents par cause primaire.
SELECT cause_primaire, COUNT(*) AS nombre_incidents
FROM incidents_metro
GROUP BY cause_primaire
ORDER BY nombre_incidents DESC;

--5. Trouver le nombre d'incidents par année.
SELECT annee_civile, COUNT(*) AS nombre_incidents
FROM incidents_metro
GROUP BY annee_civile
ORDER BY annee_civile;

--6. Trouver le nombre d'incidents par mois (toutes années confondues).
SELECT mois_calendrier, COUNT(*) AS nombre_incidents
FROM incidents_metro
GROUP BY mois_calendrier
ORDER BY nombre_incidents DESC;

--7. Trouver le nombre d'incidents par jour de la semaine.
SELECT jour_semaine, COUNT(*) AS nombre_incidents
FROM incidents_metro
GROUP BY jour_semaine
ORDER BY jour_semaine;

--8. Trouver le nombre d'incidents où une urgence métro a été déclarée.
SELECT COUNT(*) AS nombre_urgences
FROM incidents_metro
WHERE urgence_metro = '1';

--9. Trouver le nombre d'incidents où une évacuation a été nécessaire.
SELECT COUNT(*) AS nombre_evacuations
FROM incidents_metro
WHERE evacuation = '1';

--10. Trouver le nombre d'incidents par symptôme pour chaque ligne de métro.
SELECT ligne, symptome, COUNT(*) AS nombre_incidents
FROM incidents_metro
GROUP BY ligne, symptome
ORDER BY ligne, nombre_incidents DESC;

--11. Trouver le nombre d'incidents par symptôme.
SELECT symptome, COUNT(*) AS nombre_incidents
FROM incidents_metro
GROUP BY symptome
ORDER BY nombre_incidents DESC;

--12. Trouver le nombre d'incidents par année et par mois.
SELECT annee_civile, mois_calendrier, COUNT(*) AS nombre_incidents
FROM incidents_metro
GROUP BY annee_civile, mois_calendrier
ORDER BY annee_civile, mois_calendrier;






