-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         12.0.2-MariaDB - mariadb.org binary distribution
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.13.0.7147
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para bdautogestion
CREATE DATABASE IF NOT EXISTS `bdautogestion` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;
USE `bdautogestion`;

-- Volcando estructura para tabla bdautogestion.apprentice
CREATE TABLE IF NOT EXISTS `apprentice` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  `ficha_id` bigint(20) DEFAULT NULL,
  `person_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `person_id` (`person_id`),
  KEY `apprentice_ficha_id_a62ad047_fk_ficha_id` (`ficha_id`),
  CONSTRAINT `apprentice_ficha_id_a62ad047_fk_ficha_id` FOREIGN KEY (`ficha_id`) REFERENCES `ficha` (`id`),
  CONSTRAINT `apprentice_person_id_844b612e_fk_person_id` FOREIGN KEY (`person_id`) REFERENCES `person` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.apprentice: ~1 rows (aproximadamente)
INSERT INTO `apprentice` (`id`, `active`, `delete_at`, `ficha_id`, `person_id`) VALUES
	(1, 1, NULL, NULL, 1);

-- Volcando estructura para tabla bdautogestion.asignation_instructor
CREATE TABLE IF NOT EXISTS `asignation_instructor` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `date_asignation` date NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  `instructor_id` bigint(20) NOT NULL,
  `request_asignation_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `request_asignation_id` (`request_asignation_id`),
  KEY `asignation_instructor_instructor_id_d4c96c63_fk_instructor_id` (`instructor_id`),
  CONSTRAINT `asignation_instructo_request_asignation_i_02f20a30_fk_request_a` FOREIGN KEY (`request_asignation_id`) REFERENCES `request_asignation` (`id`),
  CONSTRAINT `asignation_instructor_instructor_id_d4c96c63_fk_instructor_id` FOREIGN KEY (`instructor_id`) REFERENCES `instructor` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.asignation_instructor: ~0 rows (aproximadamente)

-- Volcando estructura para tabla bdautogestion.asignation_instructor_history
CREATE TABLE IF NOT EXISTS `asignation_instructor_history` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `old_instructor_id` int(11) NOT NULL,
  `message` longtext NOT NULL,
  `date` datetime(6) NOT NULL,
  `asignation_instructor_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `asignation_instructo_asignation_instructo_15f8ef25_fk_asignatio` (`asignation_instructor_id`),
  CONSTRAINT `asignation_instructo_asignation_instructo_15f8ef25_fk_asignatio` FOREIGN KEY (`asignation_instructor_id`) REFERENCES `asignation_instructor` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.asignation_instructor_history: ~0 rows (aproximadamente)

-- Volcando estructura para tabla bdautogestion.base_colors
CREATE TABLE IF NOT EXISTS `base_colors` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `hexagonal_value` varchar(7) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.base_colors: ~0 rows (aproximadamente)

-- Volcando estructura para tabla bdautogestion.boss
CREATE TABLE IF NOT EXISTS `boss` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name_boss` varchar(100) NOT NULL,
  `phone_number` bigint(20) NOT NULL,
  `email_boss` varchar(100) NOT NULL,
  `position` varchar(100) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  `enterprise_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `boss_enterprise_id_4ff2a0c5_fk_enterprise_id` (`enterprise_id`),
  CONSTRAINT `boss_enterprise_id_4ff2a0c5_fk_enterprise_id` FOREIGN KEY (`enterprise_id`) REFERENCES `enterprise` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.boss: ~0 rows (aproximadamente)

-- Volcando estructura para tabla bdautogestion.center
CREATE TABLE IF NOT EXISTS `center` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `code_center` bigint(20) NOT NULL,
  `address` varchar(255) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  `regional_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code_center` (`code_center`),
  KEY `center_regional_id_faced221_fk_regional_id` (`regional_id`),
  CONSTRAINT `center_regional_id_faced221_fk_regional_id` FOREIGN KEY (`regional_id`) REFERENCES `regional` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.center: ~26 rows (aproximadamente)
INSERT INTO `center` (`id`, `name`, `code_center`, `address`, `active`, `delete_at`, `regional_id`) VALUES
	(1, 'Centro de Biotecnología Agropecuaria', 1001, 'Calle 166 No. 52-05, Bogotá D.C.', 1, NULL, 1),
	(2, 'Centro de Diseño y Metrología', 1002, 'Calle 52 No. 13-65, Bogotá D.C.', 1, NULL, 1),
	(3, 'Centro de Electricidad y Automatización Industrial', 1003, 'Calle 57 No. 8-69, Bogotá D.C.', 1, NULL, 1),
	(4, 'Centro de Gestión de Mercados, Logística y TIC', 1004, 'Carrera 30 No. 17-52, Bogotá D.C.', 1, NULL, 1),
	(5, 'Centro de Servicios y Gestión Empresarial', 2001, 'Calle 52 No. 48-30, Medellín, Antioquia', 1, NULL, 2),
	(6, 'Centro de Tecnología de la Manufactura Avanzada', 2002, 'Carrera 75 No. 42-169, Medellín, Antioquia', 1, NULL, 2),
	(7, 'Centro Minero', 2003, 'Carrera 80 No. 65-223, Medellín, Antioquia', 1, NULL, 2),
	(8, 'Centro de Gestión Tecnológica de Servicios', 3001, 'Carrera 15 No. 14-50, Cali, Valle del Cauca', 1, NULL, 3),
	(9, 'Centro de Biotecnología Industrial', 3002, 'Carrera 52 No. 2 Bis-15, Cali, Valle del Cauca', 1, NULL, 3),
	(10, 'Centro Agropecuario de Buga', 3003, 'Carrera 18 No. 2-24, Buga, Valle del Cauca', 1, NULL, 3),
	(11, 'Centro Industrial y de Aviación', 4001, 'Carrera 46 No. 85-35, Barranquilla, Atlántico', 1, NULL, 4),
	(12, 'Centro de Comercio y Servicios', 4002, 'Calle 30 No. 15-20, Barranquilla, Atlántico', 1, NULL, 4),
	(13, 'Centro de Tecnologías del Gas y Petróleo', 5001, 'Carrera 21 No. 37-52, Bucaramanga, Santander', 1, NULL, 5),
	(14, 'Centro de Gestión Industrial', 5002, 'Calle 35 No. 8-43, Bucaramanga, Santander', 1, NULL, 5),
	(15, 'Centro Agropecuario y de Biotecnología El Porvenir', 5003, 'Km 13 Vía Rionegro, Rionegro, Santander', 1, NULL, 5),
	(16, 'Centro de Desarrollo Agroempresarial', 6001, 'Calle 8 No. 4-19, Fusagasugá, Cundinamarca', 1, NULL, 6),
	(17, 'Centro de Gestión y Fortalecimiento Socioempresarial', 6002, 'Carrera 7 No. 12-45, Fusagasugá, Cundinamarca', 1, NULL, 6),
	(18, 'Centro de la Industria, la Empresa y los Servicios', 7001, 'Carrera 5 No. 8-45, Neiva, Huila', 1, NULL, 7),
	(19, 'Centro Agropecuario La Granja', 7002, 'Km 7 Vía Neiva-Espinal, Neiva, Huila', 1, NULL, 7),
	(20, 'Centro de Desarrollo Agroindustrial y Empresarial', 7003, 'Carrera 4 No. 8-15, Pitalito, Huila', 1, NULL, 7),
	(21, 'Centro de la Industria Petrolera', 8001, 'Avenida 4 No. 12-52, Cúcuta, Norte de Santander', 1, NULL, 8),
	(22, 'Centro Agropecuario La Granja', 8002, 'Carrera 11 No. 10-45, Ocaña, Norte de Santander', 1, NULL, 8),
	(23, 'Centro Náutico Pesquero', 9001, 'Calle 30 No. 17-25, Cartagena, Bolívar', 1, NULL, 9),
	(24, 'Centro de Industria y Construcción', 9002, 'Zona Industrial Mamonal, Cartagena, Bolívar', 1, NULL, 9),
	(25, 'Centro de la Macarena', 10001, 'Calle 32 No. 28-15, Villavicencio, Meta', 1, NULL, 10),
	(26, 'Centro Agropecuario La Macarena', 10002, 'Carrera 11 No. 15-30, Villavicencio, Meta', 1, NULL, 10);

-- Volcando estructura para tabla bdautogestion.document_type
CREATE TABLE IF NOT EXISTS `document_type` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `acronyms` varchar(20) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.document_type: ~8 rows (aproximadamente)
INSERT INTO `document_type` (`id`, `name`, `acronyms`, `active`, `delete_at`) VALUES
	(1, 'Cédula de Ciudadanía', 'CC', 1, NULL),
	(2, 'Tarjeta de Identidad', 'TI', 1, NULL),
	(3, 'Cédula de Extranjería', 'CE', 1, NULL),
	(4, 'Pasaporte', 'PASSPORT', 1, NULL),
	(5, 'Número ciego - SENA', 'NUMERO_CIEGO_SENA', 1, NULL),
	(6, 'Documento Nacional de Identificación', 'DNI', 1, NULL),
	(7, 'Número de Identificación Tributaria', 'NIT', 1, NULL),
	(8, 'Permiso por Protección Temporal', 'PERMISO_TEMPORAL', 1, NULL);

-- Volcando estructura para tabla bdautogestion.enterprise
CREATE TABLE IF NOT EXISTS `enterprise` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name_enterprise` varchar(100) NOT NULL,
  `locate` varchar(255) NOT NULL,
  `nit_enterprise` varchar(20) NOT NULL,
  `email_enterprise` varchar(100) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.enterprise: ~0 rows (aproximadamente)

-- Volcando estructura para tabla bdautogestion.ficha
CREATE TABLE IF NOT EXISTS `ficha` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `file_number` bigint(20) NOT NULL,
  `type_modality` varchar(50) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  `program_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `file_number` (`file_number`),
  KEY `ficha_program_id_78f4f261_fk_program_id` (`program_id`),
  CONSTRAINT `ficha_program_id_78f4f261_fk_program_id` FOREIGN KEY (`program_id`) REFERENCES `program` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.ficha: ~2 rows (aproximadamente)
INSERT INTO `ficha` (`id`, `file_number`, `type_modality`, `active`, `delete_at`, `program_id`) VALUES
	(1, 2901817, 'Presencial', 1, NULL, 1),
	(2, 2901885, 'Virtual', 1, NULL, 2);

-- Volcando estructura para tabla bdautogestion.form
CREATE TABLE IF NOT EXISTS `form` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `path` varchar(255) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.form: ~11 rows (aproximadamente)
INSERT INTO `form` (`id`, `name`, `description`, `path`, `active`, `delete_at`) VALUES
	(1, 'Administración', 'Sección de control de administración del sistema (módulo seguridad)', '/admin', 1, NULL),
	(2, 'Registro Masivo', 'Registro de usuarios masivamente mediante plantillas de excel', '/mass-registration', 1, NULL),
	(3, 'Inicio', 'Inicio del sistema', '/home', 1, NULL),
	(4, 'Solicitud', 'Solicitud de aprendiz para asignación de instructor', '/request-registration', 1, NULL),
	(5, 'Reasignar', 'El coordinador reasigna instructor a aprendiz', '/reassign', 1, NULL),
	(6, 'Seguimiento', 'El instructor hace seguimiento a los aprendices', '/following', 1, NULL),
	(7, 'Historial de seguimiento', 'Historial de todos los seguimientos', '/following-history', 1, NULL),
	(8, 'Evaluar visita final', 'El coordinador evalúa la visita final', '/evaluate-final-visit', 1, NULL),
	(9, 'Asignar', 'El coordinador asigna instructor a aprendiz', '/assign', 1, NULL),
	(10, 'Registrar EP', 'Operador sofia plus deja su mensaje', '/register-ep', 1, NULL),
	(11, 'Valoración solicitud', 'Instructor valora previamente una solictud', '/application-evaluation', 1, NULL);

-- Volcando estructura para tabla bdautogestion.form_module
CREATE TABLE IF NOT EXISTS `form_module` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `active` tinyint(1) NOT NULL,
  `deleted_at` datetime(6) DEFAULT NULL,
  `form_id` bigint(20) NOT NULL,
  `module_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `form_module_form_id_cc286c84_fk_form_id` (`form_id`),
  KEY `form_module_module_id_5e7c1da5_fk_module_id` (`module_id`),
  CONSTRAINT `form_module_form_id_cc286c84_fk_form_id` FOREIGN KEY (`form_id`) REFERENCES `form` (`id`),
  CONSTRAINT `form_module_module_id_5e7c1da5_fk_module_id` FOREIGN KEY (`module_id`) REFERENCES `module` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.form_module: ~11 rows (aproximadamente)
INSERT INTO `form_module` (`id`, `active`, `deleted_at`, `form_id`, `module_id`) VALUES
	(1, 1, NULL, 1, 2),
	(2, 1, NULL, 2, 2),
	(3, 1, NULL, 3, 1),
	(4, 1, NULL, 4, 3),
	(5, 1, NULL, 6, 3),
	(6, 1, NULL, 5, 3),
	(7, 1, NULL, 7, 3),
	(8, 1, NULL, 8, 3),
	(9, 1, NULL, 9, 3),
	(10, 1, NULL, 10, 3),
	(11, 1, NULL, 11, 3);

-- Volcando estructura para tabla bdautogestion.human_talent
CREATE TABLE IF NOT EXISTS `human_talent` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone_number` bigint(20) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  `enterprise_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `human_talent_enterprise_id_f593d012_fk_enterprise_id` (`enterprise_id`),
  CONSTRAINT `human_talent_enterprise_id_f593d012_fk_enterprise_id` FOREIGN KEY (`enterprise_id`) REFERENCES `enterprise` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.human_talent: ~0 rows (aproximadamente)

-- Volcando estructura para tabla bdautogestion.instructor
CREATE TABLE IF NOT EXISTS `instructor` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `contract_start_date` date NOT NULL,
  `contract_end_date` date NOT NULL,
  `assigned_learners` int(11) DEFAULT NULL,
  `max_assigned_learners` int(11) DEFAULT NULL,
  `is_followup_instructor` tinyint(1) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  `contract_type_id` bigint(20) NOT NULL,
  `knowledge_area_id` bigint(20) NOT NULL,
  `person_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `person_id` (`person_id`),
  KEY `instructor_contract_type_id_f7060b2a_fk_type_contract_id` (`contract_type_id`),
  KEY `instructor_knowledge_area_id_5b28fc07_fk_knowledge_area_id` (`knowledge_area_id`),
  CONSTRAINT `instructor_contract_type_id_f7060b2a_fk_type_contract_id` FOREIGN KEY (`contract_type_id`) REFERENCES `type_contract` (`id`),
  CONSTRAINT `instructor_knowledge_area_id_5b28fc07_fk_knowledge_area_id` FOREIGN KEY (`knowledge_area_id`) REFERENCES `knowledge_area` (`id`),
  CONSTRAINT `instructor_person_id_56decd97_fk_person_id` FOREIGN KEY (`person_id`) REFERENCES `person` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.instructor: ~4 rows (aproximadamente)
INSERT INTO `instructor` (`id`, `contract_start_date`, `contract_end_date`, `assigned_learners`, `max_assigned_learners`, `is_followup_instructor`, `active`, `delete_at`, `contract_type_id`, `knowledge_area_id`, `person_id`) VALUES
	(1, '2024-01-15', '2025-01-15', 0, 0, 0, 1, NULL, 2, 1, 2),
	(2, '2023-08-01', '2024-08-01', 0, 80, 1, 1, NULL, 1, 1, 3),
	(3, '2023-08-01', '2024-08-01', 0, 0, 0, 1, NULL, 1, 1, 4),
	(4, '2023-08-01', '2024-08-01', 0, 0, 0, 1, NULL, 1, 1, 5);

-- Volcando estructura para tabla bdautogestion.knowledge_area
CREATE TABLE IF NOT EXISTS `knowledge_area` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.knowledge_area: ~1 rows (aproximadamente)
INSERT INTO `knowledge_area` (`id`, `name`, `description`, `active`, `delete_at`) VALUES
	(1, 'Diseño', 'Pertenece al área de diseño', 1, NULL);

-- Volcando estructura para tabla bdautogestion.legal_document
CREATE TABLE IF NOT EXISTS `legal_document` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `type` varchar(100) NOT NULL,
  `title` varchar(255) NOT NULL,
  `effective_date` date NOT NULL,
  `last_update` date DEFAULT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.legal_document: ~2 rows (aproximadamente)
INSERT INTO `legal_document` (`id`, `type`, `title`, `effective_date`, `last_update`, `active`, `delete_at`) VALUES
	(1, 'terms', 'Términos y condiciones', '2025-10-01', '2025-10-01', 1, NULL),
	(2, 'privacy', 'Política de privacidad', '2025-10-01', '2025-10-01', 1, NULL);

-- Volcando estructura para tabla bdautogestion.legal_section
CREATE TABLE IF NOT EXISTS `legal_section` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order` int(11) NOT NULL,
  `code` varchar(20) NOT NULL,
  `title` varchar(200) NOT NULL,
  `content` longtext DEFAULT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  `document_id` bigint(20) NOT NULL,
  `parent_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `legal_section_document_id_11d5a96f_fk_legal_document_id` (`document_id`),
  KEY `legal_section_parent_id_4aff9ec0_fk_legal_section_id` (`parent_id`),
  CONSTRAINT `legal_section_document_id_11d5a96f_fk_legal_document_id` FOREIGN KEY (`document_id`) REFERENCES `legal_document` (`id`),
  CONSTRAINT `legal_section_parent_id_4aff9ec0_fk_legal_section_id` FOREIGN KEY (`parent_id`) REFERENCES `legal_section` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.legal_section: ~27 rows (aproximadamente)
INSERT INTO `legal_section` (`id`, `order`, `code`, `title`, `content`, `active`, `delete_at`, `document_id`, `parent_id`) VALUES
	(1, 1, '1', 'Aceptación de los términos', 'Al acceder y utilizar los servicios del SENA (Servicio Nacional de Aprendizaje), usted acepta estar sujeto a estos términos y condiciones de uso. Si no está de acuerdo con alguno de estos términos, no debe utilizar nuestros servicios. El SENA se reserva el derecho de modificar estos términos en cualquier momento. Las modificaciones entrarán en vigor inmediatamente después de su publicación en este sitio web.', 1, NULL, 1, NULL),
	(2, 2, '2', 'Descripción de los servicios', 'El SENA ofrece formación profesional integral gratuita en los siguientes servicios:\n - Programas de formación técnica y tecnológica\n - Cursos complementarios virtuales y presenciales\n - Servicios de empleabilidad y emprendimiento\n - Plataformas educativas digitales (Sofia Plus, LMS SENA)\n - Servicios de bienestar al aprendiz\n - Certificación de competencias laborales', 1, NULL, 1, NULL),
	(3, 3, '3', 'Obligaciones del usuario', NULL, 1, NULL, 1, NULL),
	(4, 4, '4', 'Derechos de propiedad intelectual', 'Todo el contenido disponible en las plataformas del SENA, incluyendo pero no limitado a textos, gráficos, logotipos, iconos, imágenes, clips de audio, descargas digitales y compilaciones de datos, es propiedad del SENA o de sus proveedores de contenido y está protegido por las leyes de derechos de autor de Colombia e internacionales. Los usuarios pueden utilizar el contenido únicamente para fines educativos personales y no comerciales, respetando siempre los créditos correspondientes.', 1, NULL, 1, NULL),
	(5, 5, '5', 'Protección de datos personales', 'El SENA se compromete a proteger la privacidad de los usuarios conforme a la Ley 1581 de 2012 y el Decreto 1377 de 2013 sobre Protección de Datos Personales en Colombia. Para más información sobre cómo recopilamos, utilizamos y protegemos sus datos personales, consulte nuestra Política de Privacidad.', 1, NULL, 1, NULL),
	(6, 6, '6', 'Limitación de responsabilidad', 'El SENA no será responsable por daños directos, indirectos, incidentales, especiales o consecuenciales que resulten del uso o la imposibilidad de uso de nuestros servicios. Nos esforzamos por mantener la disponibilidad continua de nuestros servicios, pero no garantizamos que estén libres de interrupciones, errores o virus.', 1, NULL, 1, NULL),
	(7, 7, '7', 'Terminación del servicio', 'El SENA se reserva el derecho de suspender o terminar el acceso a sus servicios a cualquier usuario que viole estos términos y condiciones, sin previo aviso. Los usuarios pueden solicitar la terminación de su cuenta en cualquier momento contactando a nuestro servicio de soporte.', 1, NULL, 1, NULL),
	(8, 8, '8', 'Ley Aplicable y jurisdicción', 'Estos términos y condiciones se rigen por las leyes de la República de Colombia. Cualquier disputa que surja en relación con estos términos será sometida a la jurisdicción exclusiva de los tribunales competentes de Bogotá D.C., Colombia.', 1, NULL, 1, NULL),
	(9, 1, '3.1', 'Requisitos de registro', '- Proporcionar información verdadera, precisa y completa\n - Mantener actualizada su información personal\n - Ser responsables de la confidencialidad de sus credenciales\n - Cumplir con los requisitos académicos establecidos', 1, NULL, 1, 3),
	(10, 2, '3.2', 'Conducta del usuario', '- Respetar las normas de convivencia institucional\n - No utilizar los servicios para fines ilegales o no autorizados\n - Mantener un comportamiento ético y profesional\n - Respetar los derechos de propiedad intelectual\n - No compartir contenido inapropiado o ofensivo', 1, NULL, 1, 3),
	(11, 1, '1', 'Información que recopilamos', NULL, 1, NULL, 2, NULL),
	(12, 1, '1.1', 'Información personal', 'Nombres y apellidos completos\nNúmero de identificación\nFecha de nacimiento\nDirección de residencia\nCorreo electrónico\nNúmero de teléfono\nInformación académica y profesional\nEstado socioeconómico (cuando aplique)', 1, NULL, 2, 11),
	(13, 2, '1.2', 'Información técnica', 'Dirección IP\nTipo de navegador y versión\nSistema operativo\nPáginas visitadas y tiempo de permanencia\nCookies y tecnologías similares', 1, NULL, 2, 11),
	(14, 2, '2', 'Uso de la información', NULL, 1, NULL, 2, NULL),
	(15, 1, '2.1', 'Servicios educativos', 'Gestión de inscripciones y matrículas\nSeguimiento académico y evaluación\nEmisión de certificados y títulos\nComunicación sobre programas y cursos', 1, NULL, 2, 14),
	(16, 2, '2.2', 'Servicios administrativos', 'Verificación de identidad\nGestión de pagos (cuando aplique)\nSoporte técnico y atención al usuario\nCumplimiento de obligaciones legales', 1, NULL, 2, 14),
	(17, 3, '2.3', 'Mejora de servicios', 'Análisis estadístico y de rendimiento\nPersonalización de la experiencia educativa\nDesarrollo de nuevos programas formativos\nInvestigación educativa institucional', 1, NULL, 2, 14),
	(18, 3, '3', 'Protección de datos', NULL, 1, NULL, 2, NULL),
	(19, 1, '3.1', 'Medidas técnicas', 'Cifrado de datos en tránsito y en reposo\nFirewalls y sistemas de detección de intrusiones\nCopias de seguridad regulares\nActualizaciones de seguridad constantes\nControl de acceso basado en roles', 1, NULL, 2, 18),
	(20, 2, '3.2', 'Medidas organizativas', 'Políticas internas de manejo de datos\nCapacitación del personal en protección de datos\nProcedimientos de respuesta a incidentes\nAuditorías regulares de seguridad\nAcuerdos de confidencialidad con terceros', 1, NULL, 2, 18),
	(21, 4, '4', 'Derechos sobre los datos', 'Acceso: Conocer qué datos tenemos sobre usted\nRectificación: Corregir datos inexactos o incompletos\nActualización: Mantener sus datos actualizados\nSupresión: Solicitar la eliminación de sus datos (cuando sea posible)\nOposición: Oponerse al tratamiento de sus datos en ciertos casos\nPortabilidad: Obtener una copia de sus datos en formato estructurado\n\nPara ejercer estos derechos, puede contactarnos a través de los canales indicados al final de esta política.', 1, NULL, 2, NULL),
	(22, 5, '5', 'Compartir información', NULL, 1, NULL, 2, NULL),
	(23, 1, '5.1', 'Entidades Gubernamentales', 'Con entidades del gobierno colombiano cuando sea requerido por ley o para cumplir con obligaciones regulatorias.', 1, NULL, 2, 22),
	(24, 2, '5.2', 'Proveedores de Servicios', 'Con proveedores de servicios tecnológicos bajo estrictos acuerdos de confidencialidad.', 1, NULL, 2, 22),
	(25, 3, '5.3', 'Instituciones Educativas', 'Con otras instituciones educativas para fines de articulación académica y reconocimiento de estudios.', 1, NULL, 2, 22),
	(26, 6, '6', 'Retención de datos', 'Datos académicos: permanentes para efectos de certificación\nDatos de contacto: mientras mantenga relación activa con el SENA\nDatos técnicos: máximo 2 años\nDatos financieros: según legislación contable y tributaria', 1, NULL, 2, NULL),
	(27, 7, '7', 'Menores de edad', 'Los menores de edad pueden utilizar nuestros servicios con el consentimiento de sus padres o tutores legales. \nMedidas adicionales:\n- Verificación del consentimiento parental\n- Limitación en la recopilación de datos personales\n- Supervisión adicional en el procesamiento de datos\n- Derechos especiales de eliminación de datos', 1, NULL, 2, NULL);

-- Volcando estructura para tabla bdautogestion.message
CREATE TABLE IF NOT EXISTS `message` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `content` longtext NOT NULL,
  `type_message` varchar(255) NOT NULL,
  `whose_message` varchar(50) DEFAULT NULL,
  `request_asignation_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `message_request_asignation_id_0a0bb41d_fk_request_asignation_id` (`request_asignation_id`),
  CONSTRAINT `message_request_asignation_id_0a0bb41d_fk_request_asignation_id` FOREIGN KEY (`request_asignation_id`) REFERENCES `request_asignation` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.message: ~0 rows (aproximadamente)

-- Volcando estructura para tabla bdautogestion.modality_productive_stage
CREATE TABLE IF NOT EXISTS `modality_productive_stage` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name_modality` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.modality_productive_stage: ~6 rows (aproximadamente)
INSERT INTO `modality_productive_stage` (`id`, `name_modality`, `description`, `active`, `delete_at`) VALUES
	(1, 'Contrato de aprendizaje', 'El aprendiz desarrolla su etapa práctica con contrato de aprendizaje', 1, NULL),
	(2, 'Vínculo Laboral', 'El aprendiz desarrolla su etapa práctica con vinculo laboral', 1, NULL),
	(3, 'Vínculo Formativo', 'El aprendiz desarrolla su etapa práctica con vinculo formativo', 1, NULL),
	(4, 'Proyecto Productivo', 'El aprendiz desarrolla su etapa práctica con proyecto productivo', 1, NULL),
	(5, 'Unidad Productiva Familiar', 'El aprendiz desarrolla su etapa práctica con unidad productiva familiar', 1, NULL),
	(6, 'Monitoria', 'El aprendiz desarrolla su etapa práctica con monitoria', 1, NULL);

-- Volcando estructura para tabla bdautogestion.module
CREATE TABLE IF NOT EXISTS `module` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.module: ~3 rows (aproximadamente)
INSERT INTO `module` (`id`, `name`, `description`, `active`, `delete_at`) VALUES
	(1, 'Inicio', 'Parte inicial del sistema', 1, NULL),
	(2, 'Seguridad', 'Administra el sistema', 1, NULL),
	(3, 'Asignar seguimientos', 'Proceso de asignación y seguimiento de etapa práctica', 1, NULL);

-- Volcando estructura para tabla bdautogestion.notification
CREATE TABLE IF NOT EXISTS `notification` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `message` longtext NOT NULL,
  `type` varchar(50) NOT NULL,
  `link` varchar(100) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `id_user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `notification_id_user_id_787d4abb_fk_security_user_id` (`id_user_id`),
  CONSTRAINT `notification_id_user_id_787d4abb_fk_security_user_id` FOREIGN KEY (`id_user_id`) REFERENCES `security_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.notification: ~0 rows (aproximadamente)

-- Volcando estructura para tabla bdautogestion.permission
CREATE TABLE IF NOT EXISTS `permission` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `type_permission` varchar(50) NOT NULL,
  `description` longtext NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  `active` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.permission: ~5 rows (aproximadamente)
INSERT INTO `permission` (`id`, `type_permission`, `description`, `delete_at`, `active`) VALUES
	(1, 'Ver', 'Visualizar los datos', NULL, 1),
	(2, 'Editar', 'Editar los datos', NULL, 1),
	(3, 'Registrar', 'Ingresar datos nuevos', NULL, 1),
	(4, 'Eliminar', 'Eliminar permanentemente datos', NULL, 1),
	(5, 'Activar', 'Activar datos', NULL, 1);

-- Volcando estructura para tabla bdautogestion.person
CREATE TABLE IF NOT EXISTS `person` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) NOT NULL,
  `second_name` varchar(100) DEFAULT NULL,
  `first_last_name` varchar(100) NOT NULL,
  `second_last_name` varchar(100) DEFAULT NULL,
  `phone_number` bigint(20) NOT NULL,
  `number_identification` int(11) NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  `type_identification_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `number_identification` (`number_identification`),
  KEY `person_type_identification_id_73f5dfbe_fk_document_type_id` (`type_identification_id`),
  CONSTRAINT `person_type_identification_id_73f5dfbe_fk_document_type_id` FOREIGN KEY (`type_identification_id`) REFERENCES `document_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.person: ~5 rows (aproximadamente)
INSERT INTO `person` (`id`, `first_name`, `second_name`, `first_last_name`, `second_last_name`, `phone_number`, `number_identification`, `image`, `active`, `delete_at`, `type_identification_id`) VALUES
	(1, 'July', '', 'Ramos', '', 3125647896, 1032679504, '', 1, NULL, 1),
	(2, 'Daniela', '', 'Ramos', '', 3125647896, 1032679503, '', 1, NULL, 1),
	(3, 'Ramos', '', 'Sena', '', 3125647897, 1098765431, '', 1, NULL, 1),
	(4, 'Paola', '', 'Sena', '', 3125647897, 1098765432, '', 1, NULL, 1),
	(5, 'Mario', '', 'Sena', '', 3125647897, 1098765400, '', 1, NULL, 1);

-- Volcando estructura para tabla bdautogestion.person_sede
CREATE TABLE IF NOT EXISTS `person_sede` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  `person_id` bigint(20) NOT NULL,
  `sede_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `person_sede_person_id_18d98da8_fk_person_id` (`person_id`),
  KEY `person_sede_sede_id_f0c0bd2c_fk_sede_id` (`sede_id`),
  CONSTRAINT `person_sede_person_id_18d98da8_fk_person_id` FOREIGN KEY (`person_id`) REFERENCES `person` (`id`),
  CONSTRAINT `person_sede_sede_id_f0c0bd2c_fk_sede_id` FOREIGN KEY (`sede_id`) REFERENCES `sede` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.person_sede: ~5 rows (aproximadamente)
INSERT INTO `person_sede` (`id`, `active`, `delete_at`, `person_id`, `sede_id`) VALUES
	(1, 1, NULL, 1, 32),
	(2, 1, NULL, 2, 32),
	(3, 1, NULL, 3, 32),
	(4, 1, NULL, 4, 32),
	(5, 1, NULL, 5, 32);

-- Volcando estructura para tabla bdautogestion.program
CREATE TABLE IF NOT EXISTS `program` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `code_program` bigint(20) NOT NULL,
  `description` longtext NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.program: ~2 rows (aproximadamente)
INSERT INTO `program` (`id`, `name`, `code_program`, `description`, `active`, `delete_at`) VALUES
	(1, 'Análisis y Desarrollo de Software', 1001, 'Programa de desarrollo', 1, NULL),
	(2, 'Diseño Gráfico', 1002, 'Programa de diseño', 1, NULL);

-- Volcando estructura para tabla bdautogestion.regional
CREATE TABLE IF NOT EXISTS `regional` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `code_regional` bigint(20) NOT NULL,
  `description` longtext NOT NULL,
  `address` varchar(255) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code_regional` (`code_regional`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.regional: ~10 rows (aproximadamente)
INSERT INTO `regional` (`id`, `name`, `code_regional`, `description`, `address`, `active`, `delete_at`) VALUES
	(1, 'Distrito Capital', 1, 'Regional que atiende Bogotá D.C. con formación técnica y tecnológica especializada', 'Calle 57 No. 8-69, Bogotá D.C.', 1, NULL),
	(2, 'Antioquia', 2, 'Regional de Antioquia enfocada en industria, servicios y desarrollo empresarial', 'Calle 52 No. 48-30, Medellín, Antioquia', 1, NULL),
	(3, 'Valle del Cauca', 3, 'Regional del Valle especializada en agroindustria y servicios portuarios', 'Carrera 15 No. 14-50, Cali, Valle del Cauca', 1, NULL),
	(4, 'Atlántico', 4, 'Regional del Atlántico con énfasis en logística portuaria y comercio exterior', 'Carrera 46 No. 85-35, Barranquilla, Atlántico', 1, NULL),
	(5, 'Santander', 5, 'Regional de Santander especializada en petróleo, gas y energías renovables', 'Carrera 21 No. 37-52, Bucaramanga, Santander', 1, NULL),
	(6, 'Cundinamarca', 6, 'Regional de Cundinamarca con programas agropecuarios y turísticos', 'Calle 8 No. 4-19, Fusagasugá, Cundinamarca', 1, NULL),
	(7, 'Huila', 7, 'Regional del Huila con programas en café, turismo y energías renovables', 'Carrera 5 No. 8-45, Neiva, Huila', 1, NULL),
	(8, 'Norte de Santander', 8, 'Regional Norte de Santander con programas fronterizos y comercio internacional', 'Avenida 4 No. 12-52, Cúcuta, Norte de Santander', 1, NULL),
	(9, 'Bolívar', 9, 'Regional de Bolívar con énfasis en turismo, logística y servicios portuarios', 'Calle 30 No. 17-25, Cartagena, Bolívar', 1, NULL),
	(10, 'Meta', 10, 'Regional del Meta enfocada en ganadería, agricultura y petróleo', 'Calle 32 No. 28-15, Villavicencio, Meta', 1, NULL);

-- Volcando estructura para tabla bdautogestion.request_asignation
CREATE TABLE IF NOT EXISTS `request_asignation` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `request_date` date NOT NULL,
  `date_start_production_stage` date DEFAULT NULL,
  `date_end_production_stage` date DEFAULT NULL,
  `pdf_request` varchar(100) DEFAULT NULL,
  `request_state` varchar(50) NOT NULL,
  `rejection_message` longtext DEFAULT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  `apprentice_id` bigint(20) NOT NULL,
  `boss_id` bigint(20) DEFAULT NULL,
  `enterprise_id` bigint(20) NOT NULL,
  `human_talent_id` bigint(20) DEFAULT NULL,
  `modality_productive_stage_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `request_asignation_apprentice_id_9abea73d_fk_apprentice_id` (`apprentice_id`),
  KEY `request_asignation_boss_id_71b2cafb_fk_boss_id` (`boss_id`),
  KEY `request_asignation_enterprise_id_5165f1a5_fk_enterprise_id` (`enterprise_id`),
  KEY `request_asignation_human_talent_id_1543f804_fk_human_talent_id` (`human_talent_id`),
  KEY `request_asignation_modality_productive__799e226f_fk_modality_` (`modality_productive_stage_id`),
  CONSTRAINT `request_asignation_apprentice_id_9abea73d_fk_apprentice_id` FOREIGN KEY (`apprentice_id`) REFERENCES `apprentice` (`id`),
  CONSTRAINT `request_asignation_boss_id_71b2cafb_fk_boss_id` FOREIGN KEY (`boss_id`) REFERENCES `boss` (`id`),
  CONSTRAINT `request_asignation_enterprise_id_5165f1a5_fk_enterprise_id` FOREIGN KEY (`enterprise_id`) REFERENCES `enterprise` (`id`),
  CONSTRAINT `request_asignation_human_talent_id_1543f804_fk_human_talent_id` FOREIGN KEY (`human_talent_id`) REFERENCES `human_talent` (`id`),
  CONSTRAINT `request_asignation_modality_productive__799e226f_fk_modality_` FOREIGN KEY (`modality_productive_stage_id`) REFERENCES `modality_productive_stage` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.request_asignation: ~0 rows (aproximadamente)

-- Volcando estructura para tabla bdautogestion.role
CREATE TABLE IF NOT EXISTS `role` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `type_role` varchar(50) NOT NULL,
  `description` longtext NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.role: ~5 rows (aproximadamente)
INSERT INTO `role` (`id`, `type_role`, `description`, `active`, `delete_at`) VALUES
	(1, 'Administrador', 'Administra y tiene acceso absoluto al sistema', 1, NULL),
	(2, 'Aprendiz', 'Accede a sus secciones permitidas en el sistema', 1, NULL),
	(3, 'Instructor', 'Accede a sus secciones permitidas en el sistema', 1, NULL),
	(4, 'Coordinador', 'Evalúa y sigue los procesos', 1, NULL),
	(5, 'Operador de Sofia Plus', 'Revisa las asignaciones y hace el proceso en sofia plus', 1, NULL);

-- Volcando estructura para tabla bdautogestion.role_form_permission
CREATE TABLE IF NOT EXISTS `role_form_permission` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `delete_at` datetime(6) DEFAULT NULL,
  `active` tinyint(1) NOT NULL,
  `form_id` bigint(20) NOT NULL,
  `permission_id` bigint(20) NOT NULL,
  `role_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `role_form_permission_form_id_045467e4_fk_form_id` (`form_id`),
  KEY `role_form_permission_permission_id_7a0b736e_fk_permission_id` (`permission_id`),
  KEY `role_form_permission_role_id_932f1ebd_fk_role_id` (`role_id`),
  CONSTRAINT `role_form_permission_form_id_045467e4_fk_form_id` FOREIGN KEY (`form_id`) REFERENCES `form` (`id`),
  CONSTRAINT `role_form_permission_permission_id_7a0b736e_fk_permission_id` FOREIGN KEY (`permission_id`) REFERENCES `permission` (`id`),
  CONSTRAINT `role_form_permission_role_id_932f1ebd_fk_role_id` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=116 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.role_form_permission: ~110 rows (aproximadamente)
INSERT INTO `role_form_permission` (`id`, `delete_at`, `active`, `form_id`, `permission_id`, `role_id`) VALUES
	(1, NULL, 1, 3, 1, 2),
	(2, NULL, 1, 3, 1, 3),
	(3, NULL, 1, 4, 1, 2),
	(4, NULL, 1, 4, 4, 2),
	(5, NULL, 1, 2, 1, 4),
	(6, NULL, 1, 2, 2, 4),
	(7, NULL, 1, 2, 3, 4),
	(8, NULL, 1, 2, 4, 4),
	(9, NULL, 1, 2, 5, 4),
	(10, NULL, 1, 3, 1, 4),
	(11, NULL, 1, 3, 2, 4),
	(12, NULL, 1, 3, 3, 4),
	(13, NULL, 1, 3, 4, 4),
	(14, NULL, 1, 3, 5, 4),
	(15, NULL, 1, 5, 1, 4),
	(16, NULL, 1, 5, 2, 4),
	(17, NULL, 1, 5, 3, 4),
	(18, NULL, 1, 5, 4, 4),
	(19, NULL, 1, 5, 5, 4),
	(20, NULL, 1, 7, 1, 4),
	(21, NULL, 1, 7, 2, 4),
	(22, NULL, 1, 7, 3, 4),
	(23, NULL, 1, 7, 4, 4),
	(24, NULL, 1, 7, 5, 4),
	(25, NULL, 1, 8, 1, 4),
	(26, NULL, 1, 8, 2, 4),
	(27, NULL, 1, 8, 3, 4),
	(28, NULL, 1, 8, 4, 4),
	(29, NULL, 1, 8, 5, 4),
	(30, NULL, 1, 9, 1, 4),
	(31, NULL, 1, 9, 2, 4),
	(32, NULL, 1, 9, 3, 4),
	(33, NULL, 1, 9, 4, 4),
	(34, NULL, 1, 9, 5, 4),
	(35, NULL, 1, 3, 1, 3),
	(36, NULL, 1, 6, 1, 3),
	(37, NULL, 1, 6, 2, 3),
	(38, NULL, 1, 6, 3, 3),
	(39, NULL, 1, 6, 4, 3),
	(40, NULL, 1, 6, 5, 3),
	(41, NULL, 1, 7, 1, 3),
	(42, NULL, 1, 7, 2, 3),
	(43, NULL, 1, 7, 3, 3),
	(44, NULL, 1, 7, 4, 3),
	(45, NULL, 1, 7, 5, 3),
	(46, NULL, 1, 1, 1, 1),
	(47, NULL, 1, 1, 2, 1),
	(48, NULL, 1, 1, 3, 1),
	(49, NULL, 1, 1, 4, 1),
	(50, NULL, 1, 1, 5, 1),
	(51, NULL, 1, 1, 1, 1),
	(52, NULL, 1, 1, 2, 1),
	(53, NULL, 1, 1, 3, 1),
	(54, NULL, 1, 1, 4, 1),
	(55, NULL, 1, 1, 5, 1),
	(56, NULL, 1, 2, 1, 1),
	(57, NULL, 1, 2, 2, 1),
	(58, NULL, 1, 2, 3, 1),
	(59, NULL, 1, 2, 4, 1),
	(60, NULL, 1, 2, 5, 1),
	(61, NULL, 1, 2, 1, 1),
	(62, NULL, 1, 2, 2, 1),
	(63, NULL, 1, 2, 3, 1),
	(64, NULL, 1, 2, 4, 1),
	(65, NULL, 1, 2, 5, 1),
	(66, NULL, 1, 3, 1, 1),
	(67, NULL, 1, 3, 2, 1),
	(68, NULL, 1, 3, 3, 1),
	(69, NULL, 1, 3, 4, 1),
	(70, NULL, 1, 3, 5, 1),
	(71, NULL, 1, 3, 1, 1),
	(72, NULL, 1, 3, 2, 1),
	(73, NULL, 1, 3, 3, 1),
	(74, NULL, 1, 3, 4, 1),
	(75, NULL, 1, 3, 5, 1),
	(76, NULL, 1, 5, 1, 1),
	(77, NULL, 1, 5, 2, 1),
	(78, NULL, 1, 5, 3, 1),
	(79, NULL, 1, 5, 4, 1),
	(80, NULL, 1, 5, 5, 1),
	(81, NULL, 1, 7, 1, 1),
	(82, NULL, 1, 7, 2, 1),
	(83, NULL, 1, 7, 3, 1),
	(84, NULL, 1, 7, 4, 1),
	(85, NULL, 1, 7, 5, 1),
	(86, NULL, 1, 8, 1, 1),
	(87, NULL, 1, 8, 2, 1),
	(88, NULL, 1, 8, 3, 1),
	(89, NULL, 1, 8, 4, 1),
	(90, NULL, 1, 8, 5, 1),
	(91, NULL, 1, 9, 1, 1),
	(92, NULL, 1, 9, 2, 1),
	(93, NULL, 1, 9, 3, 1),
	(94, NULL, 1, 9, 4, 1),
	(95, NULL, 1, 9, 5, 1),
	(101, NULL, 1, 10, 1, 5),
	(102, NULL, 1, 10, 2, 5),
	(103, NULL, 1, 10, 3, 5),
	(104, NULL, 1, 10, 4, 5),
	(105, NULL, 1, 10, 5, 5),
	(106, NULL, 1, 3, 1, 5),
	(107, NULL, 1, 3, 2, 5),
	(108, NULL, 1, 3, 3, 5),
	(109, NULL, 1, 3, 4, 5),
	(110, NULL, 1, 3, 5, 5),
	(111, NULL, 1, 11, 1, 3),
	(112, NULL, 1, 11, 2, 3),
	(113, NULL, 1, 11, 3, 3),
	(114, NULL, 1, 11, 4, 3),
	(115, NULL, 1, 11, 5, 3);

-- Volcando estructura para tabla bdautogestion.security_user
CREATE TABLE IF NOT EXISTS `security_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `registered` tinyint(1) NOT NULL,
  `email` varchar(100) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `deleted_at` datetime(6) DEFAULT NULL,
  `login_code` varchar(10) DEFAULT NULL,
  `login_code_expiration` datetime(6) DEFAULT NULL,
  `login_code_used` tinyint(1) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `reset_code` varchar(10) DEFAULT NULL,
  `reset_code_expiration` datetime(6) DEFAULT NULL,
  `person_id` bigint(20) NOT NULL,
  `role_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `person_id` (`person_id`),
  KEY `security_user_role_id_b9397308_fk_role_id` (`role_id`),
  CONSTRAINT `security_user_person_id_4d5a624a_fk_person_id` FOREIGN KEY (`person_id`) REFERENCES `person` (`id`),
  CONSTRAINT `security_user_role_id_b9397308_fk_role_id` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.security_user: ~5 rows (aproximadamente)
INSERT INTO `security_user` (`id`, `password`, `last_login`, `is_superuser`, `registered`, `email`, `is_active`, `is_staff`, `deleted_at`, `login_code`, `login_code_expiration`, `login_code_used`, `created_at`, `updated_at`, `reset_code`, `reset_code_expiration`, `person_id`, `role_id`) VALUES
	(1, 'pbkdf2_sha256$600000$c27VSLoHl7gXHmV3Ii5pOK$FuYQpuI1rTwjdwCt3X9nYZiftEoIlOpQGkzT6+6cIEE=', NULL, 0, 0, 'daniela_ramos@soy.sena.edu.co', 1, 0, NULL, NULL, NULL, NULL, '2025-11-06 19:31:52.609196', '2025-11-06 19:32:53.972992', NULL, NULL, 1, 2),
	(2, 'pbkdf2_sha256$600000$c27VSLoHl7gXHmV3Ii5pOK$FuYQpuI1rTwjdwCt3X9nYZiftEoIlOpQGkzT6+6cIEE=', NULL, 0, 0, 'july@sena.edu.co', 1, 0, NULL, NULL, NULL, NULL, '2025-11-06 19:31:52.609196', '2025-11-06 19:32:53.972992', NULL, NULL, 2, 1),
	(3, 'pbkdf2_sha256$600000$c27VSLoHl7gXHmV3Ii5pOK$FuYQpuI1rTwjdwCt3X9nYZiftEoIlOpQGkzT6+6cIEE=', NULL, 0, 0, 'ramos@sena.edu.co', 1, 0, NULL, NULL, NULL, NULL, '2025-11-06 19:31:52.609196', '2025-11-06 19:32:53.972992', NULL, NULL, 3, 3),
	(4, 'pbkdf2_sha256$600000$c27VSLoHl7gXHmV3Ii5pOK$FuYQpuI1rTwjdwCt3X9nYZiftEoIlOpQGkzT6+6cIEE=', NULL, 0, 0, 'paola@sena.edu.co', 1, 0, NULL, NULL, NULL, NULL, '2025-11-06 19:31:52.609196', '2025-11-06 19:32:53.972992', NULL, NULL, 4, 5),
	(5, 'pbkdf2_sha256$600000$c27VSLoHl7gXHmV3Ii5pOK$FuYQpuI1rTwjdwCt3X9nYZiftEoIlOpQGkzT6+6cIEE=', NULL, 0, 0, 'mario@sena.edu.co', 1, 0, NULL, NULL, NULL, NULL, '2025-11-06 19:31:52.609196', '2025-11-06 19:32:53.972992', NULL, NULL, 5, 4);

-- Volcando estructura para tabla bdautogestion.sede
CREATE TABLE IF NOT EXISTS `sede` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `code_sede` bigint(20) NOT NULL,
  `address` varchar(255) NOT NULL,
  `phone_sede` bigint(20) NOT NULL,
  `email_contact` varchar(100) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  `center_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code_sede` (`code_sede`),
  KEY `sede_center_id_6669bf43_fk_center_id` (`center_id`),
  CONSTRAINT `sede_center_id_6669bf43_fk_center_id` FOREIGN KEY (`center_id`) REFERENCES `center` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.sede: ~51 rows (aproximadamente)
INSERT INTO `sede` (`id`, `name`, `code_sede`, `address`, `phone_sede`, `email_contact`, `active`, `delete_at`, `center_id`) VALUES
	(1, 'Sede Principal Biotecnología', 1001001, 'Calle 166 No. 52-05, Bogotá D.C.', 6015461500, 'biotecnologia@sena.edu.co', 1, NULL, 1),
	(2, 'Sede Ricaurte', 1001002, 'Carrera 13 No. 65-10, Bogotá D.C.', 6015461501, 'ricaurte@sena.edu.co', 1, NULL, 1),
	(3, 'Sede Principal Diseño', 1002001, 'Calle 52 No. 13-65, Bogotá D.C.', 6015461500, 'diseno@sena.edu.co', 1, NULL, 2),
	(4, 'Sede Restrepo', 1002002, 'Calle 20 Sur No. 12-30, Bogotá D.C.', 6015461502, 'restrepo@sena.edu.co', 1, NULL, 2),
	(5, 'Sede Principal Electricidad', 1003001, 'Calle 57 No. 8-69, Bogotá D.C.', 6015461500, 'electricidad@sena.edu.co', 1, NULL, 3),
	(6, 'Sede Salitre', 1003002, 'Avenida El Dorado No. 68D-51, Bogotá D.C.', 6015461503, 'salitre@sena.edu.co', 1, NULL, 3),
	(7, 'Sede Principal Mercados', 1004001, 'Carrera 30 No. 17-52, Bogotá D.C.', 6015461500, 'mercados@sena.edu.co', 1, NULL, 4),
	(8, 'Sede Sur', 1004002, 'Carrera 10 No. 15-20 Sur, Bogotá D.C.', 6015461504, 'mercados.sur@sena.edu.co', 1, NULL, 4),
	(9, 'Sede Principal Empresarial', 2001001, 'Calle 52 No. 48-30, Medellín, Antioquia', 6045190600, 'empresarial.medellin@sena.edu.co', 1, NULL, 5),
	(10, 'Sede Itagüí', 2001002, 'Carrera 51 No. 50-20, Itagüí, Antioquia', 6045190601, 'itagui@sena.edu.co', 1, NULL, 5),
	(11, 'Sede Principal Manufactura', 2002001, 'Carrera 75 No. 42-169, Medellín, Antioquia', 6045190600, 'manufactura.medellin@sena.edu.co', 1, NULL, 6),
	(12, 'Sede Copacabana', 2002002, 'Carrera 47 No. 70-85, Copacabana, Antioquia', 6045190602, 'copacabana@sena.edu.co', 1, NULL, 6),
	(13, 'Sede Principal Minero', 2003001, 'Carrera 80 No. 65-223, Medellín, Antioquia', 6045190600, 'minero.antioquia@sena.edu.co', 1, NULL, 7),
	(14, 'Sede Amalfi', 2003002, 'Calle 12 No. 8-45, Amalfi, Antioquia', 6045190603, 'amalfi@sena.edu.co', 1, NULL, 7),
	(15, 'Sede Principal Servicios Cali', 3001001, 'Carrera 15 No. 14-50, Cali, Valle del Cauca', 6024315800, 'servicios.cali@sena.edu.co', 1, NULL, 8),
	(16, 'Sede Norte Cali', 3001002, 'Calle 70 No. 11-50, Cali, Valle del Cauca', 6024315801, 'norte.cali@sena.edu.co', 1, NULL, 8),
	(17, 'Sede Principal Industrial', 3002001, 'Carrera 52 No. 2 Bis-15, Cali, Valle del Cauca', 6024315800, 'industrial.cali@sena.edu.co', 1, NULL, 9),
	(18, 'Sede Yumbo', 3002002, 'Carrera 8 No. 15-30, Yumbo, Valle del Cauca', 6024315802, 'yumbo@sena.edu.co', 1, NULL, 9),
	(19, 'Sede Principal Buga', 3003001, 'Carrera 18 No. 2-24, Buga, Valle del Cauca', 6024315800, 'buga@sena.edu.co', 1, NULL, 10),
	(20, 'Sede Tuluá', 3003002, 'Calle 26 No. 23-12, Tuluá, Valle del Cauca', 6024315803, 'tulua@sena.edu.co', 1, NULL, 10),
	(21, 'Sede Principal Aviación', 4001001, 'Carrera 46 No. 85-35, Barranquilla, Atlántico', 6053304400, 'aviacion.atlantico@sena.edu.co', 1, NULL, 11),
	(22, 'Sede Soledad', 4001002, 'Carrera 21 No. 45-30, Soledad, Atlántico', 6053304401, 'soledad@sena.edu.co', 1, NULL, 11),
	(23, 'Sede Principal Comercio', 4002001, 'Calle 30 No. 15-20, Barranquilla, Atlántico', 6053304400, 'comercio.atlantico@sena.edu.co', 1, NULL, 12),
	(24, 'Sede Malambo', 4002002, 'Carrera 12 No. 8-25, Malambo, Atlántico', 6053304402, 'malambo@sena.edu.co', 1, NULL, 12),
	(25, 'Sede Principal Gas y Petróleo', 5001001, 'Carrera 21 No. 37-52, Bucaramanga, Santander', 6076910800, 'gas.santander@sena.edu.co', 1, NULL, 13),
	(26, 'Sede Barrancabermeja', 5001002, 'Carrera 28 No. 45-15, Barrancabermeja, Santander', 6076910801, 'barrancabermeja@sena.edu.co', 1, NULL, 13),
	(27, 'Sede Principal Industrial', 5002001, 'Calle 35 No. 8-43, Bucaramanga, Santander', 6076910800, 'industrial.santander@sena.edu.co', 1, NULL, 14),
	(28, 'Sede Girón', 5002002, 'Calle 33 No. 25-10, Girón, Santander', 6076910802, 'giron@sena.edu.co', 1, NULL, 14),
	(29, 'Sede Principal El Porvenir', 5003001, 'Km 13 Vía Rionegro, Rionegro, Santander', 6076910800, 'elporvenir@sena.edu.co', 1, NULL, 15),
	(30, 'Sede Principal Agroempresarial', 6001001, 'Calle 8 No. 4-19, Fusagasugá, Cundinamarca', 6018821200, 'agroempresarial.cundinamarca@sena.edu.co', 1, NULL, 16),
	(31, 'Sede Soacha', 6001002, 'Carrera 9 No. 15-21, Soacha, Cundinamarca', 6018821201, 'soacha@sena.edu.co', 1, NULL, 16),
	(32, 'Sede Principal Socioempresarial', 6002001, 'Carrera 7 No. 12-45, Fusagasugá, Cundinamarca', 6018821200, 'socioempresarial@sena.edu.co', 1, NULL, 17),
	(33, 'Sede Girardot', 6002002, 'Calle 17 No. 5-22, Girardot, Cundinamarca', 6018821202, 'girardot@sena.edu.co', 1, NULL, 17),
	(34, 'Sede Principal Neiva', 7001001, 'Carrera 5 No. 8-45, Neiva, Huila', 6088750400, 'neiva@sena.edu.co', 1, NULL, 18),
	(35, 'Sede Centro', 7001002, 'Calle 12 No. 5-30, Neiva, Huila', 6088750401, 'neiva.centro@sena.edu.co', 1, NULL, 18),
	(36, 'Sede La Granja', 7002001, 'Km 7 Vía Neiva-Espinal, Neiva, Huila', 6088750400, 'lagranja.huila@sena.edu.co', 1, NULL, 19),
	(37, 'Sede Campoalegre', 7002002, 'Calle 8 No. 6-15, Campoalegre, Huila', 6088750402, 'campoalegre@sena.edu.co', 1, NULL, 19),
	(38, 'Sede Principal Pitalito', 7003001, 'Carrera 4 No. 8-15, Pitalito, Huila', 6088750400, 'pitalito@sena.edu.co', 1, NULL, 20),
	(39, 'Sede Garzón', 7003002, 'Carrera 6 No. 7-45, Garzón, Huila', 6088750403, 'garzon@sena.edu.co', 1, NULL, 20),
	(40, 'Sede Principal Cúcuta', 8001001, 'Avenida 4 No. 12-52, Cúcuta, Norte de Santander', 6075820400, 'cucuta@sena.edu.co', 1, NULL, 21),
	(41, 'Sede Villa del Rosario', 8001002, 'Carrera 5 No. 8-20, Villa del Rosario, Norte de Santander', 6075820401, 'villadelrosario@sena.edu.co', 1, NULL, 21),
	(42, 'Sede Principal Ocaña', 8002001, 'Carrera 11 No. 10-45, Ocaña, Norte de Santander', 6075820400, 'ocana@sena.edu.co', 1, NULL, 22),
	(43, 'Sede Convención', 8002002, 'Calle 7 No. 9-25, Convención, Norte de Santander', 6075820402, 'convencion@sena.edu.co', 1, NULL, 22),
	(44, 'Sede Principal Náutico', 9001001, 'Calle 30 No. 17-25, Cartagena, Bolívar', 6056640600, 'nautico.bolivar@sena.edu.co', 1, NULL, 23),
	(45, 'Sede Bazurto', 9001002, 'Barrio Bazurto, Cartagena, Bolívar', 6056640601, 'bazurto@sena.edu.co', 1, NULL, 23),
	(46, 'Sede Principal Industrial', 9002001, 'Zona Industrial Mamonal, Cartagena, Bolívar', 6056640600, 'industrial.bolivar@sena.edu.co', 1, NULL, 24),
	(47, 'Sede Magangué', 9002002, 'Calle 15 No. 8-30, Magangué, Bolívar', 6056640602, 'magangue@sena.edu.co', 1, NULL, 24),
	(48, 'Sede Principal Villavicencio', 10001001, 'Calle 32 No. 28-15, Villavicencio, Meta', 6086620400, 'villavicencio@sena.edu.co', 1, NULL, 25),
	(49, 'Sede Kirpas', 10001002, 'Carrera 35 No. 25-40, Villavicencio, Meta', 6086620401, 'kirpas@sena.edu.co', 1, NULL, 25),
	(50, 'Sede Agropecuario Macarena', 10002001, 'Carrera 11 No. 15-30, Villavicencio, Meta', 6086620400, 'agropecuario.meta@sena.edu.co', 1, NULL, 26),
	(51, 'Sede Granada', 10002002, 'Carrera 9 No. 10-15, Granada, Meta', 6086620402, 'granada@sena.edu.co', 1, NULL, 26);

-- Volcando estructura para tabla bdautogestion.support_contact
CREATE TABLE IF NOT EXISTS `support_contact` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `type` varchar(50) NOT NULL,
  `label` varchar(100) NOT NULL,
  `value` varchar(255) NOT NULL,
  `extra_info` longtext DEFAULT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.support_contact: ~3 rows (aproximadamente)
INSERT INTO `support_contact` (`id`, `type`, `label`, `value`, `extra_info`, `active`, `delete_at`) VALUES
	(1, 'Email', 'Soporte por correo electrónico', 'servicio@sena.edu.co', 'Respuesta en 24-48 horas', 1, NULL),
	(2, 'Teléfono', 'Línea gratuita nacional', '01 8000 910 270', 'Lunes a viernes: 7:00 AM - 7:00 PM', 1, NULL),
	(3, 'Enlaces útiles', 'Sofia Plus - Oferta Educativa', 'https://betowa.sena.edu.co/', 'enlace', 1, NULL);

-- Volcando estructura para tabla bdautogestion.support_schedule
CREATE TABLE IF NOT EXISTS `support_schedule` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `day_range` varchar(100) NOT NULL,
  `hours` varchar(100) NOT NULL,
  `is_closed` tinyint(1) NOT NULL,
  `notes` longtext DEFAULT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.support_schedule: ~3 rows (aproximadamente)
INSERT INTO `support_schedule` (`id`, `day_range`, `hours`, `is_closed`, `notes`, `active`, `delete_at`) VALUES
	(1, 'Lunes a Viernes', '7:00 AM - 7:00 PM', 0, NULL, 1, NULL),
	(2, 'Sábados', '8:00 AM - 4:00 PM', 0, NULL, 1, NULL),
	(3, 'Domingos y festivos', 'Ninguna', 1, NULL, 1, NULL);

-- Volcando estructura para tabla bdautogestion.type_contract
CREATE TABLE IF NOT EXISTS `type_contract` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.type_contract: ~6 rows (aproximadamente)
INSERT INTO `type_contract` (`id`, `name`, `description`, `active`, `delete_at`) VALUES
	(1, 'Planta', 'Contrato estable y permanente, con todos los beneficios de ley.', 1, NULL),
	(2, 'Contrato', 'Acuerdo laboral que puede ser por tiempo definido o indefinido.', 1, NULL),
	(3, 'OPS', 'Orden de Prestación de Servicios. Sin relación laboral.', 1, NULL),
	(4, 'Provisional', 'Vinculación temporal mientras se realiza selección definitiva.', 1, NULL),
	(5, 'Temporal', 'Vinculación por periodo limitado para necesidad específica.', 1, NULL),
	(6, 'Prestación de Servicios', 'Contrato civil/comercial por actividad determinada.', 1, NULL);

-- Volcando estructura para tabla bdautogestion.type_of_queries
CREATE TABLE IF NOT EXISTS `type_of_queries` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `active` tinyint(1) NOT NULL,
  `delete_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.type_of_queries: ~4 rows (aproximadamente)
INSERT INTO `type_of_queries` (`id`, `name`, `description`, `active`, `delete_at`) VALUES
	(1, 'Soporte Técnico', 'Para consultas técnicas del sistema', 1, NULL),
	(2, 'Consulta Académica', 'Para consultas académicas del sistema', 1, NULL),
	(3, 'Problemas con la plataforma', 'Para consulta sobre problemas con el sistema', 1, NULL),
	(4, 'Otros', 'Para consulta sobre el sistema', 1, NULL);

-- Volcando estructura para tabla bdautogestion.visit_following
CREATE TABLE IF NOT EXISTS `visit_following` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `visit_number` int(11) NOT NULL,
  `observations` longtext DEFAULT NULL,
  `state_visit` varchar(50) NOT NULL,
  `scheduled_date` date NOT NULL,
  `date_visit_made` date DEFAULT NULL,
  `name_visit` varchar(100) NOT NULL,
  `observation_state_visit` longtext DEFAULT NULL,
  `pdf_report` varchar(100) DEFAULT NULL,
  `asignation_instructor_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `visit_following_asignation_instructo_0f85e8f5_fk_asignatio` (`asignation_instructor_id`),
  CONSTRAINT `visit_following_asignation_instructo_0f85e8f5_fk_asignatio` FOREIGN KEY (`asignation_instructor_id`) REFERENCES `asignation_instructor` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla bdautogestion.visit_following: ~0 rows (aproximadamente)

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
