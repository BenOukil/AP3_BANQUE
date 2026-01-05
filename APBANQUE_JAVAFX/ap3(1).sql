-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost:3306
-- Généré le : dim. 04 jan. 2026 à 23:16
-- Version du serveur : 5.7.24
-- Version de PHP : 8.3.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `ap3`
--

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

CREATE TABLE `client` (
  `id` int(11) NOT NULL,
  `nom` varchar(50) DEFAULT NULL,
  `prenom` varchar(50) DEFAULT NULL,
  `genre` int(11) DEFAULT NULL,
  `dateN` date DEFAULT NULL,
  `categ` varchar(50) DEFAULT NULL,
  `adresse` varchar(50) DEFAULT NULL,
  `tel` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`id`, `nom`, `prenom`, `genre`, `dateN`, `categ`, `adresse`, `tel`, `email`) VALUES
(1, 'Martin', 'Sophie', 2, '1985-03-15', 'Neuille', '15 Rue de Paris, Paris', '0612345678', 'sophie.martin@email.com'),
(2, 'Dubois', 'Thomas', 1, '1990-07-22', 'Professionnel', '42 Avenue Victor Hugo, Lyon', '0623456789', 'thomas.dubois@email.com'),
(3, 'Leroy', 'Emma', 2, '1978-11-30', 'Particulier', '8 Rue de la République, Marseille', '0634567890', 'emma.leroy@email.com'),
(4, 'Moreau', 'Lucas', 1, '1995-02-14', 'Etudiant', '25 Boulevard Saint-Michel, Toulouse', '0645678901', 'lucas.moreau@email.com'),
(5, 'Simon', 'Julie', 2, '1982-09-05', 'Professionnel', '3 Place de la Bourse, Bordeaux', '0656789012', 'julie.simon@email.com'),
(6, 'Laurent', 'Nicolas', 1, '1975-12-18', 'Particulier', '17 Rue du Commerce, Lille', '0667890123', 'nicolas.laurent@email.com'),
(7, 'Michel', 'Chloé', 2, '1992-04-25', 'Etudiant', '9 Avenue des Champs-Élysées, Paris', '0678901234', 'chloe.michel@email.com'),
(8, 'Bernard', 'Antoine', 1, '1988-06-11', 'Professionnel', '31 Rue de Rivoli, Strasbourg', '0689012345', 'antoine.bernard@email.com'),
(9, 'Petit', 'Camille', 2, '1998-01-08', 'Etudiant', '12 Place Bellecour, Lyon', '0690123456', 'camille.petit@email.com'),
(10, 'Robert', 'Pierre', 1, '1965-08-19', 'Retraité', '5 Rue de la Paix, Nice', '0601234567', 'pierre.robert@email.com'),
(11, 'Richard', 'Sarah', 2, '1993-10-03', 'Professionnel', '22 Cours Mirabeau, Aix-en-Provence', '0619876543', 'sarah.richard@email.com'),
(12, 'Durand', 'Alexandre', 1, '1980-05-27', 'Particulier', '14 Rue de la Pompe, Nantes', '0628765432', 'alexandre.durand@email.com'),
(13, 'Girard', 'Manon', 2, '1987-12-05', 'Professionnel', '7 Place Stanislas, Nancy', '0637654321', 'manon.girard@email.com'),
(14, 'Fournier', 'Mathieu', 1, '1972-03-20', 'Particulier', '19 Quai des Chartrons, Bordeaux', '0646543210', 'mathieu.fournier@email.com'),
(15, 'Lefebvre', 'Marie', 2, '1996-07-14', 'Etudiant', '11 Rue Sainte-Catherine, Rennes', '0655432109', 'marie.lefebvre@email.com'),
(16, 'Toumi', 'Selim', 1, '2006-10-30', 'Harceleur', 'Gennevilliers', '07859868daad', 'toumi@test.fr');

-- --------------------------------------------------------

--
-- Structure de la table `compte`
--

CREATE TABLE `compte` (
  `id` int(11) NOT NULL,
  `numero` int(11) DEFAULT NULL,
  `solde` decimal(15,2) DEFAULT NULL,
  `devise` varchar(50) DEFAULT NULL,
  `idClient` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `compte`
--

INSERT INTO `compte` (`id`, `numero`, `solde`, `devise`, `idClient`) VALUES
(1, 1001, '2450.75', 'EUR', 1),
(2, 1002, '12500.50', 'EUR', 2),
(3, 1003, '1500.00', 'EUR', 3),
(4, 1004, '320.25', 'EUR', 4),
(5, 1005, '7800.00', 'EUR', 5),
(6, 1006, '4500.30', 'EUR', 6),
(7, 1007, '8900.75', 'EUR', 7),
(8, 1008, '15200.00', 'USD', 8),
(9, 1009, '120.50', 'EUR', 9),
(10, 1010, '650.25', 'GBP', 10),
(11, 2001, '5000.00', 'USD', 1),
(12, 2002, '30000.00', 'EUR', 2),
(13, 2003, '1000.00', 'EUR', 3),
(14, 2004, '250.00', 'EUR', 4),
(15, 2005, '15000.00', 'EUR', 5),
(16, 2006, '7500.00', 'USD', 6),
(17, 2007, '2000.00', 'EUR', 7),
(18, 2008, '3368.00', 'JPY', 8),
(19, 2009, '10000.00', 'EUR', 9),
(20, 2010, '50000.00', 'EUR', 10),
(21, 2011, '1200.00', 'EUR', 11),
(22, 2012, '8500.00', 'USD', 12),
(23, 2013, '3200.00', 'EUR', 13),
(24, 2014, '15000.00', 'EUR', 14),
(25, 2015, '500.00', 'EUR', 15),
(26, 3001, '25000.00', 'EUR', 1),
(27, 3002, '1800.00', 'EUR', 2),
(28, 3003, '9500.00', 'USD', 3),
(29, 3004, '4200.00', 'EUR', 4),
(30, 3005, '12000.00', 'EUR', 5),
(31, 3006, '6800.00', 'EUR', 6),
(32, 3007, '2300.00', 'GBP', 7),
(33, 3008, '15500.00', 'EUR', 8),
(34, 3009, '800.00', 'EUR', 9),
(35, 4555, '1565.30', 'EUR', 16);

-- --------------------------------------------------------

--
-- Structure de la table `courant`
--

CREATE TABLE `courant` (
  `id` int(11) NOT NULL,
  `numCB` int(11) DEFAULT NULL,
  `decouvert` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `courant`
--

INSERT INTO `courant` (`id`, `numCB`, `decouvert`) VALUES
(1, 4001, 500),
(2, 4002, 1000),
(3, 4003, 50),
(4, 4004, 200),
(5, 4005, 800),
(6, 4006, 600),
(7, 4007, 700),
(8, 4008, 1500),
(9, 4009, 100),
(10, 4010, 300),
(11, 4011, 500),
(12, 4012, 1000),
(13, 4013, 200),
(14, 4014, 400),
(15, 4015, 600),
(16, 4016, 1200),
(17, 4017, 300),
(18, 4018, 800),
(19, 4019, 150),
(20, 4020, 1000),
(35, 1202, 1500);

-- --------------------------------------------------------

--
-- Structure de la table `epargne`
--

CREATE TABLE `epargne` (
  `id` int(11) NOT NULL,
  `interet` decimal(15,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `epargne`
--

INSERT INTO `epargne` (`id`, `interet`) VALUES
(21, '2.50'),
(22, '3.00'),
(23, '1.50'),
(24, '2.00'),
(25, '2.75'),
(26, '3.25'),
(27, '1.80'),
(28, '2.30'),
(29, '2.90'),
(30, '3.50'),
(31, '1.75'),
(32, '2.40'),
(33, '3.10'),
(34, '2.15');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `compte`
--
ALTER TABLE `compte`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`),
  ADD KEY `idClient` (`idClient`);

--
-- Index pour la table `courant`
--
ALTER TABLE `courant`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numCB` (`numCB`);

--
-- Index pour la table `epargne`
--
ALTER TABLE `epargne`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `client`
--
ALTER TABLE `client`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT pour la table `compte`
--
ALTER TABLE `compte`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT pour la table `courant`
--
ALTER TABLE `courant`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT pour la table `epargne`
--
ALTER TABLE `epargne`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `compte`
--
ALTER TABLE `compte`
  ADD CONSTRAINT `compte_ibfk_1` FOREIGN KEY (`idClient`) REFERENCES `client` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `courant`
--
ALTER TABLE `courant`
  ADD CONSTRAINT `courant_ibfk_1` FOREIGN KEY (`id`) REFERENCES `compte` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `epargne`
--
ALTER TABLE `epargne`
  ADD CONSTRAINT `epargne_ibfk_1` FOREIGN KEY (`id`) REFERENCES `compte` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
