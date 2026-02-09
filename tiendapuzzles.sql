DROP DATABASE IF EXISTS tiendapuzzles;
CREATE DATABASE IF NOT EXISTS tiendapuzzles;
USE tiendapuzzles;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

DELIMITER $$

CREATE DEFINER=`root`@`localhost` FUNCTION `existeIsbn` (`f_isbn` VARCHAR(40)) RETURNS BIT(1) begin
	declare i int;
    set i = 0;
    while ( i < (select max(idpuzzle) from puzzles)) do
    if  ((select isbn from puzzle where idpuzzle = (i + 1)) like f_isbn) then return 1;
    end if;
    set i = i + 1;
    end while;
    return 0;
end$$

CREATE DEFINER=`root`@`localhost` FUNCTION `existeNombreComprador` (`f_name` VARCHAR(202)) RETURNS BIT(1) begin
	declare i int;
    set i = 0;
    while ( i < (select max(idcomprador) from comprador)) do
    if  ((select concat(apellidos, ', ', nombre) from comprador where idcomprador = (i + 1)) like f_name) then return 1;
    end if;
    set i = i + 1;
    end while;
    return 0;
end$$

CREATE DEFINER=`root`@`localhost` FUNCTION `existeNombreEditorial` (`f_name` VARCHAR(50)) RETURNS BIT(1) begin
	declare i int;
    set i = 0;
    while ( i < (select max(ideditorial) from editoriales)) do
    if  ((select nombre from editorial where ideditorial = (i + 1)) like f_name) then return 1;
    end if;
    set i = i + 1;
    end while;
    return 0;
end$$

DELIMITER ;

CREATE TABLE `comprador` (
  `idcomprador` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellidos` varchar(150) NOT NULL,
  `dni` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `comprador` (`idcomprador`, `nombre`, `apellidos`, `dni`) VALUES
(1, 'Marc', 'Gual', '535444201W'),
(2, 'Raul', 'Guti', '18568541J'),
(3, 'Josep', 'Pedrerol', '995487562D');

CREATE TABLE `comprador_puzzle` (
  `idcompradorpuzzle` int(11) NOT NULL,
  `idcomprador` int(11) DEFAULT NULL,
  `idpuzzle` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `comprador_tienda` (
  `idcompradortienda` int(11) NOT NULL,
  `idcomprador` int(11) DEFAULT NULL,
  `idtienda` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `editorial` (
  `ideditorial` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `telefono` varchar(9) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `editorial` (`ideditorial`, `nombre`, `telefono`) VALUES
(3, 'Santillana', '654321654'),
(5, 'Panamericana', '62421531'),
(6, 'Planeta', '632123451'),
(7, 'El Chiringuito', '601535486');

CREATE TABLE `puzzle` (
  `idpuzzle` int(11) NOT NULL,
  `titulo` varchar(50) NOT NULL,
  `isbn` varchar(40) NOT NULL,
  `ideditorial` int(11) DEFAULT NULL,
  `idcomprador` int(11) DEFAULT NULL,
  `idtienda` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `puzzle` (`idpuzzle`, `titulo`, `isbn`, `ideditorial`, `idcomprador`, `idtienda`) VALUES
(10, 'Gabinete de crisis', '1', 7, NULL, NULL),
(11, 'La risa va por barrios', '2', 7, NULL, NULL),
(12, 'Wenger', '3', 7, NULL, NULL),
(15, 'Hazlo', '4', 7, NULL, NULL),
(16, 'Amanecer en Sierra Nevada', '5', 3, NULL, NULL);

CREATE TABLE `puzzle_tienda` (
  `idpuzzletienda` int(11) NOT NULL,
  `idpuzzle` int(11) DEFAULT NULL,
  `idtienda` int(11) DEFAULT NULL,
  `precio` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `puzzle_tienda` (`idpuzzletienda`, `idpuzzle`, `idtienda`, `precio`) VALUES
(10, 11, 5, 15),
(11, 12, 13, 14),
(12, 10, 5, 10);

CREATE TABLE `tienda` (
  `idtienda` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `telefono` varchar(9) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `tienda` (`idtienda`, `nombre`, `telefono`) VALUES
(5, 'Mercadona', '987654321'),
(13, 'MediaMarkt', '976542135');

ALTER TABLE `comprador`
  ADD PRIMARY KEY (`idcomprador`),
  ADD UNIQUE KEY `dni` (`dni`);

ALTER TABLE `comprador_puzzle`
  ADD PRIMARY KEY (`idcompradorpuzzle`);

ALTER TABLE `comprador_tienda`
  ADD PRIMARY KEY (`idcompradortienda`);

ALTER TABLE `editorial`
  ADD PRIMARY KEY (`ideditorial`);

ALTER TABLE `puzzle`
  ADD PRIMARY KEY (`idpuzzle`),
  ADD UNIQUE KEY `isbn` (`isbn`),
  ADD KEY `ideditorial` (`ideditorial`);

ALTER TABLE `puzzle_tienda`
  ADD PRIMARY KEY (`idpuzzletienda`);

ALTER TABLE `tienda`
  ADD PRIMARY KEY (`idtienda`);

ALTER TABLE `comprador`
  MODIFY `idcomprador` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

ALTER TABLE `comprador_puzzle`
  MODIFY `idcompradorpuzzle` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `comprador_tienda`
  MODIFY `idcompradortienda` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `editorial`
  MODIFY `ideditorial` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

ALTER TABLE `puzzle`
  MODIFY `idpuzzle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

ALTER TABLE `puzzle_tienda`
  MODIFY `idpuzzletienda` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

ALTER TABLE `tienda`
  MODIFY `idtienda` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

ALTER TABLE `puzzle`
  ADD CONSTRAINT `puzzle_ibfk_1` FOREIGN KEY (`ideditorial`) REFERENCES `editorial` (`ideditorial`);
COMMIT;
