-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 16, 2024 at 02:14 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `syride`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `auth_permission`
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
(25, 'Can add user account', 7, 'add_useraccount'),
(26, 'Can change user account', 7, 'change_useraccount'),
(27, 'Can delete user account', 7, 'delete_useraccount'),
(28, 'Can view user account', 7, 'view_useraccount'),
(29, 'Can add vehicle', 8, 'add_vehicle'),
(30, 'Can change vehicle', 8, 'change_vehicle'),
(31, 'Can delete vehicle', 8, 'delete_vehicle'),
(32, 'Can view vehicle', 8, 'view_vehicle'),
(33, 'Can add vehicles', 9, 'add_vehicles'),
(34, 'Can change vehicles', 9, 'change_vehicles'),
(35, 'Can delete vehicles', 9, 'delete_vehicles'),
(36, 'Can view vehicles', 9, 'view_vehicles'),
(37, 'Can add booking', 10, 'add_booking'),
(38, 'Can change booking', 10, 'change_booking'),
(39, 'Can delete booking', 10, 'delete_booking'),
(40, 'Can view booking', 10, 'view_booking'),
(41, 'Can add pay', 11, 'add_pay'),
(42, 'Can change pay', 11, 'change_pay'),
(43, 'Can delete pay', 11, 'delete_pay'),
(44, 'Can view pay', 11, 'view_pay');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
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
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `bid` int(11) NOT NULL,
  `vid` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `vname` varchar(50) NOT NULL,
  `vnumber` varchar(9) NOT NULL,
  `seatnum` int(11) NOT NULL,
  `source` varchar(50) NOT NULL,
  `destin` varchar(50) NOT NULL,
  `tdate` date NOT NULL,
  `waitp` varchar(50) NOT NULL,
  `status` int(11) NOT NULL,
  `sneed` int(11) NOT NULL,
  `viowner` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`bid`, `vid`, `username`, `vname`, `vnumber`, `seatnum`, `source`, `destin`, `tdate`, `waitp`, `status`, `sneed`, `viowner`) VALUES
(8, 12, 'adarsh', 'activa', 'kl 9 d 55', 1, 'manjappra', 'anagamaly', '2024-04-04', 'kidnagoor', 2, 1, ''),
(9, 6, 'adarsh', 'innova', 'kl 7 d 34', 4, 'angamaly', 'ernakulam', '2024-04-23', 'aluva', 2, 4, ''),
(10, 4, 'adarsh', 'swift', 'kl 7 a 38', 2, 'angamaly', 'aluva', '2024-03-23', 'aluva', 2, 1, ''),
(11, 6, 'adarsh', 'innova', 'kl 7 d 34', 4, 'angamaly', 'ernakulam', '2024-04-23', 'aluva', 2, 1, ''),
(12, 13, 'ajith', 'ntorq', 'kl 63 j07', 1, 'Panthakal', 'angamaly', '2024-03-21', 'panthakal', 2, 1, ''),
(14, 4, 'ajith', 'swift', 'kl 7 a 38', 2, 'angamaly', 'aluva', '2024-03-23', 'ksrtc stand', 2, 1, ''),
(15, 12, 'adarsh', 'activa', 'kl 9 d 55', 1, 'manjappra', 'anagamaly', '2024-04-04', 'kidnagoor', 2, 1, ''),
(16, 1, 'adarsh', 'tata tiago', 'kl 7 c 34', 3, 'manjappra', 'angamaly', '2024-04-18', 'kidnagoor', 2, 1, ''),
(19, 15, 'adarsh', 'ntorq', 'kl 7 j145', 1, 'Panthakal', 'angamaly', '2024-04-04', 'panthakal', 2, 1, ''),
(20, 6, 'adarsh', 'innova', 'kl 7 d 34', 4, 'angamaly', 'ernakulam', '2024-04-23', 'angamaly', 2, 2, ''),
(21, 16, 'ajith', 'activa', 'kl 7 c 34', 1, 'angamaly', 'aluva', '2024-04-05', 'angamaly', 2, 1, 'antony'),
(22, 17, 'ajith', 'harrer', 'kl oi 89', 5, 'manjappra', 'aluva', '2024-04-05', 'chathapura', 2, 4, 'ruby'),
(23, 18, 'adarsh', 'i20', 'kl 7 j145', 3, 'Panthakal', 'aluva', '2024-04-05', 'panthakal', 2, 1, 'antony'),
(24, 19, 'ajith', 'innova', 'kl 7 j145', 2, 'manjappra', 'anagamaly', '2024-04-05', 'kidngoor', 2, 1, 'ruby'),
(25, 20, 'ajith', 'pleasure', 'kl 41.c 3', 1, 'manjappra', 'angamaly', '2024-04-05', 'kidnagoor', 2, 1, 'ruby'),
(26, 21, 'adarsh', 'activa 5g', 'kl 12 d 5', 1, 'malayattor', 'anagamaly', '2024-04-12', 'kalady', 0, 1, 'ruby'),
(27, 22, 'ajith', 'santro', 'kl 12 c 4', 3, 'Panthakal', 'angamaly', '2024-04-12', 'panthakal', 0, 1, 'antony'),
(28, 22, 'ajith', 'santro', 'kl 12 c 4', 3, 'Panthakal', 'angamaly', '2024-04-12', 'panthakal', 0, 1, 'antony');

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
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
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(10, 'myapp', 'booking'),
(11, 'myapp', 'pay'),
(7, 'myapp', 'useraccount'),
(8, 'myapp', 'vehicle'),
(9, 'myapp', 'vehicles'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2024-02-08 04:59:01.611071'),
(2, 'auth', '0001_initial', '2024-02-08 04:59:02.180384'),
(3, 'admin', '0001_initial', '2024-02-08 04:59:02.323914'),
(4, 'admin', '0002_logentry_remove_auto_add', '2024-02-08 04:59:02.330733'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2024-02-08 04:59:02.367877'),
(6, 'contenttypes', '0002_remove_content_type_name', '2024-02-08 04:59:02.477790'),
(7, 'auth', '0002_alter_permission_name_max_length', '2024-02-08 04:59:02.490651'),
(8, 'auth', '0003_alter_user_email_max_length', '2024-02-08 04:59:02.502655'),
(9, 'auth', '0004_alter_user_username_opts', '2024-02-08 04:59:02.506596'),
(10, 'auth', '0005_alter_user_last_login_null', '2024-02-08 04:59:02.569837'),
(11, 'auth', '0006_require_contenttypes_0002', '2024-02-08 04:59:02.572698'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2024-02-08 04:59:02.586738'),
(13, 'auth', '0008_alter_user_username_max_length', '2024-02-08 04:59:02.602605'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2024-02-08 04:59:02.619393'),
(15, 'auth', '0010_alter_group_name_max_length', '2024-02-08 04:59:02.636047'),
(16, 'auth', '0011_update_proxy_permissions', '2024-02-08 04:59:02.641904'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2024-02-08 04:59:02.658226'),
(18, 'myapp', '0001_initial', '2024-02-08 04:59:02.669137'),
(19, 'myapp', '0002_useraccount_status_alter_useraccount_role', '2024-02-08 04:59:02.685945'),
(20, 'myapp', '0003_remove_useraccount_userid_useraccount_address_and_more', '2024-02-08 04:59:02.752290'),
(21, 'myapp', '0004_remove_useraccount_panchayath_remove_useraccount_phc_and_more', '2024-02-08 04:59:02.803583'),
(22, 'myapp', '0005_rename_emil_useraccount_email', '2024-02-08 04:59:02.813238'),
(23, 'sessions', '0001_initial', '2024-02-08 04:59:02.861068'),
(24, 'myapp', '0006_vehicle', '2024-02-15 06:01:00.455116'),
(25, 'myapp', '0007_alter_vehicle_vid', '2024-02-15 07:19:59.380029'),
(26, 'myapp', '0008_vehicles_delete_vehicle', '2024-02-16 05:06:46.121052'),
(27, 'myapp', '0006_booking_vehicle', '2024-02-16 07:05:47.063984'),
(28, 'myapp', '0007_vehicle_vtype', '2024-02-22 04:31:31.403137'),
(29, 'myapp', '0008_alter_booking_vid', '2024-02-22 14:51:37.857041'),
(30, 'myapp', '0009_alter_booking_vid', '2024-02-22 14:57:45.847242'),
(31, 'myapp', '0010_alter_booking_vid', '2024-02-23 04:05:28.063095'),
(32, 'myapp', '0011_vehicle_jtime', '2024-02-23 07:25:55.720821'),
(33, 'myapp', '0012_pay', '2024-02-29 04:45:07.783436'),
(34, 'myapp', '0013_alter_pay_table', '2024-02-29 05:02:41.117647'),
(35, 'myapp', '0014_pay_bid', '2024-02-29 05:27:49.934597'),
(36, 'myapp', '0015_pay_vname_pay_vnumber', '2024-03-09 07:35:44.502399'),
(37, 'myapp', '0016_booking_sneed', '2024-03-21 07:21:37.231695'),
(38, 'myapp', '0017_pay_image', '2024-03-22 08:13:23.873031'),
(39, 'myapp', '0018_booking_viowner', '2024-04-05 06:01:19.926632'),
(40, 'myapp', '0019_pay_viowner', '2024-04-05 06:52:19.608808');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `pid` int(11) NOT NULL,
  `uname` varchar(50) NOT NULL,
  `amount` int(11) NOT NULL,
  `status` int(11) NOT NULL,
  `bid` int(11) NOT NULL,
  `vname` varchar(50) NOT NULL,
  `vnumber` varchar(9) NOT NULL,
  `image` varchar(100) NOT NULL,
  `viowner` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`pid`, `uname`, `amount`, `status`, `bid`, `vname`, `vnumber`, `image`, `viowner`) VALUES
(20, 'adarsh', 10, 2, 8, 'activa', 'kl 9 d 55', '', ''),
(21, 'adarsh', 56, 2, 9, 'innova', 'kl 7 d 34', '', ''),
(22, 'adarsh', 37, 0, 10, 'swift', 'kl 7 a 38', '', 'antony'),
(23, 'adarsh', 35, 2, 11, 'innova', 'kl 7 d 34', '', ''),
(24, 'ajith', 32, 0, 14, 'swift', 'kl 7 a 38', '', 'ruby'),
(25, 'adarsh', 10, 0, 15, 'activa', 'kl 9 d 55', '', 'ruby'),
(26, 'adarsh', 23, 2, 16, 'tata tiago', 'kl 7 c 34', '', ''),
(27, 'adarsh', 36, 0, 20, 'innova', 'kl 7 d 34', '', 'antony'),
(28, 'ajith', 68, 0, 12, 'ntorq', 'kl 63 j07', '', 'ruby'),
(29, 'adarsh', 23, 0, 19, 'ntorq', 'kl 7 j145', '', 'antony'),
(30, 'ajith', 56, 2, 22, 'innova', 'kl oi 89', '', 'ruby'),
(31, 'ajith', 20, 0, 21, 'activa', 'kl 7 c 34', '', 'antony'),
(32, 'adarsh', 20, 2, 23, 'i20', 'kl 7 j145', 'images/Screenshot_2024-04-11_183845.png', 'antony'),
(33, 'ajith', 30, 1, 24, 'innova', 'kl 7 j145', 'images/Screenshot_2_Q6LzEEl.png', 'ruby'),
(34, 'ajith', 10, 1, 25, 'pleasure', 'kl 41.c 3', 'images/Screenshot_2024-03-13_200025.png', 'ruby');

-- --------------------------------------------------------

--
-- Table structure for table `useraccount`
--

CREATE TABLE `useraccount` (
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `role` varchar(50) NOT NULL,
  `firstname` varchar(50) NOT NULL,
  `lastname` varchar(50) NOT NULL,
  `mobile` varchar(50) NOT NULL,
  `status` int(11) NOT NULL,
  `address` varchar(50) NOT NULL,
  `email` varchar(254) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `useraccount`
--

INSERT INTO `useraccount` (`username`, `password`, `role`, `firstname`, `lastname`, `mobile`, `status`, `address`, `email`) VALUES
('adarsh', 'ap', 'passenger', 'adarsh', 'ap', '9768753496', 1, 'Areeckal(h),Anappara(p.o)', 'ap123@gmail.com'),
('admin', 'admin', 'admin', '', '', '', 1, '', ''),
('ajith', 'ajith123', 'passenger', 'ajith', 'k s', '9674446889', 1, 'pathakal ,karukutti(p.o)', 'ajith@gmail.com'),
('antony', 'antony123', 'vehicle', 'antony', 'joseph', '8744485643', 1, 'pathakal ,karukutti(p.o)', 'antony123@gmail.com'),
('ruby', 'ruby12', 'vehicle', 'ruby', 'daviss', '7686535636', 1, 'thekkumthottam(p.o)', 'ruby@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `vehicle`
--

CREATE TABLE `vehicle` (
  `vid` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `vname` varchar(50) NOT NULL,
  `vnumber` varchar(9) NOT NULL,
  `seatnum` int(11) NOT NULL,
  `source` varchar(50) NOT NULL,
  `destin` varchar(50) NOT NULL,
  `tdate` date NOT NULL,
  `status` int(11) NOT NULL,
  `vtype` varchar(50) NOT NULL,
  `jtime` time(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `vehicle`
--

INSERT INTO `vehicle` (`vid`, `username`, `vname`, `vnumber`, `seatnum`, `source`, `destin`, `tdate`, `status`, `vtype`, `jtime`) VALUES
(1, 'ruby', 'tata tiago', 'kl 7 c 34', 2, 'manjappra', 'angamaly', '2024-04-18', 1, 'car 5-seater', '11:30:00.0200'),
(4, 'ruby', 'swift', 'kl 7 a 38', 1, 'angamaly', 'aluva', '2024-03-23', 1, 'TWO-WHEELER', '06:30:00.0000'),
(5, 'ruby', 'i20', 'kl 7 a 38', 4, 'manjappra', 'aluva', '2024-03-26', 1, 'CAR 5 SEATER', '11:45:00.6654'),
(6, 'ruby', 'innova', 'kl 7 d 34', 2, 'angamaly', 'ernakulam', '2024-04-23', 1, 'CAR 7 SEATER', '15:00:00.0000'),
(12, 'ruby', 'activa', 'kl 9 d 55', 0, 'manjappra', 'anagamaly', '2024-04-04', 1, 'TWO-WHEELER', '08:33:00.0000'),
(13, 'antony', 'ntorq', 'kl 63 j07', 0, 'Panthakal', 'angamaly', '2024-03-21', 1, 'TWO-WHEELER', '12:30:00.0000'),
(15, 'antony', 'ntorq', 'kl 7 j145', 0, 'Panthakal', 'angamaly', '2024-04-04', 1, 'TWO-WHEELER', '12:00:00.0000'),
(16, 'ruby', 'activa', 'kl 7 c 34', 0, 'angamaly', 'aluva', '2024-04-05', 1, 'TWO-WHEELER', '11:27:00.0000'),
(17, 'ruby', 'innova', 'kl oi 89', 1, 'manjappra', 'aluva', '2024-04-05', 1, 'CAR 7 SEATER', '11:36:00.0000'),
(18, 'antony', 'i20', 'kl 7 j145', 2, 'Panthakal', 'aluva', '2024-04-05', 1, 'CAR 5 SEATER', '08:44:00.0000'),
(19, 'ruby', 'innova', 'kl 7 j145', -1, 'manjappra', 'anagamaly', '2024-04-05', 1, 'CAR 5 SEATER', '12:19:00.0000'),
(20, 'ruby', 'pleasure', 'kl 41.c 3', -1, 'manjappra', 'angamaly', '2024-04-05', 1, 'TWO-WHEELER', '15:19:00.0000'),
(21, 'ruby', 'activa 5g', 'kl 12 d 5', -1, 'malayattor', 'anagamaly', '2024-04-12', 1, 'TWO-WHEELER', '11:14:00.0000'),
(22, 'antony', 'santro', 'kl 12 c 4', -1, 'Panthakal', 'angamaly', '2024-04-12', 1, 'CAR 5 SEATER', '08:15:00.0000');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`bid`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`pid`);

--
-- Indexes for table `useraccount`
--
ALTER TABLE `useraccount`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `vehicle`
--
ALTER TABLE `vehicle`
  ADD PRIMARY KEY (`vid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `bid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `pid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `vehicle`
--
ALTER TABLE `vehicle`
  MODIFY `vid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
