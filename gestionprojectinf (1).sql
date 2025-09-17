-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 17-09-2025 a las 07:32:52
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
-- Base de datos: `gestionprojectinf`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asignados_a`
--

CREATE TABLE `asignados_a` (
  `costePart` int(20) DEFAULT NULL,
  `totalHoras` varchar(20) DEFAULT NULL,
  `cod_project` int(5) NOT NULL,
  `cod_doc` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `asignados_a`
--

INSERT INTO `asignados_a` (`costePart`, `totalHoras`, `cod_project`, `cod_doc`) VALUES
(25000000, '250', 22, 3),
(16000000, '250', 32, 6),
(1000000, '150', 46, 3),
(12000000, '200', 46, 11),
(19000000, '250', 55, 4),
(25000000, '200', 58, 9),
(11000000, '100', 61, 4),
(20000000, '300', 61, 7),
(24000000, '250', 73, 12),
(12000000, '200', 75, 8),
(12000000, '200', 79, 5),
(18000000, '300', 79, 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `desarrolla`
--

CREATE TABLE `desarrolla` (
  `horasTrabajo` varchar(20) DEFAULT NULL,
  `cod_info` int(5) NOT NULL,
  `id_fase` int(5) NOT NULL,
  `id_product` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `desarrolla`
--

INSERT INTO `desarrolla` (`horasTrabajo`, `cod_info`, `id_fase`, `id_product`) VALUES
('2', 103, 7, 2),
('8', 103, 7, 3),
('6', 103, 10, 7),
('9', 169, 8, 5),
('4', 169, 8, 9),
('12', 205, 5, 6),
('18', 205, 5, 8),
('6', 205, 5, 10),
('4', 354, 3, 1),
('12', 354, 3, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `docente`
--

CREATE TABLE `docente` (
  `codDocente` int(5) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `direccion` varchar(80) DEFAULT NULL,
  `documento` varchar(20) DEFAULT NULL,
  `titulo` varchar(50) DEFAULT NULL,
  `aniosExp` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `docente`
--

INSERT INTO `docente` (`codDocente`, `nombre`, `direccion`, `documento`, `titulo`, `aniosExp`) VALUES
(3, 'Carlos Ramirez', 'Calle 10 #5-20', '10123456', 'Ingeniería de Sistemas', '10'),
(4, 'Marta López', 'Carrera 15 #10-30', '10234567', 'Computación', '8'),
(5, 'Pedro Castillo', 'Av. Central 25', '10345678', 'Sistemas', '12'),
(6, 'Laura Gómez', 'Calle 20 #7-50', '10456789', 'Informática', '7'),
(7, 'Andrés Torres', 'Carrera 12 #3-40', '10567890', 'Ingeniería de Software', '15'),
(8, 'María Gutierrez', 'Transversal 4 #20 Sur-5', '45789162', 'Desarrollo de Software', '5'),
(9, 'Alejandro Montero', 'Calle 25B #36-108', '71056980', 'Ingeniería de Sistemas', '20'),
(10, 'Gustavo Perez', 'Circular 7 #129-1', '78964102', 'Ciencia computacional', '6'),
(11, 'Lorena Suarez', 'Carrera 84 #35-56', '10459622', 'Ingenieria de Datos', '9'),
(12, 'Gloria Moreno', 'Transversal 9BB #21 Sur-7', '43598175', 'Ciencia de Datos', '14');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `fase`
--

CREATE TABLE `fase` (
  `numSec` int(5) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `estado` varchar(30) DEFAULT NULL,
  `fechaCom` date DEFAULT NULL,
  `fechaFin` date DEFAULT NULL,
  `cod_proyec` int(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `fase`
--

INSERT INTO `fase` (`numSec`, `nombre`, `estado`, `fechaCom`, `fechaFin`, `cod_proyec`) VALUES
(1, 'Introducción', 'finalizada', '2026-01-19', '2026-02-08', 79),
(2, 'Análisis', 'finalizada', '2025-01-10', '2025-02-01', 75),
(3, 'Diseño', 'finalizada', '2025-02-02', '2025-03-01', 46),
(4, 'Levantamiento de requerimientos', 'finalizada', '2025-02-05', '2025-03-01', 79),
(5, 'Prueba final', 'en curso ', '2026-09-07', NULL, 91),
(6, 'Introduccion', 'en curso ', '2026-03-09', NULL, 55),
(7, 'Análisis de producto', 'en curso ', '2025-04-15', NULL, 22),
(8, 'Diseño', 'en curso ', '2025-03-18', NULL, 58),
(9, 'Prueba final', 'finalizada', '2026-09-01', '2026-09-15', 73),
(10, 'Levantamiento de requerimientos', 'finalizada', '2025-11-08', '2025-11-18', 32);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gasto`
--

CREATE TABLE `gasto` (
  `codigoUni` int(5) NOT NULL,
  `descrip` varchar(80) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `tipoGasto` varchar(50) DEFAULT NULL,
  `importe` varchar(50) DEFAULT NULL,
  `cod_Doc` int(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `gasto`
--

INSERT INTO `gasto` (`codigoUni`, `descrip`, `fecha`, `tipoGasto`, `importe`, `cod_Doc`) VALUES
(123, 'Compra de licencias', '2026-01-16', 'Software', '200000', 10),
(213, 'Salario desarrollador', '2025-09-29', 'Personal', '16000000', 5),
(258, 'Equipos de oficina', '2025-09-01', 'Material', '12000', 9),
(333, 'Compra de hosting', '2025-09-09', 'Infraestructura', '50000', 3),
(423, 'Compra de hosting', '2026-07-21', 'Infraestructura', '50000', 7),
(456, 'Compra de licencias', '2025-09-24', 'Software', '200000', 5),
(478, 'Publicidad app', '2025-09-16', 'Marketing', '70000', 4),
(777, 'Paquete premium de app ', '2025-12-13', 'Software', '200000', 3),
(895, 'Compra de cámara web', '2026-05-14', 'Material', '60000', 10),
(911, 'Salario analista', '2026-05-08', 'Personal', '5000000', 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `informatico`
--

CREATE TABLE `informatico` (
  `codInfo` int(5) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `direccion` varchar(50) DEFAULT NULL,
  `documento` varchar(20) DEFAULT NULL,
  `titulo` varchar(50) DEFAULT NULL,
  `aniosExp` varchar(20) DEFAULT NULL,
  `tipo` enum('programador','analista') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `informatico`
--

INSERT INTO `informatico` (`codInfo`, `nombre`, `direccion`, `documento`, `titulo`, `aniosExp`, `tipo`) VALUES
(103, 'Luz María Gomez', 'Calle 20A # 19B-25', '20147896', 'Desarrollo de Software', '8', 'analista'),
(125, 'Mariana Cortez', 'Circular 1 #23B-10', '78964522', 'Ingeniería de Sistemas', '13', 'programador'),
(127, 'Sofía Martínez', 'Carrera 7 #8-15', '20234567', 'Desarrollador Mobile', '3', 'programador'),
(145, 'Diego Rivera', 'Calle 5 #2-10', '20123456', 'Ingeniería de Software', '5', 'programador'),
(169, 'Kevin Guzmán', 'Transversal 3 #7-89', '45789632', 'Ciencia Computacional', '9', 'analista'),
(177, 'Juan Torres', 'Av. 10 #15-25', '20345678', 'Programador Fullstack', '4', 'programador'),
(205, 'Camila Rojas', 'Calle 8 #12-20', '20456789', 'DevOps', '6', 'analista'),
(299, 'Luis Castro', 'Calle 56AA #20-78', '45789112', 'Ingeniería Informática', '19', 'programador'),
(354, 'Susana David', 'Carrera 86 #24-104', '10258974', 'Analista de Sistemas', '11', 'analista'),
(478, 'Andrés Herrera', 'Carrera 9 #5-30', '20567890', 'Analista de Datos', '7', 'analista');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `lenguajep`
--

CREATE TABLE `lenguajep` (
  `cod_info` int(5) NOT NULL,
  `lenguaje_pro` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `lenguajep`
--

INSERT INTO `lenguajep` (`cod_info`, `lenguaje_pro`) VALUES
(125, 'C++'),
(125, 'CSS'),
(125, 'HTML5'),
(125, 'Java'),
(125, 'Phyton'),
(125, 'SQL'),
(127, 'C++'),
(127, 'Java'),
(127, 'Phyton'),
(145, 'C++'),
(145, 'HTML5'),
(145, 'Java'),
(145, 'Phyton'),
(145, 'SQL'),
(177, 'C++'),
(177, 'Java'),
(177, 'Phyton'),
(177, 'SQL'),
(299, 'C++'),
(299, 'CSS'),
(299, 'HTML5'),
(299, 'Java'),
(299, 'NoSQL'),
(299, 'Phyton'),
(299, 'SQL'),
(299, 'Swift');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `participa_en`
--

CREATE TABLE `participa_en` (
  `costePart` int(20) DEFAULT NULL,
  `totalHoras` varchar(20) DEFAULT NULL,
  `cod_info` int(5) NOT NULL,
  `cod_project` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `participa_en`
--

INSERT INTO `participa_en` (`costePart`, `totalHoras`, `cod_info`, `cod_project`) VALUES
(7000000, '84', 103, 22),
(12000000, '175', 103, 32),
(24000000, '200', 125, 61),
(12000000, '200', 145, 61),
(6000000, '50', 169, 58),
(18000000, '175', 169, 79),
(16000000, '166', 177, 22),
(20000000, '222', 205, 91),
(24000000, '200', 299, 55),
(16000000, '111', 299, 91),
(12000000, '100', 354, 46),
(20000000, '222', 478, 73);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `codProduct` int(5) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `descrip` varchar(50) DEFAULT NULL,
  `estado` enum('finalizado','no finalizado') DEFAULT NULL,
  `id_fase` int(5) DEFAULT NULL,
  `cod_info` int(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`codProduct`, `nombre`, `descrip`, `estado`, `id_fase`, `cod_info`) VALUES
(1, 'E-commerce Web', 'Tienda en línea', 'finalizado', 3, 354),
(2, 'App Inventario', 'Aplicación móvil para inventario', 'no finalizado', 7, 103),
(3, 'Dashboard Web', 'Panel web para control de inventarios', 'no finalizado', 7, 103),
(4, 'App Educativa', 'Aplicación móvil para aprendizaje', 'no finalizado', 3, 354),
(5, 'Raspberry Pi 4', 'Microcomputadora versátil para IoT, servidores peq', 'no finalizado', 8, 169),
(6, 'Arduino Uno/Nano', 'Microcontrolador para proyectos con sensores, actu', 'finalizado', 5, 205),
(7, 'Sensor kit', 'Conjunto de sensores para medir temperatura, humed', 'finalizado', 10, 103),
(8, 'Display táctil', 'Permite crear interfaces gráficas', 'no finalizado', 5, 205),
(9, 'ESP32', 'Microcontrolador con WiFi y Bluetooth integrados', 'finalizado', 8, 169),
(10, 'Xilinx ', 'Tarjeta de desarrollo FPGA para procesamiento de s', 'finalizado', 5, 205);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proyecto`
--

CREATE TABLE `proyecto` (
  `codProyec` int(5) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `aliado` varchar(50) DEFAULT NULL,
  `descrip` varchar(500) DEFAULT NULL,
  `presupuesto` int(20) DEFAULT NULL,
  `horasTotal` varchar(20) DEFAULT NULL,
  `fechaIn` date DEFAULT NULL,
  `fechaFin` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proyecto`
--

INSERT INTO `proyecto` (`codProyec`, `nombre`, `aliado`, `descrip`, `presupuesto`, `horasTotal`, `fechaIn`, `fechaFin`) VALUES
(22, 'Desarrollo Full-Stack', 'CoderHouse', 'Capacidad de construir una aplicación web completa, abarcando tanto el front-end como el back-end.', 25000000, '250', '2025-01-10', '2025-06-10'),
(32, 'Infraestructura de TI', 'Colsubsidio', ' Proyectos relacionados con el hardware y la infraestructura física', 15000000, '250', '2025-10-14', '2026-04-11'),
(46, 'E-commerce Local', 'Cámara de Comercio', 'Tienda online para pequeños negocios', 22000000, '300', '2025-02-05', '2025-07-20'),
(55, 'Migración a la nube', 'Amazon Web Services', 'Trasladar servicios y datos de una infraestructura local a plataformas en la nube. ', 30000000, '400', '2026-03-09', '2026-09-14'),
(58, 'Intenet de las cosas ', 'ITM', 'Una red intrincadamente conectada con múltiples objetos físicos que contienen sensores y software inteligente para facilitar el intercambio de información. ', 20000000, '200', '2025-01-10', '2025-06-10'),
(61, 'Machine Learning', 'Amazon Web Services', 'Utiliza modelos matemáticos para entrenar a computadoras y máquinas a aprender de los datos existentes. ', 3000000, '400', '2025-11-03', '2026-05-05'),
(73, 'Data Science', 'Hardvard University', 'Utiliza métodos científicos, procesos y sistemas para extraer información valiosa y conocimientos significativos de grandes volúmenes de datos.', 45000000, '500', '2026-01-26', '2026-09-25'),
(75, 'Sistema Escolar', 'Ministerio Educación', 'Plataforma de gestión de notas y asistencia', 15000000, '200', '2025-01-10', '2025-06-15'),
(79, 'Ciberseguridad', 'DragonJAR SAS', 'Implementación de medidas para proteger los sistemas y datos', 25000000, '350', '2026-01-19', '2026-06-26'),
(91, 'IA & Robótica', 'edX', ' La IA se implementa en robots para que puedan percibir su entorno, tomar decisiones autónomas y aprender de sus experiencias. ', 4000000, '500', '2026-01-26', '2026-09-25');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recurso`
--

CREATE TABLE `recurso` (
  `codigoId` int(5) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `descrip` varchar(50) DEFAULT NULL,
  `tipo` enum('hardware','software') DEFAULT NULL,
  `periodo` varchar(30) DEFAULT NULL,
  `id_fase` int(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `recurso`
--

INSERT INTO `recurso` (`codigoId`, `nombre`, `descrip`, `tipo`, `periodo`, `id_fase`) VALUES
(100, 'Django', 'Frameworks web de Python', 'software', '15 horas', 8),
(135, ' Motores DC con encoder', 'Para robótica y movimiento', 'hardware', '9 horas', 5),
(165, 'Módulos fingerprint ', 'Lectura de huellas dactilares 30.', 'hardware', '5 horas', 4),
(358, 'GitLab', 'Plataforma DevOps completa con CI/CD integrado', 'software', '12 horas', 5),
(633, 'Google Cloud Platform ', 'Herramientas de IA, bases de datos y hosting', 'software', '22 horas', 6),
(778, 'GitHub', ' Repositorio de código, colaboración y control de ', 'software', '20 horas', 3),
(852, 'Firebase ', 'Plataforma de Google para apps móviles y web', 'software', '4 horas', 7),
(888, 'Jira ', 'Gestión de proyectos y seguimiento de tareas', 'software', '45 horas', 10),
(920, 'Visual Studio Code', 'Editor de código multiplataforma y extensible', 'software', '40 horas', 7),
(921, 'Vue.js ', 'Frameworks para desarrollo frontend', 'software', '15 horas', 7);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `asignados_a`
--
ALTER TABLE `asignados_a`
  ADD PRIMARY KEY (`cod_project`,`cod_doc`),
  ADD KEY `cod_doc` (`cod_doc`);

--
-- Indices de la tabla `desarrolla`
--
ALTER TABLE `desarrolla`
  ADD PRIMARY KEY (`cod_info`,`id_fase`,`id_product`),
  ADD KEY `id_fase` (`id_fase`),
  ADD KEY `id_product` (`id_product`);

--
-- Indices de la tabla `docente`
--
ALTER TABLE `docente`
  ADD PRIMARY KEY (`codDocente`);

--
-- Indices de la tabla `fase`
--
ALTER TABLE `fase`
  ADD PRIMARY KEY (`numSec`),
  ADD KEY `cod_proyec` (`cod_proyec`);

--
-- Indices de la tabla `gasto`
--
ALTER TABLE `gasto`
  ADD PRIMARY KEY (`codigoUni`),
  ADD KEY `cod_Doc` (`cod_Doc`);

--
-- Indices de la tabla `informatico`
--
ALTER TABLE `informatico`
  ADD PRIMARY KEY (`codInfo`);

--
-- Indices de la tabla `lenguajep`
--
ALTER TABLE `lenguajep`
  ADD PRIMARY KEY (`cod_info`,`lenguaje_pro`);

--
-- Indices de la tabla `participa_en`
--
ALTER TABLE `participa_en`
  ADD PRIMARY KEY (`cod_info`,`cod_project`),
  ADD KEY `cod_project` (`cod_project`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`codProduct`),
  ADD KEY `id_fase` (`id_fase`),
  ADD KEY `cod_info` (`cod_info`);

--
-- Indices de la tabla `proyecto`
--
ALTER TABLE `proyecto`
  ADD PRIMARY KEY (`codProyec`);

--
-- Indices de la tabla `recurso`
--
ALTER TABLE `recurso`
  ADD PRIMARY KEY (`codigoId`),
  ADD KEY `id_fase` (`id_fase`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `docente`
--
ALTER TABLE `docente`
  MODIFY `codDocente` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `fase`
--
ALTER TABLE `fase`
  MODIFY `numSec` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `codProduct` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `recurso`
--
ALTER TABLE `recurso`
  MODIFY `codigoId` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=922;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `asignados_a`
--
ALTER TABLE `asignados_a`
  ADD CONSTRAINT `asignados_a_ibfk_1` FOREIGN KEY (`cod_project`) REFERENCES `proyecto` (`codProyec`),
  ADD CONSTRAINT `asignados_a_ibfk_2` FOREIGN KEY (`cod_doc`) REFERENCES `docente` (`codDocente`);

--
-- Filtros para la tabla `desarrolla`
--
ALTER TABLE `desarrolla`
  ADD CONSTRAINT `desarrolla_ibfk_1` FOREIGN KEY (`cod_info`) REFERENCES `informatico` (`codInfo`),
  ADD CONSTRAINT `desarrolla_ibfk_2` FOREIGN KEY (`id_fase`) REFERENCES `fase` (`numSec`),
  ADD CONSTRAINT `desarrolla_ibfk_3` FOREIGN KEY (`id_product`) REFERENCES `producto` (`codProduct`);

--
-- Filtros para la tabla `fase`
--
ALTER TABLE `fase`
  ADD CONSTRAINT `fase_ibfk_1` FOREIGN KEY (`cod_proyec`) REFERENCES `proyecto` (`codProyec`);

--
-- Filtros para la tabla `gasto`
--
ALTER TABLE `gasto`
  ADD CONSTRAINT `gasto_ibfk_1` FOREIGN KEY (`cod_Doc`) REFERENCES `docente` (`codDocente`);

--
-- Filtros para la tabla `lenguajep`
--
ALTER TABLE `lenguajep`
  ADD CONSTRAINT `lenguajep_ibfk_1` FOREIGN KEY (`cod_info`) REFERENCES `informatico` (`codInfo`);

--
-- Filtros para la tabla `participa_en`
--
ALTER TABLE `participa_en`
  ADD CONSTRAINT `participa_en_ibfk_1` FOREIGN KEY (`cod_info`) REFERENCES `informatico` (`codInfo`),
  ADD CONSTRAINT `participa_en_ibfk_2` FOREIGN KEY (`cod_project`) REFERENCES `proyecto` (`codProyec`);

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`id_fase`) REFERENCES `fase` (`numSec`),
  ADD CONSTRAINT `producto_ibfk_2` FOREIGN KEY (`cod_info`) REFERENCES `informatico` (`codInfo`);

--
-- Filtros para la tabla `recurso`
--
ALTER TABLE `recurso`
  ADD CONSTRAINT `recurso_ibfk_1` FOREIGN KEY (`id_fase`) REFERENCES `fase` (`numSec`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
