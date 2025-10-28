-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 28-10-2025 a las 22:47:22
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `jbe`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `aspirante`
--

CREATE TABLE `aspirante` (
  `id_aspirante` int(45) NOT NULL,
  `Nombre` varchar(45) NOT NULL,
  `Apellido` varchar(45) NOT NULL,
  `Email` varchar(45) NOT NULL,
  `Contraseña` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `aspirante`
--

INSERT INTO `aspirante` (`id_aspirante`, `Nombre`, `Apellido`, `Email`, `Contraseña`) VALUES
(1, 'Mario', 'marioveterinario32', 'mario4747@gmail.com', ''),
(2, 'sasad', 'sadsadsa', 'sdsadsad', ''),
(3, 'eawdwa', 'dwsadwadwad', 'wadwadwad', ''),
(4, 'sgegrssrgrgdsgdr', 'rggsresgsese', 'efsfsesfesfe', ''),
(5, 'dvfasaw', 'efeesseffes', 'fsesfesfese', ''),
(6, 'gsefefsfesfesfs', 'fssssss', 'ssssssss', ''),
(7, 'sdaffsde', 'afdsfdefes', 'fefefsefesfesf@edefs', 'efefefefefef');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa`
--

CREATE TABLE `empresa` (
  `id_empresa` int(45) NOT NULL,
  `Nombre` varchar(45) NOT NULL,
  `telefono` int(45) NOT NULL,
  `Email` varchar(45) NOT NULL,
  `Contraseña` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empresa`
--

INSERT INTO `empresa` (`id_empresa`, `Nombre`, `telefono`, `Email`, `Contraseña`) VALUES
(1, 'Coca-Cola', 99522112, 'info@cocacola.com', ''),
(2, 'Lays-Pepsico', 45442323, 'rrhh@pepsico.com', ''),
(3, 'DSAFGSD', 24, 'AWSDFAQWSDF', ''),
(4, '245WQER', 234, 'DFASDF', ''),
(5, 'rerrwerewrr', 43434324, '3r3wr3wr3r3r', 'sssssssssssssss');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `oferta`
--

CREATE TABLE `oferta` (
  `id_oferta` int(45) NOT NULL,
  `descripcion_de_trabajo` text NOT NULL,
  `Salario` varchar(45) NOT NULL,
  `fecha_fin` varchar(45) NOT NULL,
  `id_empresa` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `oferta`
--

INSERT INTO `oferta` (`id_oferta`, `descripcion_de_trabajo`, `Salario`, `fecha_fin`, `id_empresa`) VALUES
(1, 'Se busca carpintero/a\r\nCon experiencia. Jornada completa. Buen sueldo.', 'Carpintero', '17/02/2025', 1),
(2, 'Se busca reponedor/a\r\nTurno rotativo. Responsable y puntual.', 'Reponedor', '31/12/2025', 2),
(3, 'eqwawaweadw', '2', 'wswawdadw', 1),
(4, 'fdffefefefefe', '2323232', 'feffesfefes', 1),
(5, 'fessefsfesfe', '323232', 'fdsfsefse', 1),
(6, 'dwaawddawwad', '222', 'adwsadwdw', 1),
(7, 'sefsfsesef', '76766776', 'sefsefsefse', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `aspirante`
--
ALTER TABLE `aspirante`
  ADD PRIMARY KEY (`id_aspirante`);

--
-- Indices de la tabla `empresa`
--
ALTER TABLE `empresa`
  ADD PRIMARY KEY (`id_empresa`);

--
-- Indices de la tabla `oferta`
--
ALTER TABLE `oferta`
  ADD PRIMARY KEY (`id_oferta`),
  ADD KEY `id_empresa` (`id_empresa`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `aspirante`
--
ALTER TABLE `aspirante`
  MODIFY `id_aspirante` int(45) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `empresa`
--
ALTER TABLE `empresa`
  MODIFY `id_empresa` int(45) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `oferta`
--
ALTER TABLE `oferta`
  MODIFY `id_oferta` int(45) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `oferta`
--
ALTER TABLE `oferta`
  ADD CONSTRAINT `oferta_ibfk_1` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
