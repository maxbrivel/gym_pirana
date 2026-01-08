-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 08-01-2026 a las 04:42:22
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
-- Base de datos: `gym_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add instructor', 7, 'add_instructor'),
(26, 'Can change instructor', 7, 'change_instructor'),
(27, 'Can delete instructor', 7, 'delete_instructor'),
(28, 'Can view instructor', 7, 'view_instructor'),
(29, 'Can add plan', 8, 'add_plan'),
(30, 'Can change plan', 8, 'change_plan'),
(31, 'Can delete plan', 8, 'delete_plan'),
(32, 'Can view plan', 8, 'view_plan'),
(33, 'Can add socio', 9, 'add_socio'),
(34, 'Can change socio', 9, 'change_socio'),
(35, 'Can delete socio', 9, 'delete_socio'),
(36, 'Can view socio', 9, 'view_socio'),
(37, 'Can add asistencia', 10, 'add_asistencia'),
(38, 'Can change asistencia', 10, 'change_asistencia'),
(39, 'Can delete asistencia', 10, 'delete_asistencia'),
(40, 'Can view asistencia', 10, 'view_asistencia');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$600000$owAG6RgXrPOmJQN7RHNI6b$inc5X2c0YEDZHd6q0ID/C8fl/s5+943zWEMT1MbxGGM=', '2026-01-07 17:33:34.769628', 0, 'Max', '', '', '', 0, 1, '2026-01-02 18:03:29.268370'),
(2, 'pbkdf2_sha256$600000$Un9bbpf4cqcBv6zrRoemSQ$kD16/ZO7BfmnQ5cVO/Zv4lFW6X/MEWv0+fVUWXEcEww=', NULL, 0, 'Daniela', '', '', '', 0, 1, '2026-01-02 18:35:32.952534'),
(3, 'pbkdf2_sha256$600000$LHKpWK45WNvMJZGZDSXcZy$AhraVUwga74fz+R7H+AWhODMUlsNu5O4ERl7cm42XJQ=', '2026-01-03 16:40:43.295663', 0, 'Alondra', '', '', '', 0, 1, '2026-01-02 21:32:21.219878'),
(4, 'pbkdf2_sha256$600000$JEGLLmAnuFx8L65rXdcMnE$W/Adl/a7myMsNhF1fTAKpDv/mf7ngOlwSFiIHexGjcc=', '2026-01-03 20:08:44.816635', 0, 'Hector', '', '', '', 0, 1, '2026-01-03 16:30:31.865047'),
(5, 'pbkdf2_sha256$600000$9XrKgno9qPbiZ2Ojarbi9A$diowCuARvTEtG2hYexfOKmoXMnitsH6qDuD0jcexHdg=', '2026-01-03 20:36:55.705686', 0, 'Pedro', '', '', '', 0, 1, '2026-01-03 20:29:18.634771');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(10, 'gestion_gym', 'asistencia'),
(7, 'gestion_gym', 'instructor'),
(8, 'gestion_gym', 'plan'),
(9, 'gestion_gym', 'socio'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-01-02 18:00:12.462547'),
(2, 'auth', '0001_initial', '2026-01-02 18:00:13.005155'),
(3, 'admin', '0001_initial', '2026-01-02 18:00:13.111897'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-01-02 18:00:13.120984'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-01-02 18:00:13.127990'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-01-02 18:00:13.189997'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-01-02 18:00:13.258352'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-01-02 18:00:13.275348'),
(9, 'auth', '0004_alter_user_username_opts', '2026-01-02 18:00:13.287345'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-01-02 18:00:13.344727'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-01-02 18:00:13.347727'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-01-02 18:00:13.360728'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-01-02 18:00:13.379273'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-01-02 18:00:13.397287'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-01-02 18:00:13.414608'),
(16, 'auth', '0011_update_proxy_permissions', '2026-01-02 18:00:13.429107'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-01-02 18:00:13.451307'),
(18, 'gestion_gym', '0001_initial', '2026-01-02 18:00:13.787901'),
(19, 'sessions', '0001_initial', '2026-01-02 18:00:13.817820'),
(20, 'gestion_gym', '0002_plan_descripcion', '2026-01-02 19:01:13.268866'),
(21, 'gestion_gym', '0003_socio_fecha_inicio_plan', '2026-01-02 21:36:43.421251'),
(22, 'gestion_gym', '0004_socio_pago_acreditado', '2026-01-02 22:16:26.962219');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('9l57kqqz0c44s9yyy3pl78mahtkyae7a', '.eJxVjDsOwjAQBe_iGlnxb-1Q0nOGaL1r4wCypTipEHeHSCmgfTPzXmLCbS3T1tMyzSzOQonT7xaRHqnugO9Yb01Sq-syR7kr8qBdXhun5-Vw_w4K9vKtQQ_GKgKXvM06oWX2QwgUySoXFAQwYPIYCQDIEuVBK8cG2akxJ4_i_QHKszem:1vbjW6:QlsPS0pp4-ZrelsTg7w5ekRY3iLABgY0Og8pWhyg3Jo', '2026-01-16 18:04:50.342201'),
('i9tsem778zcwaya8f6haztaevpf1cfdm', '.eJxVjDsOwjAQBe_iGlnxb-1Q0nOGaL1r4wCypTipEHeHSCmgfTPzXmLCbS3T1tMyzSzOQonT7xaRHqnugO9Yb01Sq-syR7kr8qBdXhun5-Vw_w4K9vKtQQ_GKgKXvM06oWX2QwgUySoXFAQwYPIYCQDIEuVBK8cG2akxJ4_i_QHKszem:1vdXPa:s_xYs8XMlIq20XaGs70Nq2xWfpV9kFNmmt5Khnn0i4I', '2026-01-21 17:33:34.773909');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestion_gym_asistencia`
--

CREATE TABLE `gestion_gym_asistencia` (
  `id` bigint(20) NOT NULL,
  `fecha_hora` datetime(6) NOT NULL,
  `socio_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestion_gym_instructor`
--

CREATE TABLE `gestion_gym_instructor` (
  `id` bigint(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `nacimiento` date DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `descripcion` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `gestion_gym_instructor`
--

INSERT INTO `gestion_gym_instructor` (`id`, `nombre`, `nacimiento`, `direccion`, `descripcion`) VALUES
(1, 'Alberto', '1999-12-24', 'totolac', 'Enfocados en el trabajo del pecho'),
(2, 'Arturo', '1999-04-30', 'los reyes', 'Cardio '),
(3, 'Salvador', '1987-05-10', 'tlalpan', 'enfocados en los sueños'),
(4, 'Sevilla', '2006-08-04', 'la trinidad', 'Enfocados en un cambi fisico , años de experiencia y entrenamiento');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestion_gym_plan`
--

CREATE TABLE `gestion_gym_plan` (
  `id` bigint(20) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `periodo` varchar(50) NOT NULL,
  `descripcion` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `gestion_gym_plan`
--

INSERT INTO `gestion_gym_plan` (`id`, `tipo`, `precio`, `periodo`, `descripcion`) VALUES
(2, 'fit pro', 400.00, 'mensual', 'Para obtener un cambio fisico');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestion_gym_socio`
--

CREATE TABLE `gestion_gym_socio` (
  `id` bigint(20) NOT NULL,
  `nacimiento` date NOT NULL,
  `peso` decimal(5,2) NOT NULL,
  `altura` decimal(3,2) NOT NULL,
  `direccion` varchar(255) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `fecha_inscripcion` date NOT NULL,
  `instructor_id` bigint(20) DEFAULT NULL,
  `plan_id` bigint(20) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `fecha_inicio_plan` date DEFAULT NULL,
  `pago_acreditado` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `gestion_gym_socio`
--

INSERT INTO `gestion_gym_socio` (`id`, `nacimiento`, `peso`, `altura`, `direccion`, `telefono`, `fecha_inscripcion`, `instructor_id`, `plan_id`, `user_id`, `fecha_inicio_plan`, `pago_acreditado`) VALUES
(1, '2005-01-03', 80.00, 1.70, 'palmas 49 huiloapan', '2461803351', '2026-01-02', 1, 2, 1, '2026-01-02', 0),
(2, '2006-09-22', 54.00, 1.54, 'porgreso', '2462245634', '2026-01-02', NULL, NULL, 2, NULL, 0),
(3, '2004-07-15', 65.00, 1.65, 'axotla', '24623456', '2026-01-02', 3, 2, 3, '2026-01-03', 1),
(4, '2004-08-03', 78.00, 1.70, 'tecamac', '2462347898761', '2026-01-03', 4, 2, 4, '2026-01-03', 1),
(5, '2002-05-01', 76.00, 1.64, 'pinos', '1234567876', '2026-01-03', 3, 2, 5, '2026-01-03', 0);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indices de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indices de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indices de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indices de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indices de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indices de la tabla `gestion_gym_asistencia`
--
ALTER TABLE `gestion_gym_asistencia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `gestion_gym_asistencia_socio_id_0993458b_fk_gestion_gym_socio_id` (`socio_id`);

--
-- Indices de la tabla `gestion_gym_instructor`
--
ALTER TABLE `gestion_gym_instructor`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `gestion_gym_plan`
--
ALTER TABLE `gestion_gym_plan`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `gestion_gym_socio`
--
ALTER TABLE `gestion_gym_socio`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `gestion_gym_socio_instructor_id_9ba930b8_fk_gestion_g` (`instructor_id`),
  ADD KEY `gestion_gym_socio_plan_id_204cd22a_fk_gestion_gym_plan_id` (`plan_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `gestion_gym_asistencia`
--
ALTER TABLE `gestion_gym_asistencia`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `gestion_gym_instructor`
--
ALTER TABLE `gestion_gym_instructor`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `gestion_gym_plan`
--
ALTER TABLE `gestion_gym_plan`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `gestion_gym_socio`
--
ALTER TABLE `gestion_gym_socio`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Filtros para la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Filtros para la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `gestion_gym_asistencia`
--
ALTER TABLE `gestion_gym_asistencia`
  ADD CONSTRAINT `gestion_gym_asistencia_socio_id_0993458b_fk_gestion_gym_socio_id` FOREIGN KEY (`socio_id`) REFERENCES `gestion_gym_socio` (`id`);

--
-- Filtros para la tabla `gestion_gym_socio`
--
ALTER TABLE `gestion_gym_socio`
  ADD CONSTRAINT `gestion_gym_socio_instructor_id_9ba930b8_fk_gestion_g` FOREIGN KEY (`instructor_id`) REFERENCES `gestion_gym_instructor` (`id`),
  ADD CONSTRAINT `gestion_gym_socio_plan_id_204cd22a_fk_gestion_gym_plan_id` FOREIGN KEY (`plan_id`) REFERENCES `gestion_gym_plan` (`id`),
  ADD CONSTRAINT `gestion_gym_socio_user_id_4ed65481_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
