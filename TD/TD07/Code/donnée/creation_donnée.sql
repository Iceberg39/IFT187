SET SCHEMA 'Centaures';

-- Les clients
INSERT INTO client VALUES
                       ('C000000', 'Le', 'Test', '0000000000', '0.0@0.0'),
                       ('C000001', 'Edouard', 'Blouin', '4501231234', 'edouard.blouin@gmail.com'),
                       ('C000002', 'Nathaniel', 'Turgeon', '5142232326', 'ntcool@hotmail.com'),
                       ('C000003', 'Ayden', 'Rodier', '8198198819', 'cestmoi.moi@moimoi.moi'),
                       ('C000004', 'Gérald', 'Grenouille', '4507771234', 'jaimesimone@gmail.com'),
                       ('C000005', 'Simone', 'Granouille', '4508881224', 'jaimelesbeignes@gmail.com');

-- Leurs adresses
INSERT INTO adresse VALUES
                        ('Principale', 'C000000', '0000 AaAaAa, BbBbBb, A0A 0A0'),
                        ('Secondaire', 'C000000', '0101 BaBaBa, Isyoulol, A8A 8A8'),
                        ('Travail', 'C000000', '5051 sansabris, sanstravail, K8F 3H4'),
                        ('Principale', 'C000001', '1234 Pilon, Sherbrooke, A2F 4G5'),
                        ('Secondaire', 'C000001', '4321 Nolip, SaintHyacinthe, J3T 6F7'),
                        ('Principale', 'C000002', '1234 Pilon, Sherbrooke, A2F 4G5'),
                        ('Principale', 'C000003', '1010 HahaLol, SaintHyacinthe, L0L 0L0'),
                        ('Travail', 'C000003', '748392748392 Anticonsitutionnellement, Trestreslongnom, Z9Z 9Z9'),
                        ('Principale', 'C000004', '123 ChezSimone, Grenouilla, C0C 0R0'),
                        ('Secondaire', 'C000004', '456 AussiChezSimone, Grenouilla, C1C 1R1'),
                        ('Principale', 'C000005', '159 ChezGerald, Grenouilla, C8C 8L8'),
                        ('Travail', 'C000005', '4050 desBeignes, Grenouilla, C4C 4K4');

-- Leurs Commandes
INSERT INTO commande VALUES
                         ('M000000', 'C000000', 0.00),
                         ('M000001', 'C000001', 1283.99),
                         ('M000002', 'C000001', 6.00),
                         ('M000003', 'C000002', 75.00),
                         ('M000004', 'C000003', 30.00),
                         ('M000005', 'C000003', 1250.99);

-- Leurs Paiments
INSERT INTO paiment VALUES
                        ('M000000', DEFAULT, 0.00),
                        ('M000001', DEFAULT, 3.00),
                        ('M000001', DEFAULT, 654.50),
                        ('M000001', DEFAULT, 45.48),
                        ('M000002', DEFAULT, 6.00),
                        ('M000003', DEFAULT, 50.00),
                        ('M000004', DEFAULT, 28.00);

-- Les transporteurs
INSERT INTO transporteur VALUES
                             ('T000000', 'MrGlitch', 'Jesuisuntest@centaures.com', '0000 Nulle, Part, Z0Z 0Z0', 1),
                             ('T000001', 'Pégase', 'cheval.volant@centaures.com', '1234 Volant, Ciel, A0A 0A0', 1234),
                             ('T000002', 'Manticore', 'Habobination@centaures.com', '4321 deuxParLaDroite, FondDuneGrotte, H0H 0A0', 12),
                             ('T000003', 'Sirène', 'JePeuxNager@centaures.com', '8080 faitDesBulles, SouslEau, B0U 0U0', 567);

-- Les produits
INSERT INTO produit VALUES
                        ('P000000', 'Test', 0.00),
                        ('P000001', 'Karkalicious', 60.00), -- Virtuel
                        ('P000002', 'Bloc de terre', 459.99), -- Virtuel
                        ('P000003', 'Toi', 3.00),
                        ('P000004', 'Une mauvaise blague', 30.00), -- Virtuel
                        ('P000005', 'Épreuve uniforme de français', 15.00),
                        ('P000006', 'Toutes les princesses Disney', 1250.99);

-- Contenu commande
INSERT INTO contenu_commande VALUES
                                 ('M000000', DEFAULT, 'P000000'),
                                 ('M000001', DEFAULT, 'P000003'),
                                 ('M000001', DEFAULT, 'P000006'),
                                 ('M000001', DEFAULT, 'P000004'),
                                 ('M000002', DEFAULT, 'P000003'),
                                 ('M000002', DEFAULT, 'P000003'),
                                 ('M000003', DEFAULT, 'P000001'),
                                 ('M000003',DEFAULT, 'P000005'),
                                 ('M000004',DEFAULT, 'P000004'),
                                 ('M000005',DEFAULT, 'P000006');

-- Les livraisons
INSERT INTO livraison VALUES
                          ('L000000', DEFAULT, 'M000000', 'T000000', '0000 AaAaAa, BbBbBb, A0A 0A0', 'P000000', CURRENT_DATE),
                          ('L000001', DEFAULT,  'M000001', 'T000002', '1234 Pilon, Sherbrooke, A2F 4G5', 'P000003', CURRENT_DATE),
                          ('L000001', DEFAULT, 'M000001', 'T000002', '1234 Pilon, Sherbrooke, A2F 4G5', 'P000006', CURRENT_DATE),
                          ('L000002',DEFAULT, 'M000002', 'T000003', '4321 Nolip, SaintHyacinthe, J3T 6F7', 'P000003', CURRENT_DATE);

-- Les entrepôts
INSERT INTO entrepôt VALUES
                         ('E000000', '0000 Nulle, Part, Z0Z 0Z0'),
                         ('E000001', '8948 Trantretrot, Montreal, J5J 5J5'),
                         ('E000002', '8452 Pranpreprop, Sherbrooke, H4H 4H4'),
                         ('E000003', '1564 Grangregrog, Paris, G6G 6G6');

-- Les contenus des entrepôts
INSERT INTO contenu_entrepôt VALUES
                                 ('P000000', 'E000000', 1, 1),
                                 ('P000003', 'E000001', 67, 3),
                                 ('P000005', 'E000001', 1000, 90),
                                 ('P000006', 'E000001', 9, 12),
                                 ('P000003', 'E000002', 86, 9),
                                 ('P000005', 'E000002', 1201, 85),
                                 ('P000006', 'E000002', 0, 84),
                                 ('P000003', 'E000003', 0, 0),
                                 ('P000005', 'E000003', 176, 150),
                                 ('P000006', 'E000003', 40, 23);

-- Produits physiques
INSERT INTO produit_physique VALUES
                                 ('P000000', 1, 1),
                                 ('P000003', 70, 70),
                                 ('P000005', 3000, 3000),
                                 ('P000006', 70*25, 60*25);

-- Produits virtuels
INSERT INTO produit_virtuel VALUES
                                ('P000001', 'www.centaures.com/produit/hwjkaawd41w53a51s'),
                                ('P000002', 'www.centaures.com/produit/451w8a6dsaaw5dft15h3'),
                                ('P000004', 'www.centaures.com/produit/4z5t6hj45g6xfkj4');