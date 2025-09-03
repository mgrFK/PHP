-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Maj 22, 2024 at 11:36 AM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `receipts`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `ingredients`
--

CREATE TABLE `ingredients` (
  `id` int(3) NOT NULL,
  `name` varchar(50) NOT NULL,
  `quantity` float NOT NULL,
  `unit` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ingredients`
--

INSERT INTO `ingredients` (`id`, `name`, `quantity`, `unit`) VALUES
(1, 'Makaron spaghetti', 500, 'g'),
(2, 'Sos pomidorowy', 300, 'ml'),
(3, 'Mięso mielone', 250, 'g'),
(4, 'Cebula', 1, 'szt'),
(5, 'Czosnek', 2, 'ząbek'),
(6, 'Oliwa z oliwek', 2, 'łyżka'),
(7, 'Sól', 1, 'łyżeczka'),
(8, 'Pieprz', 0.5, 'łyżeczka'),
(9, 'Makaron lasagna', 500, 'g'),
(10, 'Sos beszamelowy', 500, 'ml'),
(11, 'Sos boloński', 500, 'ml'),
(12, 'Ser mozzarella', 300, 'g'),
(13, 'Ser parmezan', 100, 'g');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `lasagna`
--

CREATE TABLE `lasagna` (
  `id` int(11) NOT NULL,
  `ingredient` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lasagna`
--

INSERT INTO `lasagna` (`id`, `ingredient`) VALUES
(1, 9),
(2, 10),
(3, 11),
(4, 12),
(5, 13),
(6, 6),
(7, 7),
(8, 8);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `spaghetti`
--

CREATE TABLE `spaghetti` (
  `id` int(11) NOT NULL,
  `ingredient` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `spaghetti`
--

INSERT INTO `spaghetti` (`id`, `ingredient`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8);

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `ingredients`
--
ALTER TABLE `ingredients`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `spaghetti`
--
ALTER TABLE `spaghetti`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ingredient` (`ingredient`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `spaghetti`
--
ALTER TABLE `spaghetti`
  ADD CONSTRAINT `ingredient` FOREIGN KEY (`ingredient`) REFERENCES `ingredients` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
