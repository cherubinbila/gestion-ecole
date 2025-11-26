-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : lun. 24 fév. 2025 à 21:03
-- Version du serveur :  5.7.31
-- Version de PHP : 7.3.21

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `bdecole`
--

-- --------------------------------------------------------

--
-- Structure de la table `eleves`
--

DROP TABLE IF EXISTS `eleves`;
CREATE TABLE IF NOT EXISTS `eleves` (
  `matricule` varchar(20) NOT NULL,
  `nom` varchar(60) NOT NULL,
  `prenom` varchar(120) NOT NULL,
  `genre` varchar(20) NOT NULL,
  `daten` varchar(20) NOT NULL,
  `lieun` varchar(120) NOT NULL,
  `nationalite` varchar(50) NOT NULL,
  PRIMARY KEY (`matricule`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `eleves`
--

INSERT INTO `eleves` (`matricule`, `nom`, `prenom`, `genre`, `daten`, `lieun`, `nationalite`) VALUES
('2502143118', 'TRAORE', 'yasmine', 'Féminin', '20/02/2025', 'ouaga', 'burkinabe'),
('250220143351', 'DDD', 'jjj', 'Masculin', '01/02/2025', 'ss', 'dd'),
('250220150805', 'FGFGDF', 'ffg', 'Masculin', '21/02/2025', 'fgffgd', 'fxfxfxfd'),
('250220151319', 'SIMPORE', 'Djamel', 'Masculin', '13/07/2003', 'Ouagadougou', 'Burkinabe italien');

-- --------------------------------------------------------

--
-- Structure de la table `inscription`
--

DROP TABLE IF EXISTS `inscription`;
CREATE TABLE IF NOT EXISTS `inscription` (
  `annee` varchar(20) NOT NULL,
  `classe` varchar(50) NOT NULL,
  `matricule` varchar(20) NOT NULL,
  PRIMARY KEY (`annee`,`classe`,`matricule`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `inscription`
--

INSERT INTO `inscription` (`annee`, `classe`, `matricule`) VALUES
('2024-2025', '9eme', '250220143351'),
('2024-2025', '9eme', '250220151319');

-- --------------------------------------------------------

--
-- Structure de la table `profil`
--

DROP TABLE IF EXISTS `profil`;
CREATE TABLE IF NOT EXISTS `profil` (
  `groupe` varchar(20) NOT NULL,
  `cheleve` varchar(2) DEFAULT NULL,
  `chprofil` varchar(2) DEFAULT NULL,
  `chinscription` varchar(2) DEFAULT NULL,
  `chutilisateur` varchar(2) DEFAULT NULL,
  `chpassword` varchar(2) DEFAULT NULL,
  PRIMARY KEY (`groupe`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `profil`
--

INSERT INTO `profil` (`groupe`, `cheleve`, `chprofil`, `chinscription`, `chutilisateur`, `chpassword`) VALUES
('Administrateur', '1', '1', '1', '1', '1'),
('Etudiant', '0', '1', '1', '0', '1'),
('Surveillant', '1', '0', '0', '0', '1');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateur`
--

DROP TABLE IF EXISTS `utilisateur`;
CREATE TABLE IF NOT EXISTS `utilisateur` (
  `identifiant` varchar(30) NOT NULL,
  `profil` varchar(20) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `utilisateur` varchar(90) DEFAULT NULL,
  PRIMARY KEY (`identifiant`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `utilisateur`
--

INSERT INTO `utilisateur` (`identifiant`, `profil`, `password`, `utilisateur`) VALUES
('tyasmine', 'Administrateur', '444bcb3a3fcf8389296c49467f27e1d6', 'TRAORE Yasmine'),
('ndiallo', 'Surveillant', '444bcb3a3fcf8389296c49467f27e1d6', 'Diallo Nacanabo Masra');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
