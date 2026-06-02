-- MySQL Administrator dump 1.4
--
-- ------------------------------------------------------
-- Server version	5.0.15-nt


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


--
-- Create schema safi
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ safi;
USE safi;

--
-- Table structure for table `safi`.`area`
--

DROP TABLE IF EXISTS `area`;
CREATE TABLE `area` (
  `id_Area` int(10) unsigned NOT NULL auto_increment,
  `area_Descripcion` varchar(45) NOT NULL default '',
  `area_Servicio` int(11) NOT NULL default '0',
  `area_Estado` varchar(1) NOT NULL default '',
  `area_Display` varchar(5) NOT NULL default '',
  PRIMARY KEY  (`id_Area`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `safi`.`area`
--

/*!40000 ALTER TABLE `area` DISABLE KEYS */;
INSERT INTO `area` (`id_Area`,`area_Descripcion`,`area_Servicio`,`area_Estado`,`area_Display`) VALUES 
 (1,'CAJAS',1,'A','CAJA'),
 (2,'PLATAFORMA',2,'A','MESA');
/*!40000 ALTER TABLE `area` ENABLE KEYS */;


--
-- Table structure for table `safi`.`display`
--

DROP TABLE IF EXISTS `display`;
CREATE TABLE `display` (
  `id_Display` int(11) NOT NULL auto_increment,
  `display_opcion` varchar(10) NOT NULL default '',
  `display_estado` tinyint(1) NOT NULL default '0',
  PRIMARY KEY  (`id_Display`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='Parametros de display del sistema';

--
-- Dumping data for table `safi`.`display`
--

/*!40000 ALTER TABLE `display` DISABLE KEYS */;
INSERT INTO `display` (`id_Display`,`display_opcion`,`display_estado`) VALUES 
 (1,'VIDEOS',1);
/*!40000 ALTER TABLE `display` ENABLE KEYS */;


--
-- Table structure for table `safi`.`estados`
--

DROP TABLE IF EXISTS `estados`;
CREATE TABLE `estados` (
  `id_estado` int(11) NOT NULL auto_increment,
  `estado_Codigo` varchar(1) NOT NULL default '',
  `estado_Descripcion` varchar(45) NOT NULL default '',
  `estado_Estado` varchar(1) NOT NULL default '',
  PRIMARY KEY  (`id_estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `safi`.`estados`
--

/*!40000 ALTER TABLE `estados` DISABLE KEYS */;
INSERT INTO `estados` (`id_estado`,`estado_Codigo`,`estado_Descripcion`,`estado_Estado`) VALUES 
 (1,'0','Atendido','A'),
 (2,'1','Sin atencion','A'),
 (3,'3','Abandonado','A'),
 (4,'2','Derivado','A');
/*!40000 ALTER TABLE `estados` ENABLE KEYS */;


--
-- Table structure for table `safi`.`loginout`
--

DROP TABLE IF EXISTS `loginout`;
CREATE TABLE `loginout` (
  `loginFecha` date NOT NULL default '0000-00-00' COMMENT 'Campo de fecha de registro',
  `loginUsuario` varchar(10) NOT NULL default '' COMMENT 'Campo de codigo de usuario',
  `loginIngreso` time NOT NULL default '00:00:00',
  `loginSalida` time NOT NULL default '00:00:00',
  `loginServicio` varchar(2) NOT NULL default '',
  `loginID` int(11) NOT NULL auto_increment,
  PRIMARY KEY  (`loginID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='Tabla de Registros de ingreso y salidas de usuarios';

--
-- Dumping data for table `safi`.`loginout`
--

/*!40000 ALTER TABLE `loginout` DISABLE KEYS */;
INSERT INTO `loginout` (`loginFecha`,`loginUsuario`,`loginIngreso`,`loginSalida`,`loginServicio`,`loginID`) VALUES 
 ('2010-07-01','PERCY','23:33:30','00:00:00','2',4529),
 ('2010-07-01','PERCY','23:33:53','00:00:00','3',4530),
 ('2010-07-10','PERCY','13:11:50','00:00:00','1',4531),
 ('2010-07-10','PERCY','13:46:58','00:00:00','1',4532),
 ('2010-07-10','PERCY','13:48:26','00:00:00','2',4533),
 ('2010-07-10','CAJA1','13:55:25','00:00:00','1',4534),
 ('2010-07-10','PERCY','14:02:11','00:00:00','2',4535);
/*!40000 ALTER TABLE `loginout` ENABLE KEYS */;


--
-- Table structure for table `safi`.`prioridad`
--

DROP TABLE IF EXISTS `prioridad`;
CREATE TABLE `prioridad` (
  `id_Prioridad` int(11) NOT NULL auto_increment,
  `prioridad_Descripcion` varchar(45) NOT NULL default '',
  `prioridad_Nivel` int(10) unsigned NOT NULL default '0',
  `prioridad_Estado` varchar(1) NOT NULL default '',
  PRIMARY KEY  (`id_Prioridad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='Tabla de prioridades de atencion';

--
-- Dumping data for table `safi`.`prioridad`
--

/*!40000 ALTER TABLE `prioridad` DISABLE KEYS */;
INSERT INTO `prioridad` (`id_Prioridad`,`prioridad_Descripcion`,`prioridad_Nivel`,`prioridad_Estado`) VALUES 
 (1,'VIP',1,'A'),
 (2,'Normal',2,'A'),
 (3,'Especial',0,'A');
/*!40000 ALTER TABLE `prioridad` ENABLE KEYS */;


--
-- Table structure for table `safi`.`publicidad`
--

DROP TABLE IF EXISTS `publicidad`;
CREATE TABLE `publicidad` (
  `id_Publicidad` int(11) NOT NULL auto_increment,
  `publicidad_Codigo` varchar(10) NOT NULL default '',
  `publicidad_Descripcion` varchar(999) NOT NULL default '',
  PRIMARY KEY  (`id_Publicidad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='Tabla de las publicidades de Texto';

--
-- Dumping data for table `safi`.`publicidad`
--

/*!40000 ALTER TABLE `publicidad` DISABLE KEYS */;
INSERT INTO `publicidad` (`id_Publicidad`,`publicidad_Codigo`,`publicidad_Descripcion`) VALUES 
 (1,'SERVIDOR','Cotización del dolar...... Venta: 7.08  Compra:  6.96'),
 (2,'TICKET','*** POR FAVOR ESPERE SU TURNO ***'),
 (3,'MONITOR','Bienvenidos, favor siga las instrucciones en la pantalla');
/*!40000 ALTER TABLE `publicidad` ENABLE KEYS */;


--
-- Table structure for table `safi`.`servicio`
--

DROP TABLE IF EXISTS `servicio`;
CREATE TABLE `servicio` (
  `id_Servicio` int(11) NOT NULL auto_increment,
  `servicio_Descripcion` varchar(45) NOT NULL default '',
  `servicio_Fecha` datetime NOT NULL default '0000-00-00 00:00:00',
  `servicio_Estado` char(1) NOT NULL default '0',
  `servicio_Sigla` varchar(2) NOT NULL default '',
  `servicio_Prioridad` int(11) NOT NULL default '0',
  PRIMARY KEY  (`id_Servicio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `safi`.`servicio`
--

/*!40000 ALTER TABLE `servicio` DISABLE KEYS */;
INSERT INTO `servicio` (`id_Servicio`,`servicio_Descripcion`,`servicio_Fecha`,`servicio_Estado`,`servicio_Sigla`,`servicio_Prioridad`) VALUES 
 (1,'CAJA','0000-00-00 00:00:00','A','C',2),
 (2,'PLATAFORMA','0000-00-00 00:00:00','A','P',2);
/*!40000 ALTER TABLE `servicio` ENABLE KEYS */;


--
-- Table structure for table `safi`.`ticket`
--

DROP TABLE IF EXISTS `ticket`;
CREATE TABLE `ticket` (
  `ticketId` int(10) unsigned zerofill NOT NULL auto_increment COMMENT 'Identificador de tabla',
  `ticketFecha` date NOT NULL default '0000-00-00' COMMENT 'Fecha del registro',
  `ticketInicial` varchar(5) NOT NULL default '' COMMENT 'Numero de ticket de inicio del dia',
  `ticketUltimo` varchar(5) NOT NULL default '' COMMENT 'Ultimo ticket registrado',
  `ticketUsuario` varchar(45) NOT NULL default '' COMMENT 'Codigo del usuario que inicio el sistema',
  `ticketHora` time NOT NULL default '00:00:00' COMMENT 'Hora de inicio del sistema',
  `ticketEstado` tinyint(1) NOT NULL default '0' COMMENT 'Estado del ticket T/F',
  `ticketServicio` int(10) unsigned NOT NULL default '0',
  `ticketTipoCliente` int(10) unsigned NOT NULL default '0',
  PRIMARY KEY  (`ticketId`,`ticketServicio`,`ticketTipoCliente`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='Tabla de Ticket';

--
-- Dumping data for table `safi`.`ticket`
--

/*!40000 ALTER TABLE `ticket` DISABLE KEYS */;
INSERT INTO `ticket` (`ticketId`,`ticketFecha`,`ticketInicial`,`ticketUltimo`,`ticketUsuario`,`ticketHora`,`ticketEstado`,`ticketServicio`,`ticketTipoCliente`) VALUES 
 (0000000031,'2010-07-01','0','1','ADM','23:34:12',1,3,2),
 (0000000032,'2010-07-10','0','5','ADM','11:03:33',1,1,2),
 (0000000033,'2010-07-22','0','1','ADM','16:13:08',1,4,2),
 (0000000034,'2010-07-22','0','6','ADM','17:20:48',1,2,2);
/*!40000 ALTER TABLE `ticket` ENABLE KEYS */;


--
-- Table structure for table `safi`.`ticketespera`
--

DROP TABLE IF EXISTS `ticketespera`;
CREATE TABLE `ticketespera` (
  `tabla_id` int(11) NOT NULL auto_increment,
  `Fecha` date NOT NULL default '0000-00-00',
  `Hora_Solicitud` varchar(8) NOT NULL default '00:00:00',
  `Hora_Llamado` varchar(8) NOT NULL default '00:00:00',
  `Ticket_Asignado` int(10) unsigned NOT NULL default '0',
  `Estado_Actual` int(10) unsigned NOT NULL default '0',
  `Tipo_Servicio` int(10) unsigned NOT NULL default '0',
  `usuario_Codigo` varchar(10) NOT NULL default '',
  `prioridad_Atencion` int(11) NOT NULL default '0',
  `hora_FinAtencion` varchar(8) NOT NULL default '00:00:00',
  `hora_InicioAtencion` varchar(8) NOT NULL default '00:00:00',
  `ticket_derivado` varchar(1) NOT NULL default '',
  `servicio_Derivado` int(10) unsigned NOT NULL default '0',
  `nombre_Socio` varchar(65) NOT NULL default '',
  `tipo_Cliente` int(10) unsigned NOT NULL default '0',
  `sigla_ticket` varchar(3) NOT NULL default '',
  `caja_origen` varchar(3) NOT NULL default '',
  `operador_origen` varchar(10) NOT NULL default '',
  PRIMARY KEY  (`tabla_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `safi`.`ticketespera`
--

/*!40000 ALTER TABLE `ticketespera` DISABLE KEYS */;
INSERT INTO `ticketespera` (`tabla_id`,`Fecha`,`Hora_Solicitud`,`Hora_Llamado`,`Ticket_Asignado`,`Estado_Actual`,`Tipo_Servicio`,`usuario_Codigo`,`prioridad_Atencion`,`hora_FinAtencion`,`hora_InicioAtencion`,`ticket_derivado`,`servicio_Derivado`,`nombre_Socio`,`tipo_Cliente`,`sigla_ticket`,`caja_origen`,`operador_origen`) VALUES 
 (60,'2010-07-01','23:34:12','23:34:43',1,0,3,'PERCY',2,'00:00:00','23:34:43','',0,'',2,'C2N','',''),
 (61,'2010-07-10','11:03:33','13:47:00',1,0,1,'PERCY',2,'13:47:20','13:47:00','',0,'',2,'CN','',''),
 (62,'2010-07-10','11:05:50','13:47:22',2,3,1,'PERCY',2,'13:47:36','13:47:36','',0,'',2,'CN','',''),
 (63,'2010-07-10','11:21:48','13:47:38',3,2,1,'PERCY',2,'13:48:09','13:47:38','',0,'',2,'CN','',''),
 (64,'2010-07-10','11:24:36','13:48:13',4,0,1,'PERCY',2,'13:48:16','13:48:13','',0,'',2,'CN','',''),
 (65,'2010-07-10','13:48:09','13:48:28',3,0,2,'PERCY',0,'13:48:39','13:48:28','S',1,'',0,'CN','1','PERCY'),
 (66,'2010-07-10','14:01:08','14:01:39',5,2,1,'CAJA1',2,'14:01:51','14:01:39','',0,'',2,'CN','',''),
 (67,'2010-07-10','14:01:51','14:02:23',5,0,2,'PERCY',0,'14:02:35','14:02:23','S',1,'',0,'CN','1','CAJA1');
INSERT INTO `ticketespera` (`tabla_id`,`Fecha`,`Hora_Solicitud`,`Hora_Llamado`,`Ticket_Asignado`,`Estado_Actual`,`Tipo_Servicio`,`usuario_Codigo`,`prioridad_Atencion`,`hora_FinAtencion`,`hora_InicioAtencion`,`ticket_derivado`,`servicio_Derivado`,`nombre_Socio`,`tipo_Cliente`,`sigla_ticket`,`caja_origen`,`operador_origen`) VALUES 
 (68,'2010-07-22','16:13:08','00:00:00',1,1,4,'',2,'00:00:00','00:00:00','',0,'',2,'','',''),
 (69,'2010-07-22','17:20:48','00:00:00',1,1,2,'',2,'00:00:00','00:00:00','',0,'',2,'PN','',''),
 (70,'2010-07-22','17:22:07','00:00:00',2,1,2,'',2,'00:00:00','00:00:00','',0,'',2,'PN','',''),
 (71,'2010-07-22','17:27:17','00:00:00',3,1,2,'',2,'00:00:00','00:00:00','',0,'',2,'PN','',''),
 (72,'2010-07-22','17:28:25','00:00:00',4,1,2,'',2,'00:00:00','00:00:00','',0,'',2,'PN','',''),
 (73,'2010-07-22','17:29:15','00:00:00',5,1,2,'',2,'00:00:00','00:00:00','',0,'',2,'PN','',''),
 (74,'2010-07-22','17:29:49','00:00:00',6,1,2,'',2,'00:00:00','00:00:00','',0,'',2,'PN','','');
/*!40000 ALTER TABLE `ticketespera` ENABLE KEYS */;


--
-- Table structure for table `safi`.`tipocliente`
--

DROP TABLE IF EXISTS `tipocliente`;
CREATE TABLE `tipocliente` (
  `id_TipoCliente` int(11) NOT NULL auto_increment,
  `tipoCliente_Descripcion` varchar(45) NOT NULL default '',
  `tipoCliente_Nivel` int(10) unsigned NOT NULL default '0',
  `tipoCliente_Estado` varchar(1) NOT NULL default '',
  `tipoCliente_Sigla` varchar(1) NOT NULL default '',
  PRIMARY KEY  (`id_TipoCliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='Tabla de prioridades de atencion';

--
-- Dumping data for table `safi`.`tipocliente`
--

/*!40000 ALTER TABLE `tipocliente` DISABLE KEYS */;
INSERT INTO `tipocliente` (`id_TipoCliente`,`tipoCliente_Descripcion`,`tipoCliente_Nivel`,`tipoCliente_Estado`,`tipoCliente_Sigla`) VALUES 
 (1,'SOCIO',1,'A','S'),
 (2,'NO SOCIO',2,'A','N'),
 (3,'ESPECIAL',0,'A','E');
/*!40000 ALTER TABLE `tipocliente` ENABLE KEYS */;


--
-- Table structure for table `safi`.`tmpdetalleoperador`
--

DROP TABLE IF EXISTS `tmpdetalleoperador`;
CREATE TABLE `tmpdetalleoperador` (
  `fecha` date NOT NULL default '0000-00-00',
  `usuario` varchar(10) NOT NULL default '',
  `servicio` varchar(45) NOT NULL default '0',
  `ticket` int(10) unsigned NOT NULL default '0',
  `hora_Solicitud` varchar(10) default NULL,
  `hora_Llamado` varchar(10) default NULL,
  `tiempo_Espera` varchar(10) default NULL,
  `hora_Finalizacion` varchar(10) default NULL,
  `tiempo_Atencion` varchar(10) default NULL,
  `segundos_Espera` int(10) unsigned NOT NULL default '0',
  `segundos_atencion` int(10) unsigned NOT NULL default '0',
  `fecha_desde` date NOT NULL default '0000-00-00',
  `fecha_Hasta` date NOT NULL default '0000-00-00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `safi`.`tmpdetalleoperador`
--

/*!40000 ALTER TABLE `tmpdetalleoperador` DISABLE KEYS */;
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','CRM','CAJA',29,'09:05:44','09:05:57','00:00:13','09:08:58','00:03:01',13,181,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',35,'09:13:27','09:14:53','00:01:26','09:23:29','00:08:36',86,516,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',42,'09:26:58','09:27:04','00:00:06','09:41:16','00:14:12',6,852,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',49,'09:40:56','09:41:17','00:00:21','09:46:15','00:04:58',21,298,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',64,'09:49:41','09:53:59','00:04:18','10:05:46','00:11:47',258,707,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',74,'10:03:01','10:05:47','00:02:46','10:06:31','00:00:44',166,44,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',76,'10:05:14','10:06:34','00:01:20','10:17:46','00:11:12',80,672,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',87,'10:15:39','10:17:48','00:02:09','10:23:49','00:06:01',129,361,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','CRM','CAJA',94,'10:23:57','10:24:05','00:00:08','10:30:13','00:06:08',8,368,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',112,'10:51:25','10:51:31','00:00:06','10:54:47','00:03:16',6,196,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',44,'11:04:28','11:04:33','00:00:05','11:15:30','00:10:57',5,657,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',43,'11:15:16','11:15:31','00:00:15','11:22:16','00:06:45',15,405,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',132,'11:21:40','11:22:29','00:00:49','11:31:16','00:08:47',49,527,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',149,'11:42:43','11:42:47','00:00:04','11:50:25','00:07:38',4,458,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',161,'11:54:31','11:54:39','00:00:08','11:57:06','00:02:27',8,147,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',164,'11:57:33','11:57:47','00:00:14','11:58:27','00:00:40',14,40,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','CRM','CAJA',179,'14:25:01','14:25:55','00:00:54','14:32:28','00:06:33',54,393,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',188,'14:28:17','14:32:30','00:04:13','14:34:24','00:01:54',253,114,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',58,'14:38:36','14:39:30','00:00:54','14:41:40','00:02:10',54,130,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',202,'14:44:06','14:44:15','00:00:09','14:49:35','00:05:20',9,320,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',208,'14:48:14','14:49:45','00:01:31','14:54:48','00:05:03',91,303,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',213,'14:55:55','14:56:01','00:00:06','15:02:45','00:06:44',6,404,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',222,'15:01:07','15:02:46','00:01:39','15:07:26','00:04:40',99,280,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',227,'15:07:45','15:08:22','00:00:37','15:17:07','00:08:45',37,525,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','CRM','CAJA',234,'15:17:13','15:17:31','00:00:18','15:18:20','00:00:49',18,49,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',237,'15:22:03','15:22:13','00:00:10','15:30:37','00:08:24',10,504,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',249,'15:31:18','15:31:21','00:00:03','15:37:22','00:06:01',3,361,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',254,'15:37:11','15:37:23','00:00:12','15:40:52','00:03:29',12,209,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',258,'15:40:38','15:40:53','00:00:15','15:49:35','00:08:42',15,522,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',68,'15:54:30','15:55:51','00:01:21','16:00:44','00:04:53',81,293,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',287,'15:58:29','16:01:23','00:02:54','16:01:33','00:00:10',174,10,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',289,'16:04:01','16:04:13','00:00:12','16:09:30','00:05:17',12,317,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','CRM','RENTA DIGNIDAD',21,'16:09:15','16:09:46','00:00:31','16:22:14','00:12:28',31,748,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',311,'16:16:51','16:22:15','00:05:24','16:26:20','00:04:05',324,245,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',320,'16:26:12','16:26:59','00:00:47','16:31:34','00:04:35',47,275,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',321,'16:27:30','16:31:35','00:04:05','16:38:06','00:06:31',245,391,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',87,'16:36:25','16:38:07','00:01:42','16:42:52','00:04:45',102,285,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',90,'16:42:53','16:43:06','00:00:13','16:46:54','00:03:48',13,228,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',338,'16:46:09','16:46:56','00:00:47','16:47:28','00:00:32',47,32,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',339,'16:46:24','16:47:30','00:01:06','16:49:53','00:02:23',66,143,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','CRM','CAJA',345,'16:54:46','16:55:05','00:00:19','16:59:21','00:04:16',19,256,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',351,'17:00:45','17:01:26','00:00:41','17:05:12','00:03:46',41,226,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',355,'17:04:06','17:05:13','00:01:07','17:08:16','00:03:03',67,183,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',359,'17:07:19','17:08:17','00:00:58','17:11:09','00:02:52',58,172,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',364,'17:17:51','17:18:00','00:00:09','17:18:22','00:00:22',9,22,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',369,'17:26:57','17:27:05','00:00:08','17:30:36','00:03:31',8,211,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',370,'17:31:15','17:31:21','00:00:06','17:32:34','00:01:13',6,73,'2009-10-15','2009-10-15'),
 ('2009-10-15','CRM','CAJA',373,'17:32:33','17:32:38','00:00:05','17:35:27','00:02:49',5,169,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','CRM','CAJA',381,'17:46:37','17:46:45','00:00:08','17:48:45','00:02:00',8,120,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',3,'08:25:04','08:25:37','00:00:33','08:27:39','00:02:02',33,122,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',5,'08:25:23','08:27:40','00:02:17','08:44:22','00:16:42',137,1002,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',1,'08:43:54','08:44:23','00:00:29','08:52:32','00:08:09',29,489,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',5,'09:00:09','09:01:12','00:01:03','09:02:09','00:00:57',63,57,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',24,'09:03:04','09:03:27','00:00:23','09:09:31','00:06:04',23,364,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',33,'09:12:36','09:12:44','00:00:08','09:16:10','00:03:26',8,206,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',36,'09:19:26','09:19:33','00:00:07','09:27:15','00:07:42',7,462,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','GHF','CAJA',45,'09:35:07','09:35:13','00:00:06','09:36:57','00:01:44',6,104,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',46,'09:37:50','09:38:00','00:00:10','09:39:34','00:01:34',10,94,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',50,'09:41:14','09:41:30','00:00:16','09:45:26','00:03:56',16,236,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',56,'09:45:59','09:46:17','00:00:18','09:46:43','00:00:26',18,26,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',57,'09:46:33','09:46:44','00:00:11','09:54:30','00:07:46',11,466,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',68,'09:55:00','09:57:21','00:02:21','10:00:45','00:03:24',141,204,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',18,'10:04:52','10:05:33','00:00:41','10:08:59','00:03:26',41,206,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',78,'10:09:30','10:09:43','00:00:13','10:11:38','00:01:55',13,115,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','GHF','CAJA',82,'10:11:11','10:11:39','00:00:28','10:15:57','00:04:18',28,258,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',85,'10:13:10','10:15:58','00:02:48','10:18:13','00:02:15',168,135,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',24,'10:18:11','10:18:14','00:00:03','10:20:34','00:02:20',3,140,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',90,'10:19:27','10:20:35','00:01:08','10:26:08','00:05:33',68,333,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',96,'10:24:37','10:26:09','00:01:32','10:26:20','00:00:11',92,11,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',97,'10:24:38','10:26:21','00:01:43','10:26:26','00:00:05',103,5,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',99,'10:29:16','10:29:24','00:00:08','10:36:27','00:07:03',8,423,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',107,'10:40:46','10:41:07','00:00:21','10:52:19','00:11:12',21,672,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','GHF','CAJA',118,'11:02:23','11:02:34','00:00:11','11:03:16','00:00:42',11,42,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',119,'11:08:37','11:08:48','00:00:11','11:15:41','00:06:53',11,413,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',136,'11:23:21','11:26:05','00:02:44','11:29:14','00:03:09',164,189,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',139,'11:29:08','11:29:15','00:00:07','11:33:19','00:04:04',7,244,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',142,'11:35:02','11:35:19','00:00:17','11:38:36','00:03:17',17,197,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',146,'11:40:08','11:40:20','00:00:12','11:42:51','00:02:31',12,151,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',151,'11:44:02','11:44:47','00:00:45','11:46:30','00:01:43',45,103,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',152,'11:44:18','11:46:35','00:02:17','11:48:17','00:01:42',137,102,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','GHF','CAJA',157,'11:51:29','11:52:02','00:00:33','11:53:24','00:01:22',33,82,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',159,'11:53:20','11:53:24','00:00:04','12:13:22','00:19:58',4,1198,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',173,'12:16:08','12:16:27','00:00:19','12:19:10','00:02:43',19,163,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',176,'12:19:39','12:19:52','00:00:13','12:20:39','00:00:47',13,47,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',180,'14:25:04','14:26:08','00:01:04','14:31:43','00:05:35',64,335,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',186,'14:25:23','14:31:44','00:06:21','14:34:37','00:02:53',381,173,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',193,'14:36:32','14:36:47','00:00:15','14:37:55','00:01:08',15,68,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',194,'14:37:23','14:37:56','00:00:33','14:43:11','00:05:15',33,315,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','GHF','CAJA',201,'14:42:58','14:43:12','00:00:14','14:44:53','00:01:41',14,101,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',203,'14:45:14','14:45:24','00:00:10','14:53:53','00:08:29',10,509,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',218,'14:57:33','14:57:42','00:00:09','15:00:04','00:02:22',9,142,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',220,'14:59:54','15:00:04','00:00:10','15:09:09','00:09:05',10,545,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','RENTA DIGNIDAD',17,'15:15:36','15:16:19','00:00:43','15:25:51','00:09:32',43,572,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',64,'15:24:52','15:25:52','00:01:00','15:28:01','00:02:09',60,129,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',244,'15:26:05','15:28:02','00:01:57','15:29:33','00:01:31',117,91,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',246,'15:27:39','15:29:33','00:01:54','15:29:38','00:00:05',114,5,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','GHF','CAJA',247,'15:28:44','15:29:39','00:00:55','15:32:22','00:02:43',55,163,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',250,'15:31:23','15:32:23','00:01:00','15:36:17','00:03:54',60,234,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',255,'15:38:39','15:38:53','00:00:14','15:41:52','00:02:59',14,179,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',260,'15:41:57','15:42:10','00:00:13','15:44:27','00:02:17',13,137,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',263,'15:43:48','15:44:28','00:00:40','15:48:31','00:04:03',40,243,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',270,'15:48:02','15:48:32','00:00:30','15:51:07','00:02:35',30,155,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',272,'15:49:05','15:51:08','00:02:03','15:53:51','00:02:43',123,163,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',277,'15:53:44','15:53:52','00:00:08','15:57:51','00:03:59',8,239,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','GHF','CAJA',281,'15:56:10','15:57:52','00:01:42','16:00:14','00:02:22',102,142,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',284,'15:57:05','16:00:15','00:03:10','16:04:44','00:04:29',190,269,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',293,'16:04:45','16:04:50','00:00:05','16:09:20','00:04:30',5,270,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',296,'16:06:37','16:09:21','00:02:44','16:13:48','00:04:27',164,267,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',302,'16:10:50','16:13:48','00:02:58','16:16:28','00:02:40',178,160,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',304,'16:12:04','16:16:29','00:04:25','16:19:00','00:02:31',265,151,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',306,'16:14:43','16:19:20','00:04:37','16:21:07','00:01:47',277,107,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',309,'16:16:23','16:21:08','00:04:45','16:22:55','00:01:47',285,107,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','GHF','CAJA',313,'16:17:52','16:22:56','00:05:04','16:26:04','00:03:08',304,188,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',319,'16:23:40','16:26:22','00:02:42','16:31:56','00:05:34',162,334,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',322,'16:28:43','16:31:57','00:03:14','16:34:37','00:02:40',194,160,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',325,'16:32:25','16:34:38','00:02:13','16:38:18','00:03:40',133,220,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',91,'16:36:40','16:38:19','00:01:39','16:39:55','00:01:36',99,96,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',329,'16:38:58','16:39:55','00:00:57','16:41:52','00:01:57',57,117,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',332,'16:39:34','16:41:53','00:02:19','16:44:07','00:02:14',139,134,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',340,'16:47:30','16:48:38','00:01:08','16:50:51','00:02:13',68,133,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','GHF','CAJA',349,'16:57:11','16:58:58','00:01:47','17:06:18','00:07:20',107,440,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',356,'17:05:52','17:06:19','00:00:27','17:11:08','00:04:49',27,289,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',366,'17:22:53','17:23:05','00:00:12','17:25:00','00:01:55',12,115,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',367,'17:26:18','17:26:39','00:00:21','17:33:21','00:06:42',21,402,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',376,'17:35:26','17:35:29','00:00:03','17:40:18','00:04:49',3,289,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',379,'17:40:42','17:40:59','00:00:17','17:54:42','00:13:43',17,823,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',386,'17:54:07','17:54:44','00:00:37','17:54:49','00:00:05',37,5,'2009-10-15','2009-10-15'),
 ('2009-10-15','GHF','CAJA',387,'17:54:26','17:54:50','00:00:24','17:54:53','00:00:03',24,3,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','LSA','PLATAFORMA',1,'08:24:50','08:24:59','00:00:09','08:43:54','00:18:55',9,1135,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',5,'08:51:02','08:52:00','00:00:58','09:00:09','00:08:09',58,489,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',6,'08:52:59','09:00:11','00:07:12','09:15:51','00:15:40',432,940,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',8,'09:00:15','09:15:54','00:15:39','09:20:41','00:04:47',939,287,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',9,'09:00:50','09:20:42','00:19:52','09:49:00','00:28:18',1192,1698,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',14,'09:18:26','09:50:21','00:31:55','09:50:29','00:00:08',1915,8,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',16,'09:23:25','09:50:46','00:27:21','09:55:47','00:05:01',1641,301,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',17,'09:26:41','09:55:49','00:29:08','09:56:01','00:00:12',1748,12,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','LSA','PLATAFORMA',18,'09:30:44','09:56:03','00:25:19','10:04:52','00:08:49',1519,529,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',23,'09:45:00','10:13:53','00:28:53','10:21:55','00:08:02',1733,482,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',26,'09:53:44','10:21:57','00:28:13','10:22:03','00:00:06',1693,6,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',27,'09:53:45','10:22:05','00:28:20','10:22:11','00:00:06',1700,6,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',28,'09:55:24','10:22:12','00:26:48','10:22:20','00:00:08',1608,8,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',29,'09:59:16','10:22:21','00:23:05','10:22:31','00:00:10',1385,10,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',30,'09:59:17','10:22:31','00:23:14','10:22:38','00:00:07',1394,7,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','LSA','PLATAFORMA',31,'10:01:30','10:22:39','00:21:09','10:23:42','00:01:03',1269,63,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',34,'10:18:25','10:23:47','00:05:22','10:23:57','00:00:10',322,10,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',35,'10:18:54','10:23:58','00:05:04','10:52:11','00:28:13',304,1693,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',44,'10:48:41','10:52:12','00:03:31','11:04:28','00:12:16',211,736,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',48,'11:10:05','11:19:11','00:09:06','11:19:14','00:00:03',546,3,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',43,'11:22:16','11:35:41','00:13:25','11:35:54','00:00:13',805,13,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',49,'11:29:23','11:35:56','00:06:33','11:54:57','00:19:01',393,1141,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',51,'11:46:11','11:54:58','00:08:47','11:55:10','00:00:12',527,12,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','LSA','PLATAFORMA',52,'11:52:09','11:55:13','00:03:04','12:13:29','00:18:16',184,1096,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',55,'12:05:38','12:13:44','00:08:06','12:14:23','00:00:39',486,39,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',56,'12:12:01','12:14:24','00:02:23','12:14:32','00:00:08',143,8,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',57,'14:17:36','14:20:31','00:02:55','15:20:19','00:59:48',175,3588,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',65,'15:15:01','15:20:20','00:05:19','15:22:49','00:02:29',319,149,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',66,'15:18:12','15:22:50','00:04:38','15:36:19','00:13:29',278,809,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',68,'15:28:10','15:51:34','00:23:24','15:54:30','00:02:56',1404,176,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','LSA','PLATAFORMA',67,'15:28:10','15:36:20','00:08:10','15:51:33','00:15:13',490,913,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',69,'15:35:59','15:55:03','00:19:04','15:55:37','00:00:34',1144,34,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',70,'15:37:19','15:55:38','00:18:19','15:55:49','00:00:11',1099,11,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',71,'15:43:13','15:55:50','00:12:37','15:55:53','00:00:03',757,3,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',72,'15:45:58','15:55:54','00:09:56','15:55:55','00:00:01',596,1,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',74,'15:45:59','15:56:22','00:10:23','15:56:25','00:00:03',623,3,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',73,'15:45:59','15:56:10','00:10:11','15:56:21','00:00:11',611,11,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',75,'15:48:14','15:56:27','00:08:13','15:56:31','00:00:04',493,4,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','LSA','PLATAFORMA',76,'15:50:43','15:56:33','00:05:50','15:56:34','00:00:01',350,1,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',77,'15:54:18','15:56:35','00:02:17','16:25:35','00:29:00',137,1740,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',88,'16:12:01','16:25:36','00:13:35','16:29:57','00:04:21',815,261,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',89,'16:21:06','16:29:57','00:08:51','16:31:36','00:01:39',531,99,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',91,'16:25:39','16:31:37','00:05:58','16:36:40','00:05:03',358,303,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',92,'16:31:50','16:36:47','00:04:57','16:41:03','00:04:16',297,256,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',96,'16:35:55','16:46:28','00:10:33','16:46:39','00:00:11',633,11,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',97,'16:35:56','16:46:40','00:10:44','16:46:45','00:00:05',644,5,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','LSA','PLATAFORMA',98,'16:36:18','16:46:46','00:10:28','16:46:51','00:00:05',628,5,'2009-10-15','2009-10-15'),
 ('2009-10-15','LSA','PLATAFORMA',99,'16:36:32','16:46:52','00:10:20','17:56:12','01:09:20',620,4160,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',19,'09:36:44','09:56:56','00:20:12','09:58:29','00:01:33',1212,93,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',20,'09:38:12','09:58:32','00:20:20','10:23:21','00:24:49',1220,1489,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',33,'10:14:29','10:23:22','00:08:53','10:27:44','00:04:22',533,262,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',36,'10:20:06','10:27:45','00:07:39','10:46:26','00:18:41',459,1121,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',40,'10:40:57','10:46:34','00:05:37','10:46:47','00:00:13',337,13,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','MS1','PLATAFORMA',41,'10:40:58','10:46:47','00:05:49','10:46:49','00:00:02',349,2,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',42,'10:41:48','10:46:50','00:05:02','10:51:25','00:04:35',302,275,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',43,'10:48:01','10:51:27','00:03:26','11:15:16','00:23:49',206,1429,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',50,'11:32:21','11:39:47','00:07:26','11:56:40','00:16:53',446,1013,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',53,'11:52:10','11:56:41','00:04:31','12:02:12','00:05:31',271,331,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',78,'15:55:38','16:01:49','00:06:11','16:01:56','00:00:07',371,7,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',79,'15:56:50','16:01:57','00:05:07','16:01:57','00:00:00',307,0,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',80,'16:00:17','16:01:58','00:01:41','16:01:59','00:00:01',101,1,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','MS1','PLATAFORMA',81,'16:01:14','16:02:00','00:00:46','16:06:04','00:04:04',46,244,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',82,'16:01:52','16:10:35','00:08:43','16:14:22','00:03:47',523,227,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',83,'16:03:33','16:14:33','00:11:00','16:14:38','00:00:05',660,5,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',85,'16:07:05','16:22:50','00:15:45','16:22:56','00:00:06',945,6,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',84,'16:07:05','16:14:39','00:07:34','16:19:19','00:04:40',454,280,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',86,'16:07:54','16:22:57','00:15:03','16:23:00','00:00:03',903,3,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',87,'16:11:25','16:23:01','00:11:36','16:36:25','00:13:24',696,804,'2009-10-15','2009-10-15'),
 ('2009-10-15','MS1','PLATAFORMA',299,'16:15:26','16:19:21','00:03:55','16:21:33','00:02:12',235,132,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','MTA','RENTA DIGNIDAD',1,'08:24:55','08:32:21','00:07:26','08:32:58','00:00:37',446,37,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',2,'08:24:59','08:25:31','00:00:32','08:26:04','00:00:33',32,33,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',4,'08:25:08','08:26:05','00:00:57','08:29:39','00:03:34',57,214,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',6,'08:27:01','08:29:40','00:02:39','08:32:20','00:02:40',159,160,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',14,'08:46:59','08:47:10','00:00:11','08:55:50','00:08:40',11,520,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',19,'08:54:53','08:55:51','00:00:58','09:03:46','00:07:55',58,475,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',25,'09:03:05','09:03:47','00:00:42','09:43:29','00:39:42',42,2382,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',51,'09:41:20','09:43:30','00:02:10','09:43:58','00:00:28',130,28,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','MTA','CAJA',52,'09:41:54','09:43:58','00:02:04','09:45:06','00:01:08',124,68,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',53,'09:44:42','09:45:06','00:00:24','09:51:24','00:06:18',24,378,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',62,'09:49:11','09:51:26','00:02:15','09:56:55','00:05:29',135,329,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',69,'09:55:35','09:57:35','00:02:00','10:00:50','00:03:15',120,195,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',71,'09:56:22','10:00:51','00:04:29','10:03:09','00:02:18',269,138,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',13,'10:02:10','10:03:10','00:01:00','10:10:02','00:06:52',60,412,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',83,'10:12:50','10:14:28','00:01:38','10:23:18','00:08:50',98,530,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',25,'10:23:11','10:23:23','00:00:12','10:24:51','00:01:28',12,88,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','MTA','CAJA',95,'10:24:37','10:24:52','00:00:15','10:30:26','00:05:34',15,334,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',102,'10:32:21','10:32:32','00:00:11','10:34:31','00:01:59',11,119,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',103,'10:34:49','10:34:56','00:00:07','10:35:26','00:00:30',7,30,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',104,'10:35:14','10:35:32','00:00:18','10:41:31','00:05:59',18,359,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',127,'11:19:02','11:19:12','00:00:10','11:19:33','00:00:21',10,21,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',128,'11:19:31','11:19:36','00:00:05','11:22:54','00:03:18',5,198,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','RENTA DIGNIDAD',10,'11:22:26','11:22:55','00:00:29','11:31:34','00:08:39',29,519,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',141,'11:33:00','11:33:06','00:00:06','11:40:38','00:07:32',6,452,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','MTA','CAJA',147,'11:40:36','11:40:46','00:00:10','11:42:41','00:01:55',10,115,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',150,'11:43:32','11:43:37','00:00:05','11:47:18','00:03:41',5,221,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',155,'11:45:44','11:47:33','00:01:49','11:50:05','00:02:32',109,152,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',154,'11:45:44','11:47:19','00:01:35','11:47:32','00:00:13',95,13,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',156,'11:49:46','11:50:06','00:00:20','11:55:59','00:05:53',20,353,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',162,'11:54:37','11:56:00','00:01:23','12:01:09','00:05:09',83,309,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',177,'14:24:55','14:24:59','00:00:04','14:31:22','00:06:23',4,383,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',185,'14:25:19','14:31:22','00:06:03','14:38:32','00:07:10',363,430,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','MTA','CAJA',195,'14:38:32','14:38:42','00:00:10','14:41:13','00:02:31',10,151,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',197,'14:41:19','14:41:31','00:00:12','14:46:19','00:04:48',12,288,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',204,'14:45:17','14:46:20','00:01:03','14:56:05','00:09:45',63,585,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',215,'14:57:03','14:57:11','00:00:08','15:02:57','00:05:46',8,346,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',223,'15:02:48','15:02:58','00:00:10','15:06:58','00:04:00',10,240,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',226,'15:05:17','15:07:02','00:01:45','15:10:43','00:03:41',105,221,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',228,'15:07:45','15:10:44','00:02:59','15:13:02','00:02:18',179,138,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',231,'15:09:46','15:13:03','00:03:17','15:21:17','00:08:14',197,494,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','MTA','CAJA',240,'15:23:48','15:24:04','00:00:16','15:25:04','00:01:00',16,60,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',241,'15:24:17','15:25:05','00:00:48','15:27:40','00:02:35',48,155,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',243,'15:26:05','15:27:41','00:01:36','15:34:02','00:06:21',96,381,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',252,'15:34:00','15:34:04','00:00:04','15:40:03','00:05:59',4,359,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',265,'15:45:07','15:45:41','00:00:34','15:48:28','00:02:47',34,167,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',269,'15:47:57','15:48:30','00:00:33','15:52:08','00:03:38',33,218,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',274,'15:51:34','15:52:12','00:00:38','15:57:56','00:05:44',38,344,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',282,'15:56:10','15:57:57','00:01:47','16:00:17','00:02:20',107,140,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','MTA','CAJA',285,'15:57:05','16:00:21','00:03:16','16:01:00','00:00:39',196,39,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',286,'15:58:29','16:01:01','00:02:32','16:01:42','00:00:41',152,41,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',288,'16:03:54','16:04:01','00:00:07','16:10:09','00:06:08',7,368,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',298,'16:09:53','16:10:10','00:00:17','16:12:51','00:02:41',17,161,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',300,'16:10:17','16:12:52','00:02:35','16:18:38','00:05:46',155,346,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',305,'16:13:15','16:18:38','00:05:23','16:23:45','00:05:07',323,307,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',314,'16:17:53','16:23:46','00:05:53','16:24:15','00:00:29',353,29,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',316,'16:22:00','16:24:16','00:02:16','16:24:31','00:00:15',136,15,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','MTA','CAJA',318,'16:23:33','16:24:32','00:00:59','16:37:17','00:12:45',59,765,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',327,'16:35:03','16:37:18','00:02:15','16:40:09','00:02:51',135,171,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','RENTA DIGNIDAD',26,'16:36:11','16:43:17','00:07:06','16:44:44','00:01:27',426,87,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',330,'16:39:24','16:40:10','00:00:46','16:43:16','00:03:06',46,186,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',335,'16:44:40','16:44:45','00:00:05','16:48:41','00:03:56',5,236,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',341,'16:47:58','16:48:42','00:00:44','16:54:18','00:05:36',44,336,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',350,'16:57:56','16:59:14','00:01:18','17:03:25','00:04:11',78,251,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',354,'17:03:50','17:04:11','00:00:21','17:06:23','00:02:12',21,132,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','MTA','CAJA',357,'17:05:53','17:06:24','00:00:31','17:08:51','00:02:27',31,147,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',361,'17:08:02','17:08:52','00:00:50','17:13:46','00:04:54',50,294,'2009-10-15','2009-10-15'),
 ('2009-10-15','MTA','CAJA',368,'17:26:34','17:26:40','00:00:06','17:35:33','00:08:53',6,533,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',1,'08:24:58','08:25:24','00:00:26','08:31:51','00:06:27',26,387,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',10,'08:32:40','08:32:58','00:00:18','08:47:58','00:15:00',18,900,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',15,'08:47:00','08:48:00','00:01:00','08:48:18','00:00:18',60,18,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',16,'08:47:01','08:48:19','00:01:18','08:49:16','00:00:57',78,57,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',17,'08:53:16','08:53:30','00:00:14','08:56:38','00:03:08',14,188,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','OSN','CAJA',21,'08:59:08','08:59:13','00:00:05','09:05:27','00:06:14',5,374,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',28,'09:05:39','09:05:40','00:00:01','09:10:33','00:04:53',1,293,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',31,'09:10:00','09:10:34','00:00:34','09:11:14','00:00:40',34,40,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',4,'09:11:52','09:12:14','00:00:22','09:15:33','00:03:19',22,199,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',6,'09:15:51','09:16:06','00:00:15','09:20:53','00:04:47',15,287,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',38,'09:19:54','09:20:56','00:01:02','09:21:08','00:00:12',62,12,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',40,'09:21:21','09:24:39','00:03:18','09:25:12','00:00:33',198,33,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',43,'09:27:16','09:27:28','00:00:12','09:33:18','00:05:50',12,350,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','OSN','CAJA',44,'09:33:05','09:33:19','00:00:14','09:35:17','00:01:58',14,118,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',54,'09:45:04','09:45:11','00:00:07','09:48:55','00:03:44',7,224,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',60,'09:48:01','09:50:32','00:02:31','09:50:41','00:00:09',151,9,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',59,'09:48:01','09:49:01','00:01:00','09:50:31','00:01:30',60,90,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',61,'09:48:36','09:50:42','00:02:06','09:55:21','00:04:39',126,279,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',66,'09:53:18','09:55:22','00:02:04','10:06:36','00:11:14',124,674,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',77,'10:05:39','10:06:37','00:00:58','10:19:50','00:13:13',58,793,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',88,'10:15:41','10:19:52','00:04:11','10:22:05','00:02:13',251,133,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','OSN','CAJA',92,'10:22:26','10:22:40','00:00:14','10:28:16','00:05:36',14,336,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',101,'10:31:19','10:31:36','00:00:17','10:32:21','00:00:45',17,45,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',111,'10:48:45','10:49:03','00:00:18','10:52:17','00:03:14',18,194,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',113,'10:51:38','10:52:18','00:00:40','11:07:50','00:15:32',40,932,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',122,'11:14:35','11:14:44','00:00:09','11:17:38','00:02:54',9,174,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',126,'11:17:28','11:17:45','00:00:17','11:22:46','00:05:01',17,301,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',133,'11:22:57','11:23:02','00:00:05','11:24:57','00:01:55',5,115,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',134,'11:23:01','11:24:58','00:01:57','11:25:44','00:00:46',117,46,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','OSN','CAJA',135,'11:23:11','11:25:44','00:02:33','11:26:51','00:01:07',153,67,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',137,'11:23:45','11:26:56','00:03:11','11:34:41','00:07:45',191,465,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',143,'11:37:18','11:37:32','00:00:14','11:38:06','00:00:34',14,34,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',145,'11:37:38','11:38:16','00:00:38','11:41:35','00:03:19',38,199,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',148,'11:40:36','11:41:48','00:01:12','11:42:40','00:00:52',72,52,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',160,'11:53:52','11:54:01','00:00:09','12:09:10','00:15:09',9,909,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',170,'12:11:41','12:11:53','00:00:12','12:14:33','00:02:40',12,160,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',172,'12:15:43','12:15:54','00:00:11','12:20:58','00:05:04',11,304,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','OSN','CAJA',178,'14:24:58','14:25:06','00:00:08','14:29:39','00:04:33',8,273,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',182,'14:25:10','14:29:40','00:04:30','14:29:48','00:00:08',270,8,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',183,'14:25:14','14:29:48','00:04:34','14:32:11','00:02:23',274,143,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',187,'14:27:13','14:32:12','00:04:59','14:32:46','00:00:34',299,34,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',189,'14:28:17','14:32:47','00:04:30','14:32:56','00:00:09',270,9,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',191,'14:30:56','14:33:09','00:02:13','14:42:00','00:08:51',133,531,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',199,'14:42:50','14:42:53','00:00:03','14:47:36','00:04:43',3,283,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',206,'14:47:29','14:47:37','00:00:08','14:47:46','00:00:09',8,9,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','OSN','CAJA',209,'14:48:23','14:52:50','00:04:27','14:55:28','00:02:38',267,158,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',217,'14:57:30','14:57:34','00:00:04','14:59:40','00:02:06',4,126,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',219,'14:59:52','14:59:58','00:00:06','15:13:09','00:13:11',6,791,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',232,'15:12:14','15:13:09','00:00:55','15:19:01','00:05:52',55,352,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','RENTA DIGNIDAD',19,'15:18:43','15:19:12','00:00:29','15:23:23','00:04:11',29,251,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',239,'15:23:39','15:23:54','00:00:15','15:26:53','00:02:59',15,179,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',242,'15:24:18','15:26:54','00:02:36','15:27:03','00:00:09',156,9,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',251,'15:33:09','15:33:33','00:00:24','15:36:18','00:02:45',24,165,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','OSN','CAJA',257,'15:40:38','15:40:51','00:00:13','15:42:07','00:01:16',13,76,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',259,'15:41:57','15:42:07','00:00:10','15:44:39','00:02:32',10,152,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',264,'15:44:04','15:44:40','00:00:36','15:47:12','00:02:32',36,152,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',267,'15:46:24','15:47:35','00:01:11','15:48:15','00:00:40',71,40,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',268,'15:46:58','15:48:16','00:01:18','15:51:13','00:02:57',78,177,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',273,'15:51:18','15:51:25','00:00:07','15:53:04','00:01:39',7,99,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',275,'15:52:37','15:53:06','00:00:29','15:56:53','00:03:47',29,227,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',279,'15:55:11','15:56:53','00:01:42','15:57:34','00:00:41',102,41,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','OSN','CAJA',280,'15:55:29','15:57:36','00:02:07','16:00:58','00:03:22',127,202,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',290,'16:04:19','16:04:25','00:00:06','16:05:03','00:00:38',6,38,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',294,'16:05:18','16:05:37','00:00:19','16:08:53','00:03:16',19,196,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',81,'16:06:04','16:08:54','00:02:50','16:11:50','00:02:56',170,176,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',299,'16:09:58','16:11:51','00:01:53','16:15:26','00:03:35',113,215,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',82,'16:14:22','16:15:50','00:01:28','16:20:38','00:04:48',88,288,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',308,'16:15:22','16:20:43','00:05:21','16:35:04','00:14:21',321,861,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',326,'16:34:34','16:35:05','00:00:31','16:39:53','00:04:48',31,288,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','OSN','CAJA',328,'16:35:05','16:39:53','00:04:48','16:42:22','00:02:29',288,149,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',92,'16:41:03','16:42:23','00:01:20','16:42:45','00:00:22',80,22,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',334,'16:42:05','16:42:47','00:00:42','17:10:05','00:27:18',42,1638,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',365,'17:22:48','17:23:00','00:00:12','17:26:39','00:03:39',12,219,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',372,'17:31:57','17:32:12','00:00:15','17:34:37','00:02:25',15,145,'2009-10-15','2009-10-15'),
 ('2009-10-15','OSN','CAJA',375,'17:35:12','17:35:23','00:00:11','17:40:09','00:04:46',11,286,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',2,'08:25:11','08:25:21','00:00:10','08:33:34','00:08:13',10,493,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',3,'08:28:44','08:41:56','00:13:12','08:48:57','00:07:01',792,421,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','PHL','PLATAFORMA',4,'08:49:23','08:49:51','00:00:28','09:11:52','00:22:01',28,1321,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',7,'08:59:04','09:11:54','00:12:50','09:21:49','00:09:55',770,595,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',10,'09:00:51','09:21:54','00:21:03','09:22:03','00:00:09',1263,9,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',11,'09:01:39','09:22:03','00:20:24','09:45:40','00:23:37',1224,1417,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',12,'09:12:31','09:45:40','00:33:09','09:45:50','00:00:10',1989,10,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',13,'09:17:14','09:45:51','00:28:37','10:02:10','00:16:19',1717,979,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',21,'09:43:46','10:03:34','00:19:48','10:07:21','00:03:47',1188,227,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','PHL','PLATAFORMA',22,'09:43:51','10:07:22','00:23:31','10:14:18','00:06:56',1411,416,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',24,'09:50:52','10:14:19','00:23:27','10:18:11','00:03:52',1407,232,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',25,'09:52:26','10:18:13','00:25:47','10:23:11','00:04:58',1547,298,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',32,'10:12:21','10:23:12','00:10:51','10:34:38','00:11:26',651,686,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',37,'10:20:07','10:34:40','00:14:33','10:34:45','00:00:05',873,5,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',38,'10:30:19','10:34:46','00:04:27','10:39:03','00:04:17',267,257,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',39,'10:37:32','10:39:04','00:01:32','10:48:55','00:09:51',92,591,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','PHL','PLATAFORMA',45,'10:52:29','11:01:00','00:08:31','11:01:02','00:00:02',511,2,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',47,'11:09:21','11:10:17','00:00:56','12:08:12','00:57:55',56,3475,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',58,'14:34:40','14:38:18','00:03:38','14:38:36','00:00:18',218,18,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',59,'14:37:12','14:38:37','00:01:25','14:55:51','00:17:14',85,1034,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',60,'14:46:40','14:55:52','00:09:12','15:02:00','00:06:08',552,368,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',61,'14:50:44','15:02:01','00:11:17','15:02:04','00:00:03',677,3,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',62,'14:56:17','15:02:09','00:05:52','15:06:50','00:04:41',352,281,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',63,'15:02:36','15:06:51','00:04:15','15:08:32','00:01:41',255,101,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','PHL','PLATAFORMA',64,'15:13:52','15:19:46','00:05:54','15:24:52','00:05:06',354,306,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',230,'15:14:20','15:19:36','00:05:16','15:19:45','00:00:09',316,9,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',90,'16:24:25','16:30:08','00:05:43','16:42:53','00:12:45',343,765,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',93,'16:31:52','16:42:55','00:11:03','16:43:10','00:00:15',663,15,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',94,'16:33:50','16:43:11','00:09:21','16:45:16','00:02:05',561,125,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',95,'16:33:52','16:45:17','00:11:25','16:48:00','00:02:43',685,163,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',100,'16:39:18','16:48:00','00:08:42','16:51:03','00:03:03',522,183,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',101,'16:46:03','16:51:04','00:05:01','17:35:10','00:44:06',301,2646,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','PHL','PLATAFORMA',102,'16:54:16','17:35:11','00:40:55','17:35:13','00:00:02',2455,2,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',103,'17:00:31','17:35:14','00:34:43','17:35:15','00:00:01',2083,1,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',104,'17:01:41','17:35:16','00:33:35','17:35:17','00:00:01',2015,1,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',105,'17:02:08','17:35:18','00:33:10','17:35:19','00:00:01',1990,1,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',106,'17:02:09','17:35:20','00:33:11','17:35:21','00:00:01',1991,1,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',107,'17:09:29','17:35:21','00:25:52','17:35:22','00:00:01',1552,1,'2009-10-15','2009-10-15'),
 ('2009-10-15','PHL','PLATAFORMA',108,'17:35:48','17:41:31','00:05:43','17:41:49','00:00:18',343,18,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RS2','CAJA',11,'08:33:17','08:33:27','00:00:10','08:34:36','00:01:09',10,69,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',2,'08:33:34','08:34:37','00:01:03','08:38:46','00:04:09',63,249,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',20,'08:57:34','08:57:43','00:00:09','09:03:00','00:05:17',9,317,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',23,'09:01:00','09:03:01','00:02:01','09:06:10','00:03:09',121,189,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',30,'09:05:44','09:06:12','00:00:28','09:07:27','00:01:15',28,75,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',34,'09:13:27','09:13:54','00:00:27','09:16:10','00:02:16',27,136,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',37,'09:19:28','09:19:39','00:00:11','09:21:01','00:01:22',11,82,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',39,'09:20:15','09:23:51','00:03:36','09:25:11','00:01:20',216,80,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RS2','CAJA',8,'09:20:41','09:21:02','00:00:21','09:23:50','00:02:48',21,168,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',41,'09:21:39','09:25:12','00:03:33','09:30:36','00:05:24',213,324,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',48,'09:39:42','09:40:10','00:00:28','09:45:25','00:05:15',28,315,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',55,'09:45:52','09:46:01','00:00:09','09:47:28','00:01:27',9,87,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',58,'09:46:56','09:47:29','00:00:33','09:51:39','00:04:10',33,250,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',2,'09:49:20','09:51:40','00:02:20','09:51:56','00:00:16',140,16,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',3,'09:51:23','09:56:15','00:04:52','09:59:09','00:02:54',292,174,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',4,'09:51:25','09:59:10','00:07:45','09:59:21','00:00:11',465,11,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RS2','RENTA DIGNIDAD',5,'09:53:52','09:59:22','00:05:30','09:59:29','00:00:07',330,7,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',70,'09:55:44','09:59:40','00:03:56','10:03:27','00:03:47',236,227,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',19,'09:57:29','09:59:30','00:02:01','09:59:39','00:00:09',121,9,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',19,'09:58:29','09:59:30','00:01:01','09:59:39','00:00:09',61,9,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',72,'09:58:32','10:03:28','00:04:56','10:06:02','00:02:34',296,154,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',6,'10:04:01','10:06:03','00:02:02','10:10:24','00:04:21',122,261,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',7,'10:04:02','10:10:25','00:06:23','10:10:39','00:00:14',383,14,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',80,'10:09:46','10:10:40','00:00:54','10:15:32','00:04:52',54,292,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RS2','CAJA',84,'10:12:58','10:15:33','00:02:35','10:20:44','00:05:11',155,311,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',91,'10:21:21','10:21:48','00:00:27','10:23:22','00:01:34',27,94,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',93,'10:22:32','10:23:24','00:00:52','10:29:43','00:06:19',52,379,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',100,'10:29:26','10:29:44','00:00:18','10:34:29','00:04:45',18,285,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',106,'10:39:30','10:39:44','00:00:14','10:41:52','00:02:08',14,128,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',108,'10:42:38','10:42:44','00:00:06','10:46:08','00:03:24',6,204,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',110,'10:47:11','10:47:24','00:00:13','10:48:11','00:00:47',13,47,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',115,'10:55:56','10:56:20','00:00:24','10:59:54','00:03:34',24,214,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RS2','CAJA',116,'10:57:03','10:59:55','00:02:52','11:02:34','00:02:39',172,159,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',9,'11:10:15','11:10:32','00:00:17','11:13:51','00:03:19',17,199,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',121,'11:14:08','11:14:21','00:00:13','11:14:57','00:00:36',13,36,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',124,'11:15:36','11:15:42','00:00:06','11:20:44','00:05:02',6,302,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',129,'11:19:49','11:20:45','00:00:56','11:26:51','00:06:06',56,366,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',11,'11:22:27','11:26:51','00:04:24','11:26:59','00:00:08',264,8,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',138,'11:28:46','11:28:53','00:00:07','11:32:22','00:03:29',7,209,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',144,'11:37:34','11:37:59','00:00:25','11:54:04','00:16:05',25,965,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RS2','CAJA',163,'11:57:32','11:57:36','00:00:04','12:04:16','00:06:40',4,400,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',167,'12:04:02','12:04:16','00:00:14','12:08:23','00:04:07',14,247,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',169,'12:09:08','12:09:24','00:00:16','12:14:39','00:05:15',16,315,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',171,'12:15:11','12:15:27','00:00:16','12:19:03','00:03:36',16,216,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',175,'12:18:17','12:19:04','00:00:47','12:22:18','00:03:14',47,194,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',12,'12:24:30','12:24:38','00:00:08','12:24:49','00:00:11',8,11,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',190,'14:30:56','14:32:55','00:01:59','14:35:49','00:02:54',119,174,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',192,'14:35:24','14:35:53','00:00:29','14:40:03','00:04:10',29,250,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RS2','CAJA',196,'14:38:36','14:40:05','00:01:29','14:41:32','00:01:27',89,87,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',198,'14:41:24','14:41:33','00:00:09','14:43:23','00:01:50',9,110,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',13,'14:47:15','14:49:12','00:01:57','14:49:18','00:00:06',117,6,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',14,'14:47:15','14:49:18','00:02:03','14:49:29','00:00:11',123,11,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',207,'14:47:56','14:49:30','00:01:34','14:53:37','00:04:07',94,247,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',211,'14:50:02','14:53:38','00:03:36','14:54:23','00:00:45',216,45,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',214,'14:55:59','14:56:03','00:00:04','15:00:57','00:04:54',4,294,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',15,'14:59:28','15:00:57','00:01:29','15:01:05','00:00:08',89,8,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RS2','CAJA',221,'15:00:19','15:01:06','00:00:47','15:05:41','00:04:35',47,275,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',224,'15:04:06','15:05:42','00:01:36','15:08:45','00:03:03',96,183,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',16,'15:07:51','15:08:47','00:00:56','15:16:23','00:07:36',56,456,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',18,'15:16:36','15:16:52','00:00:16','15:21:23','00:04:31',16,271,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',236,'15:21:19','15:21:23','00:00:04','15:33:51','00:12:28',4,748,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',256,'15:38:49','15:39:01','00:00:12','15:42:21','00:03:20',12,200,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',261,'15:42:30','15:42:48','00:00:18','15:44:50','00:02:02',18,122,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',20,'15:43:00','15:44:51','00:01:51','16:03:07','00:18:16',111,1096,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RS2','CAJA',291,'16:04:23','16:04:27','00:00:04','16:06:39','00:02:12',4,132,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',295,'16:05:22','16:06:40','00:01:18','16:14:41','00:08:01',78,481,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',22,'16:09:17','16:14:43','00:05:26','16:21:27','00:06:44',326,404,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',23,'16:09:23','16:21:28','00:12:05','16:21:37','00:00:09',725,9,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',24,'16:11:42','16:21:38','00:09:56','16:21:46','00:00:08',596,8,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',310,'16:16:28','16:21:47','00:05:19','16:24:09','00:02:22',319,142,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',315,'16:20:10','16:24:10','00:04:00','16:24:19','00:00:09',240,9,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',317,'16:23:12','16:24:20','00:01:08','16:33:32','00:09:12',68,552,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RS2','CAJA',323,'16:30:05','16:33:33','00:03:28','16:38:43','00:05:10',208,310,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',25,'16:36:03','16:38:44','00:02:41','16:44:16','00:05:32',161,332,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',336,'16:45:54','16:46:26','00:00:32','16:49:44','00:03:18',32,198,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',342,'16:48:09','16:49:45','00:01:36','16:49:49','00:00:04',96,4,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',343,'16:51:18','16:51:29','00:00:11','16:58:19','00:06:50',11,410,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',348,'16:57:06','16:58:20','00:01:14','17:01:20','00:03:00',74,180,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','RENTA DIGNIDAD',27,'17:00:16','17:01:20','00:01:04','17:01:31','00:00:11',64,11,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',352,'17:02:36','17:02:59','00:00:23','17:07:16','00:04:17',23,257,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RS2','CAJA',358,'17:05:59','17:07:17','00:01:18','17:08:18','00:01:01',78,61,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',360,'17:08:01','17:08:20','00:00:19','17:14:16','00:05:56',19,356,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',363,'17:15:53','17:16:01','00:00:08','17:17:33','00:01:32',8,92,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',374,'17:34:27','17:34:35','00:00:08','17:35:44','00:01:09',8,69,'2009-10-15','2009-10-15'),
 ('2009-10-15','RS2','CAJA',377,'17:35:39','17:35:45','00:00:06','17:52:26','00:16:41',6,1001,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',7,'08:27:30','08:29:54','00:02:24','08:30:37','00:00:43',144,43,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',8,'08:28:20','08:30:38','00:02:18','08:31:03','00:00:25',138,25,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',9,'08:30:30','08:31:04','00:00:34','08:34:45','00:03:41',34,221,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RSL','CAJA',12,'08:34:32','08:34:45','00:00:13','08:43:19','00:08:34',13,514,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',13,'08:46:46','08:46:54','00:00:08','08:48:52','00:01:58',8,118,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',3,'08:48:57','08:49:06','00:00:09','08:54:03','00:04:57',9,297,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',18,'08:54:26','08:54:35','00:00:09','08:59:34','00:04:59',9,299,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',22,'08:59:58','09:00:24','00:00:26','09:03:59','00:03:35',26,215,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',26,'09:03:43','09:04:00','00:00:17','09:04:41','00:00:41',17,41,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',7,'09:21:49','09:23:10','00:01:21','09:26:20','00:03:10',81,190,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',47,'09:37:56','09:38:03','00:00:07','09:53:39','00:15:36',7,936,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RSL','CAJA',65,'09:53:10','09:54:29','00:01:19','09:58:29','00:04:00',79,240,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',73,'10:01:36','10:03:53','00:02:17','10:06:33','00:02:40',137,160,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',79,'10:09:45','10:10:03','00:00:18','10:10:39','00:00:36',18,36,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',81,'10:09:57','10:10:40','00:00:43','10:15:24','00:04:44',43,284,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',89,'10:16:32','10:20:16','00:03:44','10:23:22','00:03:06',224,186,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',98,'10:28:33','10:28:40','00:00:07','10:31:20','00:02:40',7,160,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',105,'10:37:26','10:37:35','00:00:09','10:40:12','00:02:37',9,157,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','RENTA DIGNIDAD',8,'10:40:51','10:41:39','00:00:48','10:41:41','00:00:02',48,2,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RSL','CAJA',109,'10:42:51','10:42:58','00:00:07','10:46:17','00:03:19',7,199,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',36,'10:46:26','10:46:56','00:00:30','10:47:29','00:00:33',30,33,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',114,'10:54:24','10:54:39','00:00:15','11:00:24','00:05:45',15,345,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',120,'11:10:44','11:10:49','00:00:05','11:12:38','00:01:49',5,109,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',123,'11:14:36','11:14:55','00:00:19','11:15:12','00:00:17',19,17,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',125,'11:16:34','11:16:40','00:00:06','11:17:55','00:01:15',6,75,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',130,'11:20:22','11:21:38','00:01:16','11:27:36','00:05:58',76,358,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',140,'11:29:57','11:30:01','00:00:04','11:46:59','00:16:58',4,1018,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RSL','CAJA',153,'11:45:18','11:47:06','00:01:48','11:52:53','00:05:47',108,347,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',158,'11:53:00','11:53:19','00:00:19','11:56:44','00:03:25',19,205,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',165,'12:00:27','12:00:33','00:00:06','12:01:59','00:01:26',6,86,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',166,'12:02:23','12:02:33','00:00:10','12:05:22','00:02:49',10,169,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',168,'12:05:09','12:05:23','00:00:14','12:09:16','00:03:53',14,233,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',174,'12:16:16','12:17:09','00:00:53','12:20:36','00:03:27',53,207,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',181,'14:25:07','14:27:05','00:01:58','14:27:33','00:00:28',118,28,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',184,'14:25:14','14:30:37','00:05:23','14:35:42','00:05:05',323,305,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RSL','CAJA',200,'14:42:53','14:42:58','00:00:05','14:46:34','00:03:36',5,216,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',205,'14:45:20','14:46:35','00:01:15','14:52:56','00:06:21',75,381,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',210,'14:48:55','14:52:57','00:04:02','14:53:59','00:01:02',242,62,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',212,'14:54:56','14:55:05','00:00:09','14:56:43','00:01:38',9,98,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',216,'14:57:23','14:57:30','00:00:07','15:02:51','00:05:21',7,321,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',61,'15:02:04','15:02:52','00:00:48','15:05:33','00:02:41',48,161,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',225,'15:04:42','15:05:48','00:01:06','15:10:54','00:05:06',66,306,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',63,'15:08:32','15:10:55','00:02:23','15:11:29','00:00:34',143,34,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RSL','CAJA',229,'15:08:47','15:11:30','00:02:43','15:12:17','00:00:47',163,47,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',230,'15:09:17','15:12:18','00:03:01','15:14:20','00:02:02',181,122,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',233,'15:16:45','15:16:49','00:00:04','15:18:20','00:01:31',4,91,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',238,'15:22:57','15:23:02','00:00:05','15:28:12','00:05:10',5,310,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',245,'15:27:18','15:29:13','00:01:55','15:29:59','00:00:46',115,46,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',248,'15:30:25','15:30:31','00:00:06','15:37:09','00:06:38',6,398,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',253,'15:36:41','15:37:10','00:00:29','15:44:13','00:07:03',29,423,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',262,'15:43:16','15:44:15','00:00:59','15:45:53','00:01:38',59,98,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RSL','CAJA',266,'15:46:13','15:46:39','00:00:26','15:50:16','00:03:37',26,217,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',271,'15:48:08','15:50:17','00:02:09','15:50:30','00:00:13',129,13,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',276,'15:52:43','15:53:50','00:01:07','15:59:38','00:05:48',67,348,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',283,'15:56:15','15:59:39','00:03:24','16:04:41','00:05:02',204,302,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',292,'16:04:28','16:04:42','00:00:14','16:08:57','00:04:15',14,255,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',297,'16:09:39','16:09:49','00:00:10','16:12:57','00:03:08',10,188,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',301,'16:10:22','16:13:24','00:03:02','16:15:24','00:02:00',182,120,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',303,'16:11:47','16:16:26','00:04:39','16:16:45','00:00:19',279,19,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RSL','CAJA',307,'16:15:20','16:19:33','00:04:13','16:22:47','00:03:14',253,194,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',312,'16:17:39','16:22:48','00:05:09','16:33:56','00:11:08',309,668,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',324,'16:31:44','16:33:57','00:02:13','16:40:33','00:06:36',133,396,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',331,'16:39:28','16:40:34','00:01:06','16:41:41','00:01:07',66,67,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',333,'16:39:48','16:42:21','00:02:33','16:44:30','00:02:09',153,129,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',337,'16:45:57','16:46:33','00:00:36','16:52:25','00:05:52',36,352,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',344,'16:51:40','16:52:26','00:00:46','16:56:56','00:04:30',46,270,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',346,'16:54:47','16:56:57','00:02:10','16:57:15','00:00:18',130,18,'2009-10-15','2009-10-15');
INSERT INTO `tmpdetalleoperador` (`fecha`,`usuario`,`servicio`,`ticket`,`hora_Solicitud`,`hora_Llamado`,`tiempo_Espera`,`hora_Finalizacion`,`tiempo_Atencion`,`segundos_Espera`,`segundos_atencion`,`fecha_desde`,`fecha_Hasta`) VALUES 
 ('2009-10-15','RSL','CAJA',353,'17:02:50','17:03:02','00:00:12','17:06:18','00:03:16',12,196,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',362,'17:15:30','17:15:43','00:00:13','17:20:35','00:04:52',13,292,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',371,'17:31:15','17:31:27','00:00:12','17:35:44','00:04:17',12,257,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',380,'17:43:26','17:43:52','00:00:26','17:46:24','00:02:32',26,152,'2009-10-15','2009-10-15'),
 ('2009-10-15','RSL','CAJA',382,'17:49:31','17:51:14','00:01:43','17:51:24','00:00:10',103,10,'2009-10-15','2009-10-15');
/*!40000 ALTER TABLE `tmpdetalleoperador` ENABLE KEYS */;


--
-- Table structure for table `safi`.`tmpestadisticausuario`
--

DROP TABLE IF EXISTS `tmpestadisticausuario`;
CREATE TABLE `tmpestadisticausuario` (
  `fecha` date NOT NULL default '0000-00-00',
  `usuario` varchar(25) NOT NULL default '',
  `hora_solicitud` varchar(10) NOT NULL default '',
  `hora_Atencion` varchar(10) NOT NULL default '',
  `tiempo_Espera` varchar(10) NOT NULL default '',
  `hora_finAtencion` varchar(10) NOT NULL default '',
  `tiempo_Atencion` varchar(10) NOT NULL default ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `safi`.`tmpestadisticausuario`
--

/*!40000 ALTER TABLE `tmpestadisticausuario` DISABLE KEYS */;
/*!40000 ALTER TABLE `tmpestadisticausuario` ENABLE KEYS */;


--
-- Table structure for table `safi`.`tmpgraficos`
--

DROP TABLE IF EXISTS `tmpgraficos`;
CREATE TABLE `tmpgraficos` (
  `fecha_Desde` date NOT NULL default '0000-00-00',
  `fecha_Hasta` date NOT NULL default '0000-00-00',
  `codigo_Usuario` varchar(25) NOT NULL default '',
  `estado_Ticket` varchar(25) NOT NULL default '',
  `servicio_Ticket` varchar(25) NOT NULL default '',
  `cantidad_Ticket` int(10) unsigned NOT NULL default '0',
  `fecha_Ticket` date NOT NULL default '0000-00-00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `safi`.`tmpgraficos`
--

/*!40000 ALTER TABLE `tmpgraficos` DISABLE KEYS */;
INSERT INTO `tmpgraficos` (`fecha_Desde`,`fecha_Hasta`,`codigo_Usuario`,`estado_Ticket`,`servicio_Ticket`,`cantidad_Ticket`,`fecha_Ticket`) VALUES 
 ('2009-10-15','2009-10-15','','Atendido','',23,'2009-10-15'),
 ('2009-10-15','2009-10-15','','Derivado','',3,'2009-10-15');
/*!40000 ALTER TABLE `tmpgraficos` ENABLE KEYS */;


--
-- Table structure for table `safi`.`tmpreporteresumen`
--

DROP TABLE IF EXISTS `tmpreporteresumen`;
CREATE TABLE `tmpreporteresumen` (
  `idServicio` tinyint(4) default NULL,
  `fecha` date default NULL,
  `servicioDescripcion` varchar(45) default NULL,
  `estado_Actual` varchar(40) default NULL,
  `total` int(11) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `safi`.`tmpreporteresumen`
--

/*!40000 ALTER TABLE `tmpreporteresumen` DISABLE KEYS */;
INSERT INTO `tmpreporteresumen` (`idServicio`,`fecha`,`servicioDescripcion`,`estado_Actual`,`total`) VALUES 
 (1,'2009-10-15','CAJA','0',406),
 (1,'2009-10-15','CAJA','2',3),
 (1,'2009-10-15','CAJA','3',8),
 (2,'2009-10-15','PLATAFORMA','0',60),
 (2,'2009-10-15','PLATAFORMA','1',2),
 (2,'2009-10-15','PLATAFORMA','2',29),
 (2,'2009-10-15','PLATAFORMA','3',22),
 (3,'2009-10-15','RENTA DIGNIDAD','0',28),
 (3,'2009-10-15','RENTA DIGNIDAD','1',3),
 (1,'2009-10-16','CAJA','0',353),
 (1,'2009-10-16','CAJA','2',1),
 (1,'2009-10-16','CAJA','3',8),
 (2,'2009-10-16','PLATAFORMA','0',42),
 (2,'2009-10-16','PLATAFORMA','2',22),
 (2,'2009-10-16','PLATAFORMA','3',11),
 (3,'2009-10-16','RENTA DIGNIDAD','0',13);
/*!40000 ALTER TABLE `tmpreporteresumen` ENABLE KEYS */;


--
-- Table structure for table `safi`.`tmpresumenoperador`
--

DROP TABLE IF EXISTS `tmpresumenoperador`;
CREATE TABLE `tmpresumenoperador` (
  `fecha` varchar(10) NOT NULL default '',
  `usuario_Codigo` varchar(20) NOT NULL default '',
  `servicio_Descripcion` varchar(20) NOT NULL default '',
  `estado_Descripcion` varchar(20) NOT NULL default '',
  `total_Atenciones` int(10) unsigned NOT NULL default '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `safi`.`tmpresumenoperador`
--

/*!40000 ALTER TABLE `tmpresumenoperador` DISABLE KEYS */;
INSERT INTO `tmpresumenoperador` (`fecha`,`usuario_Codigo`,`servicio_Descripcion`,`estado_Descripcion`,`total_Atenciones`) VALUES 
 ('2009-10-20','CRM','Atendido','CAJA',46),
 ('2009-10-20','GHF','Abandonado','CAJA',1),
 ('2009-10-20','GHF','Atendido','CAJA',28),
 ('2009-10-20','LRM','Abandonado','PLATAFORMA',1),
 ('2009-10-20','LRM','Atendido','PLATAFORMA',3),
 ('2009-10-20','LSA','Abandonado','PLATAFORMA',5),
 ('2009-10-20','LSA','Atendido','PLATAFORMA',6),
 ('2009-10-20','LSA','Derivado','PLATAFORMA',9),
 ('2009-10-20','MTA','Atendido','CAJA',28),
 ('2009-10-20','OSN','Atendido','CAJA',55),
 ('2009-10-20','PHL','Atendido','PLATAFORMA',16),
 ('2009-10-20','PHL','Derivado','PLATAFORMA',8),
 ('2009-10-20','RS2','Atendido','RENTA DIGNIDAD',57),
 ('2009-10-20','VGF','Abandonado','PLATAFORMA',7),
 ('2009-10-20','VGF','Atendido','PLATAFORMA',4),
 ('2009-10-20','VGF','Derivado','PLATAFORMA',7);
/*!40000 ALTER TABLE `tmpresumenoperador` ENABLE KEYS */;


--
-- Table structure for table `safi`.`usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
CREATE TABLE `usuarios` (
  `id_Tabla` int(10) unsigned NOT NULL auto_increment,
  `usuario_codigo` varchar(5) NOT NULL default '',
  `usuario_nombre` varchar(45) default '',
  `usuario_password` varchar(45) default '',
  `usuario_fecha` datetime default '0000-00-00 00:00:00',
  `usuario_area` varchar(45) default '',
  `usuario_estado` varchar(45) default '',
  PRIMARY KEY  (`id_Tabla`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `safi`.`usuarios`
--

/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` (`id_Tabla`,`usuario_codigo`,`usuario_nombre`,`usuario_password`,`usuario_fecha`,`usuario_area`,`usuario_estado`) VALUES 
 (10,'PERCY','PERCY RODRIGUEZ','PERCY','2010-07-01 00:00:00','2','A'),
 (11,'CAJA1','CAJA DE PRUEBA 1','CAJA','0000-00-00 00:00:00','2','A'),
 (12,'CAJA2','CAJA DE PRUEBA 2','CAJA','0000-00-00 00:00:00','2','A');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
