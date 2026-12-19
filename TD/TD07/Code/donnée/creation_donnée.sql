SET SCHEMA 'Centaures';

-- Les clients
INSERT INTO client VALUES
                       (DEFAULT, 'Le', 'Test', '0000000000', '0.0@0.0'),
                       (DEFAULT, 'Edouard', 'Blouin', '4501231234', 'edouard.blouin@gmail.com'),
                       (DEFAULT, 'Nathaniel', 'Turgeon', '5142232326', 'ntcool@hotmail.com'),
                       (DEFAULT, 'Ayden', 'Rodier', '8198198819', 'cestmoi.moi@moimoi.moi'),
                       (DEFAULT, 'Gérald', 'Grenouille', '4507771234', 'jaimesimone@gmail.com'),
                       (DEFAULT, 'Simone', 'Granouille', '4508881224', 'jaimelesbeignes@gmail.com');

-- Leurs adresses
INSERT INTO adresse VALUES
                        ('Principale', 1, '0000 AaAaAa, BbBbBb, A0A 0A0'),
                        ('Secondaire', 1, '0101 BaBaBa, Isyoulol, A8A 8A8'),
                        ('Travail', 1, '5051 sansabris, sanstravail, K8F 3H4'),
                        ('Principale', 2, '1234 Pilon, Sherbrooke, A2F 4G5'),
                        ('Secondaire', 2, '4321 Nolip, SaintHyacinthe, J3T 6F7'),
                        ('Principale', 3, '1234 Pilon, Sherbrooke, A2F 4G5'),
                        ('Principale', 4, '1010 HahaLol, SaintHyacinthe, L0L 0L0'),
                        ('Travail', 4, '748392748392 Anticonsitutionnellement, Trestreslongnom, Z9Z 9Z9'),
                        ('Principale', 5, '123 ChezSimone, Grenouilla, C0C 0R0'),
                        ('Secondaire', 5, '456 AussiChezSimone, Grenouilla, C1C 1R1'),
                        ('Principale', 6, '159 ChezGerald, Grenouilla, C8C 8L8'),
                        ('Travail', 6, '4050 desBeignes, Grenouilla, C4C 4K4');

-- Leurs Commandes
INSERT INTO commande VALUES
                         (DEFAULT, 1, 0.00),
                         (DEFAULT, 2, 1283.99),
                         (DEFAULT, 2, 6.00),
                         (DEFAULT, 3, 75.00),
                         (DEFAULT, 4, 30.00),
                         (DEFAULT, 4, 1250.99);

-- Leurs Paiments
INSERT INTO paiment VALUES
                        (1, DEFAULT, 0.00),
                        (2, DEFAULT, 3.00),
                        (2, DEFAULT, 654.50),
                        (2, DEFAULT, 45.48),
                        (3, DEFAULT, 6.00),
                        (4, DEFAULT, 50.00),
                        (5, DEFAULT, 28.00);

-- Les transporteurs
INSERT INTO transporteur VALUES
                             (DEFAULT, 'MrGlitch', 'Jesuisuntest@centaures.com', '0000 Nulle, Part, Z0Z 0Z0', 1),
                             (DEFAULT, 'Pégase', 'cheval.volant@centaures.com', '1234 Volant, Ciel, A0A 0A0', 1234),
                             (DEFAULT, 'Manticore', 'Habobination@centaures.com', '4321 deuxParLaDroite, FondDuneGrotte, H0H 0A0', 12),
                             (DEFAULT, 'Sirène', 'JePeuxNager@centaures.com', '8080 faitDesBulles, SouslEau, B0U 0U0', 567);

-- Les produits
INSERT INTO produit VALUES
                        (DEFAULT, 'Test', 0.00),
                        (DEFAULT, 'Karkalicious', 60.00), -- Virtuel
                        (DEFAULT, 'Bloc de terre', 459.99), -- Virtuel
                        (DEFAULT, 'Toi', 3.00),
                        (DEFAULT, 'Une mauvaise blague', 30.00), -- Virtuel
                        (DEFAULT, 'Épreuve uniforme de français', 15.00),
                        (DEFAULT, 'Toutes les princesses Disney', 1250.99);

-- Contenu commande
INSERT INTO contenu_commande VALUES
                                 (1, DEFAULT, 1),
                                 (2, DEFAULT, 4),
                                 (2, DEFAULT, 7),
                                 (2, DEFAULT, 5),
                                 (3, DEFAULT, 4),
                                 (3, DEFAULT, 4),
                                 (4, DEFAULT, 2),
                                 (4,DEFAULT, 6),
                                 (5,DEFAULT, 5),
                                 (6,DEFAULT, 7);

-- Les livraisons
INSERT INTO livraison VALUES
                          (DEFAULT, 1, 1, '0000 AaAaAa, BbBbBb, A0A 0A0', CURRENT_DATE),
                          (DEFAULT, 2, 3, '1234 Pilon, Sherbrooke, A2F 4G5', CURRENT_DATE),
                          (DEFAULT, 3, 4, '4321 Nolip, SaintHyacinthe, J3T 6F7', CURRENT_DATE);

INSERT INTO contenu_livraison VALUES
                                  (1, DEFAULT, 1, 1),
                                  (2, DEFAULT, 4, 2),
                                  (2, DEFAULT, 7, 2),
                                  (3, DEFAULT, 4, 3);

-- Les entrepôts
INSERT INTO entrepôt VALUES
                         (DEFAULT, '0000 Nulle, Part, Z0Z 0Z0'),
                         (DEFAULT, '8948 Trantretrot, Montreal, J5J 5J5'),
                         (DEFAULT, '8452 Pranpreprop, Sherbrooke, H4H 4H4'),
                         (DEFAULT, '1564 Grangregrog, Paris, G6G 6G6');

-- Les contenus des entrepôts
INSERT INTO contenu_entrepôt VALUES
                                 (1, 1, 1, 1),
                                 (4, 2, 67, 3),
                                 (6, 2, 1000, 90),
                                 (7, 2, 9, 12),
                                 (4, 3, 86, 9),
                                 (6, 3, 1201, 85),
                                 (7, 3, 0, 84),
                                 (4, 4, 0, 0),
                                 (6, 4, 176, 150),
                                 (7, 4, 40, 23);

-- Produits physiques
INSERT INTO produit_physique VALUES
                                 (1, 1, 1),
                                 (4, 70, 70),
                                 (6, 3000, 3000),
                                 (7, 70*25, 60*25);

-- Produits virtuels
INSERT INTO produit_virtuel VALUES
                                (2, 'www.centaures.com/produit/hwjkaawd41w53a51s'),
                                (3, 'www.centaures.com/produit/451w8a6dsaaw5dft15h3'),
                                (5, 'www.centaures.com/produit/4z5t6hj45g6xfkj4');

-- Les évaluations
INSERT INTO evaluation VALUES
                           (1, 1, 0),
                           (2, 4, 4),
                           (2, 7, 5),
                           (3, 2, 2),
                           (3, 6, 1);