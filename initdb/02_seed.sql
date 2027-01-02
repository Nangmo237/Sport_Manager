USE SPORT_MANAGER;

-- Nettoyage des données
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE PARTICIPER;
TRUNCATE TABLE RENCONTRE;
TRUNCATE TABLE JOUEUR;
TRUNCATE TABLE POSTE;
TRUNCATE TABLE EQUIPE;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. Équipes
INSERT INTO EQUIPE (ID_EQUIPE, NOM_EQUIPE, VILLE, STADE) VALUES
    (1, 'CESI Football Club', 'Strasbourg', 'Campus CESI'),
    (2, 'Racing Club de l''Est', 'Metz', 'Stade des Pionniers'),
    (3, 'Olympique Universitaire', 'Nancy', 'Parc des Facultés');

-- 2. Postes
INSERT INTO POSTE (ID_POSTE, LIBELLE_POSTE, POIDS_VITESSE, POIDS_ENDURANCE, POIDS_FORCE, POIDS_TECHNIQUE, SEUIL_MIN) VALUES
    (1, 'Gardien', 10, 15, 25, 50, 60),
    (2, 'Défenseur', 20, 20, 35, 25, 60),
    (3, 'Milieu', 15, 25, 15, 45, 60),
    (4, 'Avant-centre', 35, 15, 20, 30, 60);

-- 3. Joueurs
INSERT INTO JOUEUR (ID_JOUEUR, NOM_JOUEUR, PRENOM_JOUEUR, NUMERO_MAILLOT, VITESSE, ENDURANCE, FORCE_PHYSIQUE, TECHNIQUE, MATCHS_SUSPENSION_BLESSURE, ID_POSTE, ID_EQUIPE) VALUES
    -- Équipe 1
    ( 1, 'Lemoine'   , 'Hugo'     ,  1, 45, 60, 76, 86, 0, 1   , 1),
    ( 2, 'Marchand'  , 'Thibault' , 16, 42, 58, 72, 80, 0, 1   , 1),
    ( 3, 'Traoré'    , 'Bakary'   ,  4, 68, 74, 88, 62, 0, 2   , 1),
    ( 4, 'Moreau'    , 'Antoine'  ,  5, 64, 72, 85, 60, 0, 2   , 1),
    ( 5, 'Fabre'     , 'Clément'  ,  2, 70, 76, 82, 64, 0, 2   , 1),
    ( 6, 'Rousseau'  , 'Mathis'   ,  3, 66, 70, 80, 58, 0, 2   , 1),
    ( 7, 'Dupont'    , 'Lucas'    ,  8, 68, 88, 56, 84, 0, 3   , 1),
    ( 8, 'Gauthier'  , 'Enzo'     ,  6, 65, 86, 58, 80, 0, 3   , 1),
    ( 9, 'Perrot'    , 'Nathan'   , 10, 70, 84, 52, 88, 0, 3   , 1),
    (10, 'Chevalier' , 'Léo'      , 14, 64, 82, 55, 78, 0, 3   , 1),
    (11, 'Benali'    , 'Yanis'    ,  9, 90, 70, 72, 82, 0, 4   , 1),
    (12, 'Laurent'   , 'Maxime'   ,  7, 88, 68, 66, 78, 0, 4   , 1),
    (13, 'Mercier'   , 'Kilian'   , 19, 84, 65, 68, 74, 0, 4   , 1),
    (14, 'Meyer'     , 'Théo'     , 11, 86, 66, 70, 76, 3, 4   , 1), -- Blessé (3 matchs restants)
    (15, 'Petit'     , 'Gabriel'  , 22, 52, 55, 50, 54, 0, NULL, 1), -- Non qualifié (tous scores < 60 %)
    -- Équipe 2
    (16, 'Schmitt'   , 'Julien'   ,  1, 44, 58, 74, 84, 0, 1   , 2),
    (17, 'Weber'     , 'Arthur'   , 30, 40, 56, 70, 78, 0, 1   , 2),
    (18, 'Gomez'     , 'Matéo'    ,  5, 66, 72, 86, 60, 0, 2   , 2),
    (19, 'Bauer'     , 'Valentin' ,  4, 64, 74, 84, 58, 0, 2   , 2),
    (20, 'Vidal'     , 'Paul'     ,  2, 68, 75, 82, 62, 0, 2   , 2),
    (21, 'Humbert'   , 'Axel'     ,  3, 65, 70, 81, 59, 0, 2   , 2),
    (22, 'Klein'     , 'Romain'   , 10, 68, 86, 54, 86, 0, 3   , 2),
    (23, 'Muller'    , 'Baptiste' ,  8, 66, 85, 56, 82, 0, 3   , 2),
    (24, 'Lacroix'   , 'Sacha'    ,  6, 64, 84, 58, 78, 0, 3   , 2),
    (25, 'Renard'    , 'Tom'      , 15, 62, 80, 54, 76, 0, 3   , 2),
    (26, 'Becker'    , 'Noah'     , 18, 67, 83, 55, 80, 2, 3   , 2), -- Blessé (2 matchs restants)
    (27, 'Diallo'    , 'Moussa'   ,  9, 91, 70, 74, 80, 0, 4   , 2),
    (28, 'Fontaine'  , 'Louis'    ,  7, 86, 66, 68, 76, 0, 4   , 2),
    (29, 'Perrin'    , 'Nolan'    , 11, 84, 64, 66, 74, 0, 4   , 2),
    (30, 'Roux'      , 'Éthan'    , 24, 48, 54, 52, 50, 0, NULL, 2), -- Non qualifié (tous scores < 60 %)
    -- Équipe 3
    (31, 'Girard'    , 'Raphaël'  ,  1, 46, 60, 75, 85, 0, 1   , 3),
    (32, 'Bonnet'    , 'Quentin'  , 16, 42, 55, 72, 79, 0, 1   , 3),
    (33, 'André'     , 'Clément'  ,  4, 65, 73, 87, 61, 0, 2   , 3),
    (34, 'Lefèvre'   , 'Simon'    ,  5, 64, 71, 84, 58, 0, 2   , 3),
    (35, 'Mercier'   , 'Jules'    ,  2, 68, 74, 82, 60, 0, 2   , 3),
    (36, 'Colin'     , 'Bastien'  ,  3, 66, 70, 83, 59, 3, 2   , 3), -- Blessé (3 matchs restants)
    (37, 'Blanc'     , 'Samuel'   ,  8, 67, 87, 55, 85, 0, 3   , 3),
    (38, 'Guérin'    , 'Robin'    ,  6, 64, 85, 56, 80, 0, 3   , 3),
    (39, 'Boyer'     , 'Adam'     , 10, 69, 83, 53, 86, 0, 3   , 3),
    (40, 'Garnier'   , 'Malo'     , 14, 62, 81, 54, 77, 0, 3   , 3),
    (41, 'Morel'     , 'Youssef'  ,  9, 89, 69, 72, 81, 0, 4   , 3),
    (42, 'Henry'     , 'Victor'   ,  7, 85, 65, 68, 75, 0, 4   , 3),
    (43, 'Nicolas'   , 'Gabin'    , 11, 83, 64, 67, 73, 0, 4   , 3),
    (44, 'Masson'    , 'Timéo'    , 27, 50, 52, 49, 55, 0, NULL, 3); -- Non qualifié (tous scores < 60 %)

-- 4. Rencontres
INSERT INTO RENCONTRE (ID_RENCONTRE, DATE_RENCONTRE, SCORE_DOMICILE, SCORE_EXTERIEUR, STATUT, ID_EQUIPE_DOMICILE, ID_EQUIPE_VISITEUR) VALUES
    (1, '2026-11-14 15:00:00', 2   , 1   , 'Terminé', 1, 2),
    (2, '2026-11-21 18:00:00', 1   , 1   , 'Terminé', 2, 3),
    (3, '2026-12-05 20:00:00', NULL, NULL, 'À venir', 3, 1),
    (4, '2026-12-12 15:00:00', NULL, NULL, 'À venir', 1, 3);

-- 5. Participations
INSERT INTO PARTICIPER (ID_JOUEUR, ID_RENCONTRE, NOTE_PERFORMANCE, EST_BLESSE, DIFF_VITESSE, DIFF_ENDURANCE, DIFF_FORCE, DIFF_TECHNIQUE) VALUES
    -- Match 1 : CESI Football Club
    ( 1, 1,  7, FALSE,  0,  0,  1,  1),
    ( 3, 1,  8, FALSE,  0,  1,  2,  0),
    ( 4, 1,  7, FALSE,  0,  0,  1,  0),
    ( 5, 1,  6, FALSE,  1,  0,  0,  0),
    ( 6, 1,  6, FALSE,  0,  1,  0,  0),
    ( 7, 1,  8, FALSE,  0,  1,  0,  2),
    ( 8, 1,  7, FALSE,  0,  1,  0,  1),
    ( 9, 1,  8, FALSE,  1,  0,  0,  2),
    (11, 1,  9, FALSE,  2,  0,  1,  1),
    (12, 1,  7, FALSE,  1,  0,  0,  1),
    (14, 1,  4, TRUE ,  0, -1,  0,  0), -- Blessure en match
    -- Match 1 : Racing Club de l'Est
    (16, 1,  6, FALSE,  0,  0,  0,  1),
    (18, 1,  6, FALSE,  0,  0,  1,  0),
    (19, 1,  5, FALSE,  0,  0,  0,  0),
    (20, 1,  6, FALSE,  0,  1,  0,  0),
    (21, 1,  5, FALSE,  0,  0,  0,  0),
    (22, 1,  7, FALSE,  0,  1,  0,  1),
    (23, 1,  6, FALSE,  0,  1,  0,  0),
    (24, 1,  6, FALSE,  0,  0,  0,  1),
    (26, 1,  4, TRUE ,  0, -1,  0,  0), -- Blessure en match
    (27, 1,  8, FALSE,  2,  0,  1,  1),
    (28, 1,  5, FALSE,  0,  0,  0,  0),
    -- Match 2 : Racing Club de l'Est
    (16, 2,  7, FALSE,  0,  0,  1,  1),
    (18, 2,  7, FALSE,  0,  0,  1,  0),
    (19, 2,  6, FALSE,  0,  1,  0,  0),
    (20, 2,  7, FALSE,  0,  0,  1,  0),
    (21, 2,  6, FALSE,  0,  0,  1,  0),
    (22, 2,  8, FALSE,  0,  1,  0,  2),
    (23, 2,  7, FALSE,  0,  1,  0,  1),
    (25, 2,  6, FALSE,  0,  1,  0,  0),
    (27, 2,  8, FALSE,  1,  0,  1,  1),
    (28, 2,  6, FALSE,  1,  0,  0,  0),
    (29, 2,  6, FALSE,  1,  0,  0,  0),
    -- Match 2 : Olympique Universitaire
    (31, 2,  7, FALSE,  0,  0,  1,  1),
    (33, 2,  7, FALSE,  0,  0,  1,  0),
    (34, 2,  6, FALSE,  0,  1,  0,  0),
    (35, 2,  6, FALSE,  0,  0,  1,  0),
    (36, 2,  4, TRUE ,  0,  0, -1,  0), -- Blessure en match
    (37, 2,  8, FALSE,  0,  2,  0,  1),
    (38, 2,  7, FALSE,  0,  1,  0,  1),
    (39, 2,  7, FALSE,  0,  0,  0,  1),
    (41, 2,  8, FALSE,  2,  0,  0,  1),
    (42, 2,  6, FALSE,  1,  0,  0,  0),
    (43, 2,  6, FALSE,  0,  0,  0,  1);