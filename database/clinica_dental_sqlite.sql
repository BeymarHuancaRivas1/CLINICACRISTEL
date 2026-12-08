-- Base de datos del Sistema de Gestión Clínica Odontológica (SQLite) · 22 tablas
-- Uso: sqlite3 clinica.db < clinica_dental_sqlite.sql
BEGIN TRANSACTION;
CREATE TABLE actividad (
	id INTEGER NOT NULL, 
	usuario_id INTEGER, 
	mensaje VARCHAR(255) NOT NULL, 
	modulo VARCHAR(40), 
	fecha DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(usuario_id) REFERENCES usuarios (id)
);
INSERT INTO "actividad" VALUES(1,2,'Registró una historia clínica para Ana Flores','historias','2026-12-08 08:30:36.208353');
INSERT INTO "actividad" VALUES(2,1,'Nueva cita agendada para Pablo Lima','agenda','2026-12-08 08:07:36.208374');
INSERT INTO "actividad" VALUES(3,3,'Ana Flores inició sesión','acceso','2026-12-08 05:42:36.208383');
CREATE TABLE citas (
	id INTEGER NOT NULL, 
	paciente_id INTEGER NOT NULL, 
	fecha DATE NOT NULL, 
	hora VARCHAR(5) NOT NULL, 
	duracion INTEGER, 
	motivo VARCHAR(200), 
	area VARCHAR(60), 
	estado VARCHAR(20), 
	notas TEXT, 
	solicitada_por_paciente BOOLEAN, 
	creado DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(paciente_id) REFERENCES pacientes (id)
);
INSERT INTO "citas" VALUES(1,1,'2026-12-07','09:00',30,'Limpieza','Periodoncia','confirmada',NULL,0,'2026-12-08 08:42:36.210363');
INSERT INTO "citas" VALUES(2,2,'2026-12-08','10:30',30,'Control','Operatoria','espera',NULL,0,'2026-12-08 08:42:36.210366');
INSERT INTO "citas" VALUES(3,3,'2026-12-09','11:30',30,'Periodoncia','Periodoncia','confirmada',NULL,0,'2026-12-08 08:42:36.210366');
INSERT INTO "citas" VALUES(4,4,'2026-12-10','14:00',30,'Evaluación','Historia Clínica','pendiente',NULL,0,'2026-12-08 08:42:36.210367');
INSERT INTO "citas" VALUES(5,5,'2026-12-11','15:30',30,'Control','Endodoncia','confirmada',NULL,0,'2026-12-08 08:42:36.210367');
INSERT INTO "citas" VALUES(6,6,'2026-12-08','16:00',30,'Revisión','Operatoria','pendiente',NULL,0,'2026-12-08 08:42:36.210368');
INSERT INTO "citas" VALUES(7,3,'2026-12-08','09:30',30,'Control de encías','Periodoncia','confirmada',NULL,0,'2026-12-08 08:42:36.210368');
INSERT INTO "citas" VALUES(8,6,'2026-12-08','11:00',30,'Evaluación inicial','Historia Clínica','pendiente',NULL,1,'2026-12-08 08:42:36.210541');
INSERT INTO "citas" VALUES(9,1,'2026-12-03','10:00',30,'Consulta','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.210648');
INSERT INTO "citas" VALUES(10,2,'2026-11-29','10:00',30,'Consulta','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.210649');
INSERT INTO "citas" VALUES(11,3,'2026-11-25','10:00',30,'Consulta','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.210649');
INSERT INTO "citas" VALUES(12,4,'2026-11-21','10:00',30,'Consulta','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.210650');
INSERT INTO "citas" VALUES(13,5,'2026-11-17','10:00',30,'Consulta','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.210650');
INSERT INTO "citas" VALUES(14,6,'2026-11-13','10:00',30,'Consulta','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.210650');
INSERT INTO "citas" VALUES(15,1,'2026-12-17','09:00',30,'Control y limpieza dental','Periodoncia','confirmada',NULL,0,'2026-12-08 08:42:36.210651');
INSERT INTO "citas" VALUES(16,7,'2026-07-11','08:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.222502');
INSERT INTO "citas" VALUES(17,7,'2026-07-18','10:00',30,'Limpieza dental','Periodoncia','atendida',NULL,0,'2026-12-08 08:42:36.222505');
INSERT INTO "citas" VALUES(18,7,'2026-12-09','11:00',30,'Control','Periodoncia','confirmada',NULL,0,'2026-12-08 08:42:36.222642');
INSERT INTO "citas" VALUES(19,8,'2026-07-15','09:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.222768');
INSERT INTO "citas" VALUES(20,8,'2026-07-23','10:30',30,'Dolor al comer dulce','Operatoria','atendida',NULL,0,'2026-12-08 08:42:36.222769');
INSERT INTO "citas" VALUES(21,8,'2026-12-11','11:30',30,'Control','Operatoria','pendiente',NULL,1,'2026-12-08 08:42:36.222850');
INSERT INTO "citas" VALUES(22,9,'2026-07-19','09:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.222924');
INSERT INTO "citas" VALUES(23,9,'2026-07-28','11:00',30,'Dolor espontáneo intenso','Endodoncia','atendida',NULL,0,'2026-12-08 08:42:36.222924');
INSERT INTO "citas" VALUES(24,10,'2026-07-23','10:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.222925');
INSERT INTO "citas" VALUES(25,10,'2026-08-02','11:30',30,'Molestia en muela del juicio','Cirugía','atendida',NULL,0,'2026-12-08 08:42:36.222925');
INSERT INTO "citas" VALUES(26,10,'2026-12-15','14:30',30,'Control','Cirugía','pendiente',NULL,0,'2026-12-08 08:42:36.223010');
INSERT INTO "citas" VALUES(27,11,'2026-07-27','10:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.223070');
INSERT INTO "citas" VALUES(28,11,'2026-08-07','14:00',30,'Limpieza dental','Periodoncia','atendida',NULL,0,'2026-12-08 08:42:36.223071');
INSERT INTO "citas" VALUES(29,11,'2026-12-17','15:00',30,'Control','Periodoncia','confirmada',NULL,0,'2026-12-08 08:42:36.223137');
INSERT INTO "citas" VALUES(30,12,'2026-07-31','11:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.223201');
INSERT INTO "citas" VALUES(31,12,'2026-08-07','14:30',30,'Diente fracturado','Prótesis Fija','atendida',NULL,0,'2026-12-08 08:42:36.223202');
INSERT INTO "citas" VALUES(32,13,'2026-08-04','11:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.223202');
INSERT INTO "citas" VALUES(33,13,'2026-08-12','15:00',30,'Control del niño','Odontopediatría','atendida',NULL,0,'2026-12-08 08:42:36.223203');
INSERT INTO "citas" VALUES(34,13,'2026-12-21','16:00',30,'Control','Odontopediatría','confirmada',NULL,0,'2026-12-08 08:42:36.223342');
INSERT INTO "citas" VALUES(35,14,'2026-08-08','14:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.223403');
INSERT INTO "citas" VALUES(36,14,'2026-08-17','15:30',30,'Control del niño','Odontopediatría','atendida',NULL,0,'2026-12-08 08:42:36.223404');
INSERT INTO "citas" VALUES(37,14,'2026-12-23','16:30',30,'Control','Odontopediatría','pendiente',NULL,0,'2026-12-08 08:42:36.223464');
INSERT INTO "citas" VALUES(38,15,'2026-08-12','14:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.223527');
INSERT INTO "citas" VALUES(39,15,'2026-08-22','16:00',30,'Mancha en diente','Operatoria','atendida',NULL,0,'2026-12-08 08:42:36.223528');
INSERT INTO "citas" VALUES(40,16,'2026-08-16','15:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.223528');
INSERT INTO "citas" VALUES(41,16,'2026-08-27','16:30',30,'Sangrado de encías','Periodoncia','atendida',NULL,0,'2026-12-08 08:42:36.223529');
INSERT INTO "citas" VALUES(42,16,'2026-12-28','09:00',30,'Control','Periodoncia','pendiente',NULL,1,'2026-12-08 08:42:36.223603');
INSERT INTO "citas" VALUES(43,17,'2026-08-20','15:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.223654');
INSERT INTO "citas" VALUES(44,17,'2026-08-27','08:30',30,'Limpieza dental','Periodoncia','atendida',NULL,0,'2026-12-08 08:42:36.223655');
INSERT INTO "citas" VALUES(45,17,'2026-12-09','09:30',30,'Control','Periodoncia','confirmada',NULL,0,'2026-12-08 08:42:36.223750');
INSERT INTO "citas" VALUES(46,18,'2026-08-24','16:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.223810');
INSERT INTO "citas" VALUES(47,18,'2026-09-01','09:00',30,'Dolor al comer dulce','Operatoria','atendida',NULL,0,'2026-12-08 08:42:36.223811');
INSERT INTO "citas" VALUES(48,19,'2026-08-28','16:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.223811');
INSERT INTO "citas" VALUES(49,19,'2026-09-06','09:30',30,'Dolor espontáneo intenso','Endodoncia','atendida',NULL,0,'2026-12-08 08:42:36.223812');
INSERT INTO "citas" VALUES(50,19,'2026-12-14','10:30',30,'Control','Endodoncia','confirmada',NULL,0,'2026-12-08 08:42:36.223890');
INSERT INTO "citas" VALUES(51,20,'2026-09-01','08:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.223940');
INSERT INTO "citas" VALUES(52,20,'2026-09-11','10:00',30,'Molestia en muela del juicio','Cirugía','atendida',NULL,0,'2026-12-08 08:42:36.223940');
INSERT INTO "citas" VALUES(53,20,'2026-12-15','11:00',30,'Control','Cirugía','pendiente',NULL,1,'2026-12-08 08:42:36.223995');
INSERT INTO "citas" VALUES(54,21,'2026-09-05','09:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.224051');
INSERT INTO "citas" VALUES(55,21,'2026-09-16','10:30',30,'Limpieza dental','Periodoncia','atendida',NULL,0,'2026-12-08 08:42:36.224052');
INSERT INTO "citas" VALUES(56,22,'2026-09-09','09:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.224052');
INSERT INTO "citas" VALUES(57,22,'2026-09-16','11:00',30,'Control del niño','Odontopediatría','atendida',NULL,0,'2026-12-08 08:42:36.224053');
INSERT INTO "citas" VALUES(58,22,'2026-12-19','14:00',30,'Control','Odontopediatría','pendiente',NULL,0,'2026-12-08 08:42:36.224121');
INSERT INTO "citas" VALUES(59,23,'2026-09-13','10:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.224170');
INSERT INTO "citas" VALUES(60,23,'2026-09-21','11:30',30,'Faltan piezas','Prótesis Removible','atendida',NULL,0,'2026-12-08 08:42:36.224171');
INSERT INTO "citas" VALUES(61,23,'2026-12-21','14:30',30,'Control','Prótesis Removible','confirmada',NULL,0,'2026-12-08 08:42:36.224227');
INSERT INTO "citas" VALUES(62,24,'2026-09-17','10:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.224284');
INSERT INTO "citas" VALUES(63,24,'2026-09-26','14:00',30,'Dientes apiñados','Ortodoncia','atendida',NULL,0,'2026-12-08 08:42:36.224285');
INSERT INTO "citas" VALUES(64,25,'2026-09-21','11:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.224285');
INSERT INTO "citas" VALUES(65,25,'2026-10-01','14:30',30,'Mancha en diente','Operatoria','atendida',NULL,0,'2026-12-08 08:42:36.224285');
INSERT INTO "citas" VALUES(66,25,'2026-12-25','15:30',30,'Control','Operatoria','confirmada',NULL,0,'2026-12-08 08:42:36.224355');
INSERT INTO "citas" VALUES(67,26,'2026-09-25','11:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.224402');
INSERT INTO "citas" VALUES(68,26,'2026-10-06','15:00',30,'Sangrado de encías','Periodoncia','atendida',NULL,0,'2026-12-08 08:42:36.224403');
INSERT INTO "citas" VALUES(69,26,'2026-12-28','16:00',30,'Control','Periodoncia','pendiente',NULL,0,'2026-12-08 08:42:36.224457');
INSERT INTO "citas" VALUES(70,27,'2026-09-29','14:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.224512');
INSERT INTO "citas" VALUES(71,27,'2026-10-06','15:30',30,'Limpieza dental','Periodoncia','atendida',NULL,0,'2026-12-08 08:42:36.224513');
INSERT INTO "citas" VALUES(72,28,'2026-10-03','14:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.224513');
INSERT INTO "citas" VALUES(73,28,'2026-10-11','16:00',30,'Dolor al comer dulce','Operatoria','atendida',NULL,0,'2026-12-08 08:42:36.224514');
INSERT INTO "citas" VALUES(74,28,'2026-12-11','08:30',30,'Control','Operatoria','pendiente',NULL,1,'2026-12-08 08:42:36.224584');
INSERT INTO "citas" VALUES(75,29,'2026-10-07','15:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.224631');
INSERT INTO "citas" VALUES(76,29,'2026-10-16','16:30',30,'Dolor espontáneo intenso','Endodoncia','atendida',NULL,0,'2026-12-08 08:42:36.224632');
INSERT INTO "citas" VALUES(77,29,'2026-12-14','09:00',30,'Control','Endodoncia','confirmada',NULL,0,'2026-12-08 08:42:36.224709');
INSERT INTO "citas" VALUES(78,30,'2026-10-11','15:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.224770');
INSERT INTO "citas" VALUES(79,30,'2026-10-21','08:30',30,'Molestia en muela del juicio','Cirugía','atendida',NULL,0,'2026-12-08 08:42:36.224771');
INSERT INTO "citas" VALUES(80,31,'2026-10-15','16:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.224772');
INSERT INTO "citas" VALUES(81,31,'2026-10-26','09:00',30,'Limpieza dental','Periodoncia','atendida',NULL,0,'2026-12-08 08:42:36.224772');
INSERT INTO "citas" VALUES(82,31,'2026-12-17','10:00',30,'Control','Periodoncia','confirmada',NULL,0,'2026-12-08 08:42:36.224843');
INSERT INTO "citas" VALUES(83,32,'2026-10-19','16:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.224893');
INSERT INTO "citas" VALUES(84,32,'2026-10-26','09:30',30,'Diente fracturado','Prótesis Fija','atendida',NULL,0,'2026-12-08 08:42:36.224893');
INSERT INTO "citas" VALUES(85,32,'2026-12-19','10:30',30,'Control','Prótesis Fija','pendiente',NULL,1,'2026-12-08 08:42:36.224953');
INSERT INTO "citas" VALUES(86,33,'2026-10-23','08:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.225009');
INSERT INTO "citas" VALUES(87,33,'2026-10-31','10:00',30,'Faltan piezas','Prótesis Removible','atendida',NULL,0,'2026-12-08 08:42:36.225010');
INSERT INTO "citas" VALUES(88,34,'2026-10-27','09:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.225011');
INSERT INTO "citas" VALUES(89,34,'2026-11-05','10:30',30,'Dientes apiñados','Ortodoncia','atendida',NULL,0,'2026-12-08 08:42:36.225011');
INSERT INTO "citas" VALUES(90,34,'2026-12-23','11:30',30,'Control','Ortodoncia','pendiente',NULL,0,'2026-12-08 08:42:36.225084');
INSERT INTO "citas" VALUES(91,35,'2026-10-31','09:30',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.225134');
INSERT INTO "citas" VALUES(92,35,'2026-11-10','11:00',30,'Mancha en diente','Operatoria','atendida',NULL,0,'2026-12-08 08:42:36.225135');
INSERT INTO "citas" VALUES(93,35,'2026-12-25','14:00',30,'Control','Operatoria','confirmada',NULL,0,'2026-12-08 08:42:36.225189');
INSERT INTO "citas" VALUES(94,36,'2026-11-04','10:00',30,'Evaluación inicial','Historia Clínica','atendida',NULL,0,'2026-12-08 08:42:36.225235');
INSERT INTO "citas" VALUES(95,36,'2026-11-15','11:30',30,'Sangrado de encías','Periodoncia','atendida',NULL,0,'2026-12-08 08:42:36.225235');
CREATE TABLE configuracion (
	clave VARCHAR(60) NOT NULL, 
	valor VARCHAR(500), 
	PRIMARY KEY (clave)
);
CREATE TABLE consentimientos (
	id INTEGER NOT NULL, 
	numero VARCHAR(20), 
	paciente_id INTEGER NOT NULL, 
	tratamiento_id INTEGER, 
	fecha DATE, 
	procedimiento VARCHAR(200) NOT NULL, 
	descripcion TEXT, 
	riesgos TEXT, 
	alternativas TEXT, 
	responsable VARCHAR(120), 
	responsable_ci VARCHAR(30), 
	parentesco VARCHAR(40), 
	aceptado BOOLEAN, 
	firmado BOOLEAN, 
	creado DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(paciente_id) REFERENCES pacientes (id), 
	FOREIGN KEY(tratamiento_id) REFERENCES tratamientos (id)
);
INSERT INTO "consentimientos" VALUES(1,'201',10,8,'2026-11-17','Exodoncia','Extracción de la pieza dental indicada bajo anestesia local.','Dolor e inflamación postoperatoria, sangrado, infección del alvéolo (alveolitis), parestesia temporal o permanente del labio o lengua, fractura de raíces o de tabla ósea, comunicación bucosinusal en piezas superiores.','Mantener la pieza con controles; tratamiento de conducto si es restaurable.',NULL,NULL,NULL,1,1,'2026-12-08 08:42:36.248659');
INSERT INTO "consentimientos" VALUES(2,'202',1,3,'2026-11-17','Tratamiento de conducto','Eliminación del tejido pulpar, limpieza, conformación y obturación de los conductos radiculares.','Dolor postoperatorio, fractura de instrumentos dentro del conducto, perforaciones, fractura de la pieza, necesidad de retratamiento o cirugía apical.','Extracción de la pieza dental.',NULL,NULL,NULL,1,1,'2026-12-08 08:42:36.249537');
CREATE TABLE dias_no_laborables (
	id INTEGER NOT NULL, 
	fecha DATE NOT NULL, 
	motivo VARCHAR(150), 
	PRIMARY KEY (id), 
	UNIQUE (fecha)
);
INSERT INTO "dias_no_laborables" VALUES(1,'2026-12-25','Navidad');
INSERT INTO "dias_no_laborables" VALUES(2,'2027-01-01','Año Nuevo');
INSERT INTO "dias_no_laborables" VALUES(3,'2027-01-22','Día del Estado Plurinacional');
INSERT INTO "dias_no_laborables" VALUES(4,'2027-05-01','Día del Trabajo');
INSERT INTO "dias_no_laborables" VALUES(5,'2027-06-21','Año Nuevo Andino Amazónico');
INSERT INTO "dias_no_laborables" VALUES(6,'2027-08-06','Día de la Independencia');
CREATE TABLE evoluciones (
	id INTEGER NOT NULL, 
	paciente_id INTEGER NOT NULL, 
	fecha DATE, 
	pieza VARCHAR(20), 
	procedimiento VARCHAR(150) NOT NULL, 
	descripcion TEXT, 
	indicaciones TEXT, 
	creado DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(paciente_id) REFERENCES pacientes (id)
);
INSERT INTO "evoluciones" VALUES(1,1,'2026-12-03','—','Evaluación inicial','Se completa historia clínica y odontograma.','Uso de hilo dental diario.','2026-12-08 08:42:36.210911');
INSERT INTO "evoluciones" VALUES(2,1,'2026-10-09','36','Control endodoncia','Pieza asintomática, sin signos de reinfección.',NULL,'2026-12-08 08:42:36.210913');
INSERT INTO "evoluciones" VALUES(3,7,'2026-07-11','—','Evaluación inicial','Motivo de consulta: limpieza dental. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225549');
INSERT INTO "evoluciones" VALUES(4,8,'2026-07-15','—','Evaluación inicial','Motivo de consulta: dolor al comer dulce. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225550');
INSERT INTO "evoluciones" VALUES(5,9,'2026-07-19','—','Evaluación inicial','Motivo de consulta: dolor espontáneo intenso. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225550');
INSERT INTO "evoluciones" VALUES(6,10,'2026-07-23','—','Evaluación inicial','Motivo de consulta: molestia en muela del juicio. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225550');
INSERT INTO "evoluciones" VALUES(7,11,'2026-07-27','—','Evaluación inicial','Motivo de consulta: limpieza dental. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225551');
INSERT INTO "evoluciones" VALUES(8,12,'2026-07-31','—','Evaluación inicial','Motivo de consulta: diente fracturado. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225551');
INSERT INTO "evoluciones" VALUES(9,13,'2026-08-04','—','Evaluación inicial','Motivo de consulta: control del niño. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225551');
INSERT INTO "evoluciones" VALUES(10,14,'2026-08-08','—','Evaluación inicial','Motivo de consulta: control del niño. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225552');
INSERT INTO "evoluciones" VALUES(11,15,'2026-08-12','—','Evaluación inicial','Motivo de consulta: mancha en diente. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225552');
INSERT INTO "evoluciones" VALUES(12,16,'2026-08-16','—','Evaluación inicial','Motivo de consulta: sangrado de encías. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225552');
INSERT INTO "evoluciones" VALUES(13,17,'2026-08-20','—','Evaluación inicial','Motivo de consulta: limpieza dental. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225552');
INSERT INTO "evoluciones" VALUES(14,18,'2026-08-24','—','Evaluación inicial','Motivo de consulta: dolor al comer dulce. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225553');
INSERT INTO "evoluciones" VALUES(15,19,'2026-08-28','—','Evaluación inicial','Motivo de consulta: dolor espontáneo intenso. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225553');
INSERT INTO "evoluciones" VALUES(16,20,'2026-09-01','—','Evaluación inicial','Motivo de consulta: molestia en muela del juicio. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225553');
INSERT INTO "evoluciones" VALUES(17,21,'2026-09-05','—','Evaluación inicial','Motivo de consulta: limpieza dental. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225553');
INSERT INTO "evoluciones" VALUES(18,22,'2026-09-09','—','Evaluación inicial','Motivo de consulta: control del niño. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225554');
INSERT INTO "evoluciones" VALUES(19,23,'2026-09-13','—','Evaluación inicial','Motivo de consulta: faltan piezas. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225554');
INSERT INTO "evoluciones" VALUES(20,24,'2026-09-17','—','Evaluación inicial','Motivo de consulta: dientes apiñados. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225554');
INSERT INTO "evoluciones" VALUES(21,25,'2026-09-21','—','Evaluación inicial','Motivo de consulta: mancha en diente. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225554');
INSERT INTO "evoluciones" VALUES(22,26,'2026-09-25','—','Evaluación inicial','Motivo de consulta: sangrado de encías. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225555');
INSERT INTO "evoluciones" VALUES(23,27,'2026-09-29','—','Evaluación inicial','Motivo de consulta: limpieza dental. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225555');
INSERT INTO "evoluciones" VALUES(24,28,'2026-10-03','—','Evaluación inicial','Motivo de consulta: dolor al comer dulce. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225555');
INSERT INTO "evoluciones" VALUES(25,29,'2026-10-07','—','Evaluación inicial','Motivo de consulta: dolor espontáneo intenso. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225555');
INSERT INTO "evoluciones" VALUES(26,30,'2026-10-11','—','Evaluación inicial','Motivo de consulta: molestia en muela del juicio. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225556');
INSERT INTO "evoluciones" VALUES(27,31,'2026-10-15','—','Evaluación inicial','Motivo de consulta: limpieza dental. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225556');
INSERT INTO "evoluciones" VALUES(28,32,'2026-10-19','—','Evaluación inicial','Motivo de consulta: diente fracturado. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225556');
INSERT INTO "evoluciones" VALUES(29,33,'2026-10-23','—','Evaluación inicial','Motivo de consulta: faltan piezas. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225556');
INSERT INTO "evoluciones" VALUES(30,34,'2026-10-27','—','Evaluación inicial','Motivo de consulta: dientes apiñados. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225557');
INSERT INTO "evoluciones" VALUES(31,35,'2026-10-31','—','Evaluación inicial','Motivo de consulta: mancha en diente. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225557');
INSERT INTO "evoluciones" VALUES(32,36,'2026-11-04','—','Evaluación inicial','Motivo de consulta: sangrado de encías. Se registra odontograma y plan de tratamiento.','Cepillado 3 veces al día y uso de hilo dental.','2026-12-08 08:42:36.225557');
CREATE TABLE fichas_admision (
	id INTEGER NOT NULL, 
	numero VARCHAR(20), 
	paciente_id INTEGER NOT NULL, 
	fecha DATE, 
	operador VARCHAR(120), 
	docente VARCHAR(120), 
	datos JSON, 
	odontograma JSON, 
	creado DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(paciente_id) REFERENCES pacientes (id)
);
INSERT INTO "fichas_admision" VALUES(1,'6323',6,'2026-11-13',NULL,'Dr. Andrés Mamani','{"motivo": "Quiero que me limpien los dientes", "enfermedad_actual": "Paciente refiere no presentar odontalgia. Frecuencia de cepillado 1 vez al d\u00eda.", "estado_fisico": "Bueno", "peso": "78", "temperatura": "36.5", "pulso": "74", "presion": "97/55", "fr": "18", "asimetria": "NO", "cambio_color": "NO", "abultamiento": "NO", "ganglios": "No palpables", "atm_ruidos": "SI", "atm_tipo": "Unilaterales", "atm_obs": "Chasquidos", "mucosa_bucal": "Sin alteraciones aparentes", "mucosa_gingival": "Con alteraciones", "calculos": "NO", "diagnostico": "Patolog\u00eda periodontal", "area_derivada": ["Periodoncia"]}','{}','2026-12-08 08:42:36.211102');
CREATE TABLE gastos (
	id INTEGER NOT NULL, 
	fecha DATE, 
	categoria VARCHAR(60), 
	descripcion VARCHAR(200) NOT NULL, 
	monto FLOAT NOT NULL, 
	comprobante VARCHAR(40), 
	proveedor_id INTEGER, 
	usuario_id INTEGER, 
	creado DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(proveedor_id) REFERENCES proveedores (id), 
	FOREIGN KEY(usuario_id) REFERENCES usuarios (id)
);
INSERT INTO "gastos" VALUES(1,'2026-12-05','Alquiler','Alquiler del consultorio',1080.0,'F-20261201',NULL,1,'2026-12-08 08:42:36.243503');
INSERT INTO "gastos" VALUES(2,'2026-11-05','Alquiler','Alquiler del consultorio',1200.0,'F-20261101',NULL,1,'2026-12-08 08:42:36.243506');
INSERT INTO "gastos" VALUES(3,'2026-11-09','Servicios básicos','Energía eléctrica y agua',234.0,'F-20261102',NULL,1,'2026-12-08 08:42:36.243506');
INSERT INTO "gastos" VALUES(4,'2026-11-13','Servicios básicos','Internet y telefonía',157.5,'F-20261103',NULL,1,'2026-12-08 08:42:36.243507');
INSERT INTO "gastos" VALUES(5,'2026-11-17','Insumos','Compra de materiales dentales',456.0,'F-20261104',1,1,'2026-12-08 08:42:36.243507');
INSERT INTO "gastos" VALUES(6,'2026-11-21','Laboratorio dental','Trabajos de laboratorio (coronas y prótesis)',495.0,'F-20261105',3,1,'2026-12-08 08:42:36.243507');
INSERT INTO "gastos" VALUES(7,'2026-10-05','Alquiler','Alquiler del consultorio',1320.0,'F-20261001',NULL,1,'2026-12-08 08:42:36.243508');
INSERT INTO "gastos" VALUES(8,'2026-10-09','Servicios básicos','Energía eléctrica y agua',260.0,'F-20261002',NULL,1,'2026-12-08 08:42:36.243508');
INSERT INTO "gastos" VALUES(9,'2026-10-13','Servicios básicos','Internet y telefonía',135.0,'F-20261003',NULL,1,'2026-12-08 08:42:36.243508');
INSERT INTO "gastos" VALUES(10,'2026-10-17','Insumos','Compra de materiales dentales',504.0,'F-20261004',1,1,'2026-12-08 08:42:36.243508');
INSERT INTO "gastos" VALUES(11,'2026-10-21','Laboratorio dental','Trabajos de laboratorio (coronas y prótesis)',427.5,'F-20261005',3,1,'2026-12-08 08:42:36.243509');
INSERT INTO "gastos" VALUES(12,'2026-09-05','Alquiler','Alquiler del consultorio',1140.0,'F-20260901',NULL,1,'2026-12-08 08:42:36.243509');
INSERT INTO "gastos" VALUES(13,'2026-09-09','Servicios básicos','Energía eléctrica y agua',286.0,'F-20260902',NULL,1,'2026-12-08 08:42:36.243509');
INSERT INTO "gastos" VALUES(14,'2026-09-13','Servicios básicos','Internet y telefonía',150.0,'F-20260903',NULL,1,'2026-12-08 08:42:36.243509');
INSERT INTO "gastos" VALUES(15,'2026-09-17','Insumos','Compra de materiales dentales',432.0,'F-20260904',1,1,'2026-12-08 08:42:36.243510');
INSERT INTO "gastos" VALUES(16,'2026-09-21','Laboratorio dental','Trabajos de laboratorio (coronas y prótesis)',472.5,'F-20260905',3,1,'2026-12-08 08:42:36.243510');
INSERT INTO "gastos" VALUES(17,'2026-08-05','Alquiler','Alquiler del consultorio',1260.0,'F-20260801',NULL,1,'2026-12-08 08:42:36.243510');
INSERT INTO "gastos" VALUES(18,'2026-08-09','Servicios básicos','Energía eléctrica y agua',247.0,'F-20260802',NULL,1,'2026-12-08 08:42:36.243510');
INSERT INTO "gastos" VALUES(19,'2026-08-13','Servicios básicos','Internet y telefonía',165.0,'F-20260803',NULL,1,'2026-12-08 08:42:36.243511');
INSERT INTO "gastos" VALUES(20,'2026-08-17','Insumos','Compra de materiales dentales',480.0,'F-20260804',1,1,'2026-12-08 08:42:36.243511');
INSERT INTO "gastos" VALUES(21,'2026-08-21','Laboratorio dental','Trabajos de laboratorio (coronas y prótesis)',405.0,'F-20260805',3,1,'2026-12-08 08:42:36.243511');
INSERT INTO "gastos" VALUES(22,'2026-07-05','Alquiler','Alquiler del consultorio',1080.0,'F-20260701',NULL,1,'2026-12-08 08:42:36.243511');
INSERT INTO "gastos" VALUES(23,'2026-07-09','Servicios básicos','Energía eléctrica y agua',273.0,'F-20260702',NULL,1,'2026-12-08 08:42:36.243512');
INSERT INTO "gastos" VALUES(24,'2026-07-13','Servicios básicos','Internet y telefonía',142.5,'F-20260703',NULL,1,'2026-12-08 08:42:36.243512');
INSERT INTO "gastos" VALUES(25,'2026-07-17','Insumos','Compra de materiales dentales',528.0,'F-20260704',1,1,'2026-12-08 08:42:36.243512');
INSERT INTO "gastos" VALUES(26,'2026-07-21','Laboratorio dental','Trabajos de laboratorio (coronas y prótesis)',450.0,'F-20260705',3,1,'2026-12-08 08:42:36.243512');
CREATE TABLE historias (
	id INTEGER NOT NULL, 
	numero VARCHAR(20), 
	paciente_id INTEGER NOT NULL, 
	fecha DATE, 
	area VARCHAR(60), 
	operador VARCHAR(120), 
	docente VARCHAR(120), 
	datos JSON, 
	odontograma JSON, 
	creado DATETIME, 
	actualizado DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(paciente_id) REFERENCES pacientes (id)
);
INSERT INTO "historias" VALUES(1,'3139',1,'2026-12-03','Historia Clínica','Univ. J. Condori','Dr. Andrés Mamani','{"motivo": "Control y limpieza dental", "enfermedad_actual": "Paciente refiere sensibilidad al fr\u00edo en pieza 16 desde hace dos semanas. Cepillado 2 veces al d\u00eda.", "ap": {"0": {"sn": "NO", "obs": "", "fam": ""}, "2": {"sn": "NO", "obs": "", "fam": "Madre hipertensa"}}, "preguntas": {"1": {"sn": "NO", "obs": ""}}, "estado_salud": "Bueno", "estado_nutricional": "Normal", "hidratacion": "Normohidrataci\u00f3n", "peso": "58", "talla": "1.60", "temperatura": "36.5", "pulso": "72", "presion": "120/80", "fr": "18", "perfil": "Recto", "higiene": "Regular", "alergia_anestesia": "NO", "dieta": ["Balanceada"], "gl_0": "Permeable", "gl_1": "Permeable", "gl_2": "Permeable", "gl_3": "Permeable", "diagnostico": "Caries dental en pieza 16 (oclusal y mesial). Gingivitis leve asociada a placa.", "plan": "Profilaxis y destartraje. Restauraci\u00f3n con resina en pieza 16. Control en 6 meses.", "derivacion": ["Periodoncia", "Operatoria"]}','{"16": {"estado": "", "caras": {"O": "caries", "M": "caries"}, "obs": "Caries oclusal profunda"}, "26": {"estado": "", "caras": {"O": "obturado"}, "obs": ""}, "36": {"estado": "endodoncia", "caras": {"O": "obturado", "D": "obturado"}, "obs": "Tratamiento de conducto 2024"}, "46": {"estado": "corona", "caras": {}, "obs": ""}, "18": {"estado": "ausente", "caras": {}, "obs": ""}, "38": {"estado": "extraccion", "caras": {}, "obs": "Tercer molar semi-incluido"}, "14": {"estado": "", "caras": {"V": "sellante"}, "obs": ""}}','2026-12-08 08:42:36.211306','2026-12-08 08:42:36.211307');
CREATE TABLE insumos (
	id INTEGER NOT NULL, 
	codigo VARCHAR(20), 
	nombre VARCHAR(150) NOT NULL, 
	categoria VARCHAR(60), 
	unidad VARCHAR(30), 
	stock FLOAT, 
	stock_minimo FLOAT, 
	costo_unitario FLOAT, 
	vencimiento DATE, 
	proveedor_id INTEGER, 
	activo BOOLEAN, 
	creado DATETIME, 
	PRIMARY KEY (id), 
	UNIQUE (codigo), 
	FOREIGN KEY(proveedor_id) REFERENCES proveedores (id)
);
INSERT INTO "insumos" VALUES(1,'RES-A2','Resina compuesta A2 (jeringa 4 g)','Material de restauración','jeringa',8.0,4.0,95.0,'2028-01-12',1,1,'2026-12-08 08:42:36.235405');
INSERT INTO "insumos" VALUES(2,'RES-A3','Resina compuesta A3 (jeringa 4 g)','Material de restauración','jeringa',3.0,4.0,95.0,'2027-12-23',1,1,'2026-12-08 08:42:36.235408');
INSERT INTO "insumos" VALUES(3,'ADH-01','Adhesivo universal 5 ml','Material de restauración','frasco',2.0,1.0,320.0,'2027-10-04',1,1,'2026-12-08 08:42:36.235408');
INSERT INTO "insumos" VALUES(4,'ACI-37','Ácido grabador 37 %','Material de restauración','jeringa',6.0,3.0,35.0,'2027-06-26',2,1,'2026-12-08 08:42:36.235408');
INSERT INTO "insumos" VALUES(5,'ION-01','Ionómero de vidrio','Material de restauración','kit',2.0,1.0,260.0,'2027-01-22',2,1,'2026-12-08 08:42:36.235409');
INSERT INTO "insumos" VALUES(6,'LID-2','Lidocaína 2 % con epinefrina','Anestésicos','cartucho',120.0,50.0,4.5,'2027-01-27',2,1,'2026-12-08 08:42:36.235409');
INSERT INTO "insumos" VALUES(7,'MEP-3','Mepivacaína 3 % sin vasoconstrictor','Anestésicos','cartucho',30.0,20.0,6.0,'2027-08-05',2,1,'2026-12-08 08:42:36.235409');
INSERT INTO "insumos" VALUES(8,'AGU-27','Agujas dentales 27G','Descartables','unidad',90.0,50.0,1.2,'2028-11-07',4,1,'2026-12-08 08:42:36.235409');
INSERT INTO "insumos" VALUES(9,'GUA-M','Guantes de nitrilo talla M','Bioseguridad','caja',4.0,5.0,65.0,'2029-05-26',4,1,'2026-12-08 08:42:36.235410');
INSERT INTO "insumos" VALUES(10,'BAR-01','Barbijos tricapa','Bioseguridad','caja',10.0,4.0,30.0,'2029-05-26',4,1,'2026-12-08 08:42:36.235410');
INSERT INTO "insumos" VALUES(11,'EYE-01','Eyectores de saliva','Descartables','paquete',7.0,3.0,18.0,NULL,4,1,'2026-12-08 08:42:36.235410');
INSERT INTO "insumos" VALUES(12,'LIM-25','Limas K 25 mm (#15-40)','Endodoncia','caja',5.0,2.0,85.0,NULL,1,1,'2026-12-08 08:42:36.235411');
INSERT INTO "insumos" VALUES(13,'GUT-01','Conos de gutapercha surtidos','Endodoncia','caja',3.0,2.0,70.0,NULL,1,1,'2026-12-08 08:42:36.235411');
INSERT INTO "insumos" VALUES(14,'HIP-25','Hipoclorito de sodio 2,5 %','Endodoncia','frasco',1.0,2.0,25.0,'2027-05-07',2,1,'2026-12-08 08:42:36.235411');
INSERT INTO "insumos" VALUES(15,'PEL-RX','Películas radiográficas periapicales','Radiología','caja',2.0,1.0,210.0,'2026-12-28',1,1,'2026-12-08 08:42:36.235412');
CREATE TABLE medicamentos (
	id INTEGER NOT NULL, 
	nombre VARCHAR(120) NOT NULL, 
	presentacion VARCHAR(80), 
	concentracion VARCHAR(60), 
	grupo VARCHAR(80), 
	dosis_sugerida VARCHAR(150), 
	activo BOOLEAN, 
	PRIMARY KEY (id)
);
INSERT INTO "medicamentos" VALUES(1,'Ibuprofeno','Tabletas','400 mg','Antiinflamatorio (AINE)','1 tableta cada 8 horas por 3 días',1);
INSERT INTO "medicamentos" VALUES(2,'Ibuprofeno','Suspensión','100 mg/5 ml','Antiinflamatorio (AINE)','Según peso, cada 8 horas por 3 días',1);
INSERT INTO "medicamentos" VALUES(3,'Paracetamol','Tabletas','500 mg','Analgésico','1 tableta cada 6 horas por 3 días',1);
INSERT INTO "medicamentos" VALUES(4,'Ketorolaco','Tabletas','10 mg','Analgésico','1 tableta cada 8 horas por 2 días',1);
INSERT INTO "medicamentos" VALUES(5,'Diclofenaco sódico','Tabletas','50 mg','Antiinflamatorio (AINE)','1 tableta cada 8 horas por 3 días',1);
INSERT INTO "medicamentos" VALUES(6,'Amoxicilina','Cápsulas','500 mg','Antibiótico','1 cápsula cada 8 horas por 7 días',1);
INSERT INTO "medicamentos" VALUES(7,'Amoxicilina + ácido clavulánico','Tabletas','875/125 mg','Antibiótico','1 tableta cada 12 horas por 7 días',1);
INSERT INTO "medicamentos" VALUES(8,'Clindamicina','Cápsulas','300 mg','Antibiótico','1 cápsula cada 8 horas por 7 días',1);
INSERT INTO "medicamentos" VALUES(9,'Azitromicina','Tabletas','500 mg','Antibiótico','1 tableta cada 24 horas por 3 días',1);
INSERT INTO "medicamentos" VALUES(10,'Metronidazol','Tabletas','500 mg','Antibiótico','1 tableta cada 8 horas por 7 días',1);
INSERT INTO "medicamentos" VALUES(11,'Clorhexidina','Colutorio','0,12 %','Antiséptico bucal','15 ml cada 12 horas por 7 días',1);
INSERT INTO "medicamentos" VALUES(12,'Dexametasona','Tabletas','4 mg','Corticoide','1 tableta cada 24 horas por 3 días',1);
INSERT INTO "medicamentos" VALUES(13,'Nistatina','Suspensión','100 000 UI/ml','Antifúngico','5 ml cada 6 horas por 7 días',1);
INSERT INTO "medicamentos" VALUES(14,'Aciclovir','Crema','5 %','Antiviral','Aplicar cada 4 horas por 5 días',1);
CREATE TABLE movimientos_inventario (
	id INTEGER NOT NULL, 
	insumo_id INTEGER NOT NULL, 
	tipo VARCHAR(10) NOT NULL, 
	cantidad FLOAT NOT NULL, 
	stock_resultante FLOAT, 
	costo_unitario FLOAT, 
	motivo VARCHAR(200), 
	paciente_id INTEGER, 
	usuario_id INTEGER, 
	fecha DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(insumo_id) REFERENCES insumos (id), 
	FOREIGN KEY(paciente_id) REFERENCES pacientes (id), 
	FOREIGN KEY(usuario_id) REFERENCES usuarios (id)
);
INSERT INTO "movimientos_inventario" VALUES(1,1,'entrada',8.0,8.0,95.0,'Stock inicial',NULL,1,'2026-10-24 08:42:36.233315');
INSERT INTO "movimientos_inventario" VALUES(2,2,'entrada',5.0,5.0,95.0,'Stock inicial',NULL,1,'2026-10-24 08:42:36.233414');
INSERT INTO "movimientos_inventario" VALUES(3,2,'salida',2.0,3.0,NULL,'Uso en consulta',2,2,'2026-11-29 07:42:36.233447');
INSERT INTO "movimientos_inventario" VALUES(4,3,'entrada',6.0,6.0,320.0,'Stock inicial',NULL,1,'2026-10-24 08:42:36.233505');
INSERT INTO "movimientos_inventario" VALUES(5,3,'salida',4.0,2.0,NULL,'Uso en consulta',3,2,'2026-11-30 06:42:36.233535');
INSERT INTO "movimientos_inventario" VALUES(6,4,'entrada',12.0,12.0,35.0,'Stock inicial',NULL,1,'2026-10-24 08:42:36.233589');
INSERT INTO "movimientos_inventario" VALUES(7,4,'salida',6.0,6.0,NULL,'Uso en consulta',4,2,'2026-12-01 05:42:36.233617');
INSERT INTO "movimientos_inventario" VALUES(8,5,'entrada',2.0,2.0,260.0,'Stock inicial',NULL,1,'2026-10-24 08:42:36.233666');
INSERT INTO "movimientos_inventario" VALUES(9,6,'entrada',122.0,122.0,4.5,'Stock inicial',NULL,1,'2026-10-24 08:42:36.233773');
INSERT INTO "movimientos_inventario" VALUES(10,6,'salida',2.0,120.0,NULL,'Uso en consulta',6,2,'2026-12-03 03:42:36.233803');
INSERT INTO "movimientos_inventario" VALUES(11,7,'entrada',34.0,34.0,6.0,'Stock inicial',NULL,1,'2026-10-24 08:42:36.233852');
INSERT INTO "movimientos_inventario" VALUES(12,7,'salida',4.0,30.0,NULL,'Uso en consulta',1,2,'2026-12-04 02:42:36.233879');
INSERT INTO "movimientos_inventario" VALUES(13,8,'entrada',96.0,96.0,1.2,'Stock inicial',NULL,1,'2026-10-24 08:42:36.233932');
INSERT INTO "movimientos_inventario" VALUES(14,8,'salida',6.0,90.0,NULL,'Uso en consulta',2,2,'2026-11-28 01:42:36.233960');
INSERT INTO "movimientos_inventario" VALUES(15,9,'entrada',4.0,4.0,65.0,'Stock inicial',NULL,1,'2026-10-24 08:42:36.234012');
INSERT INTO "movimientos_inventario" VALUES(16,10,'entrada',12.0,12.0,30.0,'Stock inicial',NULL,1,'2026-10-24 08:42:36.234065');
INSERT INTO "movimientos_inventario" VALUES(17,10,'salida',2.0,10.0,NULL,'Uso en consulta',4,2,'2026-11-29 23:42:36.234091');
INSERT INTO "movimientos_inventario" VALUES(18,11,'entrada',11.0,11.0,18.0,'Stock inicial',NULL,1,'2026-10-24 08:42:36.234142');
INSERT INTO "movimientos_inventario" VALUES(19,11,'salida',4.0,7.0,NULL,'Uso en consulta',5,2,'2026-11-30 22:42:36.234169');
INSERT INTO "movimientos_inventario" VALUES(20,12,'entrada',11.0,11.0,85.0,'Stock inicial',NULL,1,'2026-10-24 08:42:36.234219');
INSERT INTO "movimientos_inventario" VALUES(21,12,'salida',6.0,5.0,NULL,'Uso en consulta',6,2,'2026-12-01 21:42:36.234245');
INSERT INTO "movimientos_inventario" VALUES(22,13,'entrada',3.0,3.0,70.0,'Stock inicial',NULL,1,'2026-10-24 08:42:36.234291');
INSERT INTO "movimientos_inventario" VALUES(23,14,'entrada',3.0,3.0,25.0,'Stock inicial',NULL,1,'2026-10-24 08:42:36.234341');
INSERT INTO "movimientos_inventario" VALUES(24,14,'salida',2.0,1.0,NULL,'Uso en consulta',2,2,'2026-12-03 19:42:36.234371');
INSERT INTO "movimientos_inventario" VALUES(25,15,'entrada',6.0,6.0,210.0,'Stock inicial',NULL,1,'2026-10-24 08:42:36.234420');
INSERT INTO "movimientos_inventario" VALUES(26,15,'salida',4.0,2.0,NULL,'Uso en consulta',3,2,'2026-11-27 18:42:36.234446');
CREATE TABLE notificaciones (
	id INTEGER NOT NULL, 
	usuario_id INTEGER NOT NULL, 
	titulo VARCHAR(120) NOT NULL, 
	mensaje VARCHAR(255), 
	url VARCHAR(255), 
	icono VARCHAR(40), 
	leida BOOLEAN, 
	fecha DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(usuario_id) REFERENCES usuarios (id)
);
INSERT INTO "notificaciones" VALUES(1,2,'Nueva solicitud de cita','Pablo Lima · hoy 11:00','/doctor/solicitudes','bi-calendar-plus',0,'2026-12-08 08:02:36.250924');
INSERT INTO "notificaciones" VALUES(2,1,'Stock bajo','Resina compuesta A3: quedan 3 jeringas','/gestion/inventario?filtro=bajo','bi-box-seam',0,'2026-12-08 06:42:36.250956');
INSERT INTO "notificaciones" VALUES(3,3,'Nueva receta','Receta N° 501 con 2 medicamento(s)','/paciente/recetas','bi-capsule',0,'2026-12-03 08:42:36.250990');
INSERT INTO "notificaciones" VALUES(4,3,'Tu cita fue confirmada','Control y limpieza dental','/paciente/citas','bi-calendar-check',0,'2026-12-07 08:42:36.250999');
CREATE TABLE odontogramas (
	id INTEGER NOT NULL, 
	paciente_id INTEGER NOT NULL, 
	datos JSON, 
	desdentado_total BOOLEAN, 
	observaciones TEXT, 
	actualizado DATETIME, 
	PRIMARY KEY (id), 
	UNIQUE (paciente_id), 
	FOREIGN KEY(paciente_id) REFERENCES pacientes (id)
);
INSERT INTO "odontogramas" VALUES(1,1,'{"16": {"estado": "", "caras": {"O": "caries", "M": "caries"}, "obs": "Caries oclusal profunda"}, "26": {"estado": "", "caras": {"O": "obturado"}, "obs": ""}, "36": {"estado": "endodoncia", "caras": {"O": "obturado", "D": "obturado"}, "obs": "Tratamiento de conducto 2024"}, "46": {"estado": "corona", "caras": {}, "obs": ""}, "18": {"estado": "ausente", "caras": {}, "obs": ""}, "38": {"estado": "extraccion", "caras": {}, "obs": "Tercer molar semi-incluido"}, "14": {"estado": "", "caras": {"V": "sellante"}, "obs": ""}}',0,'Higiene regular. Control en 6 meses.','2026-12-08 08:42:36.211454');
CREATE TABLE pacientes (
	id INTEGER NOT NULL, 
	usuario_id INTEGER, 
	nombres VARCHAR(120) NOT NULL, 
	apellidos VARCHAR(120) NOT NULL, 
	ci VARCHAR(30), 
	fecha_nacimiento DATE, 
	sexo VARCHAR(1), 
	estado_civil VARCHAR(30), 
	grado_instruccion VARCHAR(60), 
	ocupacion VARCHAR(80), 
	direccion VARCHAR(200), 
	telefono VARCHAR(30), 
	emergencia_contacto VARCHAR(120), 
	emergencia_telefono VARCHAR(30), 
	activo BOOLEAN, 
	creado DATETIME, 
	PRIMARY KEY (id), 
	UNIQUE (usuario_id), 
	FOREIGN KEY(usuario_id) REFERENCES usuarios (id), 
	UNIQUE (ci)
);
INSERT INTO "pacientes" VALUES(1,3,'Ana','Flores','4567214','1992-03-14','F','Soltera','Universitario','Contadora','El Alto, zona Villa Esperanza','71234210','Familiar directo','70011223',1,'2026-12-08 08:42:36.207185');
INSERT INTO "pacientes" VALUES(2,NULL,'Carlos','Rojas','5521582','1985-07-02','M','Casado','Técnico','Electricista','El Alto, zona Villa Esperanza','71891183','Familiar directo','70011223',1,'2026-12-08 08:42:36.207187');
INSERT INTO "pacientes" VALUES(3,NULL,'Elena','Quispe','6012039','1978-11-20','F','Casada','Secundaria','Comerciante','El Alto, zona Villa Esperanza','62453021','Familiar directo','70011223',1,'2026-12-08 08:42:36.207187');
INSERT INTO "pacientes" VALUES(4,NULL,'Mateo','Vargas','7311761','2001-05-09','M','Soltero','Universitario','Estudiante','El Alto, zona Villa Esperanza','77219904','Familiar directo','70011223',1,'2026-12-08 08:42:36.207188');
INSERT INTO "pacientes" VALUES(5,NULL,'Lucía','Soto','8122443','1996-01-30','F','Soltera','Universitario','Diseñadora','El Alto, zona Villa Esperanza','63355821','Familiar directo','70011223',1,'2026-12-08 08:42:36.207188');
INSERT INTO "pacientes" VALUES(6,NULL,'Pablo','Lima','3920887','1969-09-12','M','Casado','Primaria','Sastre','El Alto, zona Villa Esperanza','71122652','Familiar directo','70011223',1,'2026-12-08 08:42:36.207189');
INSERT INTO "pacientes" VALUES(7,NULL,'María José','Mamani Choque','6834512','1990-04-18','F','Casada','Universitario','Profesora','El Alto, zona 16 de Julio','71548823','Familiar directo','73288451',1,'2026-05-22 00:00:00.000000');
INSERT INTO "pacientes" VALUES(8,NULL,'Jorge Luis','Condori Apaza','5938471','1983-08-25','M','Casado','Técnico','Mecánico','El Alto, Ciudad Satélite','72019934','Familiar directo','74399102',1,'2026-05-28 00:00:00.000000');
INSERT INTO "pacientes" VALUES(9,NULL,'Rosa','Huanca Laura','4721093','1975-02-03','F','Casada','Secundaria','Comerciante','El Alto, zona Ballivián','67012245','Familiar directo','75422107',1,'2026-06-03 00:00:00.000000');
INSERT INTO "pacientes" VALUES(10,NULL,'Diego','Ticona Patzi','9012387','2003-10-11','M','Soltero','Universitario','Estudiante','El Alto, Villa Adela','77654410','Familiar directo','70144567',1,'2026-06-09 00:00:00.000000');
INSERT INTO "pacientes" VALUES(11,NULL,'Gabriela','Choque Ramos','8456721','1998-06-22','F','Soltera','Universitario','Enfermera','La Paz, Miraflores','73390018','Familiar directo','78100933',1,'2026-06-15 00:00:00.000000');
INSERT INTO "pacientes" VALUES(12,NULL,'Fernando','Aruquipa Limachi','4398210','1972-12-09','M','Casado','Secundaria','Chofer','El Alto, Río Seco','71876601','Familiar directo','71066781',1,'2026-06-21 00:00:00.000000');
INSERT INTO "pacientes" VALUES(13,NULL,'Valentina','Quispe Mamani','13254876','2016-03-15','F','Soltera','Primaria','Estudiante','El Alto, Villa Esperanza','70122334','Familiar directo','74332210',1,'2026-06-27 00:00:00.000000');
INSERT INTO "pacientes" VALUES(14,NULL,'Sebastián','Callisaya Ticona','13987102','2014-09-01','M','Soltero','Primaria','Estudiante','El Alto, Senkata','70122335','Familiar directo','75332210',1,'2026-07-03 00:00:00.000000');
INSERT INTO "pacientes" VALUES(15,NULL,'Patricia','Gutiérrez Flores','5123987','1987-01-27','F','Divorciada','Universitario','Abogada','La Paz, Sopocachi','72589014','Familiar directo','74109852',1,'2026-07-09 00:00:00.000000');
INSERT INTO "pacientes" VALUES(16,NULL,'Juan Carlos','Alanoca Mendoza','3876520','1966-05-30','M','Casado','Primaria','Albañil','El Alto, zona Rosas Pampa','67345589','Familiar directo','79855437',1,'2026-07-15 00:00:00.000000');
INSERT INTO "pacientes" VALUES(17,NULL,'Carmen','Nina Calle','4987123','1980-07-14','F','Casada','Secundaria','Ama de casa','El Alto, Villa Dolores','71203367','Familiar directo','77633021',1,'2026-07-21 00:00:00.000000');
INSERT INTO "pacientes" VALUES(18,NULL,'Luis Fernando','Poma Quisbert','7654398','1995-11-05','M','Soltero','Universitario','Ingeniero','El Alto, Ciudad Satélite','76091123','Familiar directo','73211906',1,'2026-07-27 00:00:00.000000');
INSERT INTO "pacientes" VALUES(19,NULL,'Daniela','Vargas Copa','8890231','2000-02-19','F','Soltera','Universitario','Estudiante','El Alto, Villa Esperanza','77812290','Familiar directo','70922187',1,'2026-08-02 00:00:00.000000');
INSERT INTO "pacientes" VALUES(20,NULL,'Ricardo','Mendoza Cruz','4210987','1970-04-08','M','Casado','Técnico','Carpintero','El Alto, zona Los Andes','71456678','Familiar directo','78766541',1,'2026-08-08 00:00:00.000000');
INSERT INTO "pacientes" VALUES(21,NULL,'Silvia','Torrez Huanca','6098345','1988-09-29','F','Casada','Universitario','Secretaria','La Paz, Villa Fátima','72234451','Familiar directo','71544322',1,'2026-08-14 00:00:00.000000');
INSERT INTO "pacientes" VALUES(22,NULL,'Mateo Andrés','Limachi Yujra','14321098','2018-06-12','M','Soltero','Inicial','—','El Alto, Villa Adela','70988112','Familiar directo','72118890',1,'2026-08-20 00:00:00.000000');
INSERT INTO "pacientes" VALUES(23,NULL,'Isabel','Apaza Chura','3567219','1962-01-21','F','Viuda','Primaria','Comerciante','El Alto, zona 12 de Octubre','67890012','Familiar directo','72100987',1,'2026-08-26 00:00:00.000000');
INSERT INTO "pacientes" VALUES(24,NULL,'Óscar','Quisbert Mamani','5789034','1984-03-03','M','Casado','Secundaria','Policía','El Alto, Río Seco','73345567','Familiar directo','77655433',1,'2026-09-01 00:00:00.000000');
INSERT INTO "pacientes" VALUES(25,NULL,'Camila','Rojas Chambi','9345761','2005-08-17','F','Soltera','Secundaria','Estudiante','El Alto, Senkata','77001234','Familiar directo','74321007',1,'2026-09-07 00:00:00.000000');
INSERT INTO "pacientes" VALUES(26,NULL,'Hugo','Chambi Tola','3012874','1958-10-02','M','Casado','Primaria','Jubilado','El Alto, Villa Esperanza','71190087','Familiar directo','77800911',1,'2026-09-13 00:00:00.000000');
INSERT INTO "pacientes" VALUES(27,NULL,'Paola','Yujra Callisaya','7120938','1993-12-24','F','Casada','Universitario','Contadora','El Alto, Ciudad Satélite','72678890','Familiar directo','70988762',1,'2026-09-19 00:00:00.000000');
INSERT INTO "pacientes" VALUES(28,NULL,'Miguel Ángel','Copa Nina','6543217','1989-05-16','M','Soltero','Técnico','Electricista','La Paz, Villa San Antonio','76543398','Familiar directo','78933456',1,'2026-09-25 00:00:00.000000');
INSERT INTO "pacientes" VALUES(29,NULL,'Lizeth','Laura Poma','8012376','1997-07-07','F','Soltera','Universitario','Psicóloga','El Alto, zona Ballivián','73987765','Familiar directo','75677893',1,'2026-10-01 00:00:00.000000');
INSERT INTO "pacientes" VALUES(30,NULL,'Ramiro','Tola Gutiérrez','4456102','1976-11-13','M','Casado','Secundaria','Panadero','El Alto, Villa Dolores','71672239','Familiar directo','79322761',1,'2026-10-07 00:00:00.000000');
INSERT INTO "pacientes" VALUES(31,NULL,'Sofía','Cruz Alanoca','13765409','2012-04-25','F','Soltera','Primaria','Estudiante','El Alto, Villa Esperanza','70345598','Familiar directo','78955430',1,'2026-10-13 00:00:00.000000');
INSERT INTO "pacientes" VALUES(32,NULL,'Wilson','Patzi Torrez','5302198','1981-02-10','M','Casado','Universitario','Docente','El Alto, zona 16 de Julio','72456612','Familiar directo','72166542',1,'2026-10-19 00:00:00.000000');
INSERT INTO "pacientes" VALUES(33,NULL,'Verónica','Chura Aruquipa','6678120','1991-09-08','F','Casada','Técnico','Cosmetóloga','El Alto, Villa Adela','76219980','Familiar directo','70899126',1,'2026-10-25 00:00:00.000000');
INSERT INTO "pacientes" VALUES(34,NULL,'Alejandro','Ramos Quispe','8567342','1999-01-03','M','Soltero','Universitario','Estudiante','La Paz, Obrajes','77345521','Familiar directo','71255437',1,'2026-10-31 00:00:00.000000');
INSERT INTO "pacientes" VALUES(35,NULL,'Norma','Calle Condori','3789012','1968-06-19','F','Casada','Primaria','Artesana','El Alto, Senkata','67123390','Familiar directo','70933217',1,'2026-11-06 00:00:00.000000');
INSERT INTO "pacientes" VALUES(36,NULL,'Kevin','Mamani Huanca','9876123','2007-12-01','M','Soltero','Secundaria','Estudiante','El Alto, Río Seco','77890034','Familiar directo','74300987',1,'2026-11-12 00:00:00.000000');
CREATE TABLE pagos (
	id INTEGER NOT NULL, 
	numero VARCHAR(20), 
	paciente_id INTEGER NOT NULL, 
	tratamiento_id INTEGER, 
	fecha DATE, 
	monto FLOAT NOT NULL, 
	metodo VARCHAR(20), 
	concepto VARCHAR(200), 
	anulado BOOLEAN, 
	motivo_anulacion VARCHAR(200), 
	registrado_por INTEGER, 
	creado DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(paciente_id) REFERENCES pacientes (id), 
	FOREIGN KEY(tratamiento_id) REFERENCES tratamientos (id), 
	FOREIGN KEY(registrado_por) REFERENCES usuarios (id)
);
INSERT INTO "pagos" VALUES(1,'1001',1,1,'2026-12-05',75.0,'efectivo','Profilaxis y destartraje',0,NULL,1,'2026-12-08 08:42:36.238942');
INSERT INTO "pagos" VALUES(2,'1002',1,3,'2026-11-25',600.0,'efectivo','Tratamiento de conducto',0,NULL,1,'2026-12-08 08:42:36.238945');
INSERT INTO "pagos" VALUES(3,'1003',7,5,'2026-11-15',150.0,'tarjeta','Profilaxis y destartraje',0,NULL,1,'2026-12-08 08:42:36.238946');
INSERT INTO "pagos" VALUES(4,'1004',8,6,'2026-11-10',90.0,'efectivo','Restauración con resina',0,NULL,1,'2026-12-08 08:42:36.238946');
INSERT INTO "pagos" VALUES(5,'1005',10,8,'2026-10-31',350.0,'efectivo','Exodoncia de tercer molar',0,NULL,1,'2026-12-08 08:42:36.238946');
INSERT INTO "pagos" VALUES(6,'1006',11,9,'2026-10-26',75.0,'transferencia','Profilaxis y destartraje',0,NULL,1,'2026-12-08 08:42:36.238947');
INSERT INTO "pagos" VALUES(7,'1007',13,11,'2026-10-16',120.0,'efectivo','Aplicación de flúor y sellantes',0,NULL,1,'2026-12-08 08:42:36.238947');
INSERT INTO "pagos" VALUES(8,'1008',14,12,'2026-10-11',60.0,'qr','Aplicación de flúor y sellantes',0,NULL,1,'2026-12-08 08:42:36.238947');
INSERT INTO "pagos" VALUES(9,'1009',16,14,'2026-10-01',250.0,'transferencia','Raspado y alisado radicular',0,NULL,1,'2026-12-08 08:42:36.238948');
INSERT INTO "pagos" VALUES(10,'1010',17,15,'2026-09-26',75.0,'tarjeta','Profilaxis y destartraje',0,NULL,1,'2026-12-08 08:42:36.238948');
INSERT INTO "pagos" VALUES(11,'1011',19,17,'2026-09-16',600.0,'qr','Tratamiento de conducto',0,NULL,1,'2026-12-08 08:42:36.238948');
INSERT INTO "pagos" VALUES(12,'1012',20,18,'2026-09-11',175.0,'efectivo','Exodoncia de tercer molar',0,NULL,1,'2026-12-08 08:42:36.238948');
INSERT INTO "pagos" VALUES(13,'1013',22,20,'2026-09-01',120.0,'tarjeta','Aplicación de flúor y sellantes',0,NULL,1,'2026-12-08 08:42:36.238949');
INSERT INTO "pagos" VALUES(14,'1014',23,21,'2026-08-27',360.0,'efectivo','Prótesis parcial removible',0,NULL,1,'2026-12-08 08:42:36.238949');
INSERT INTO "pagos" VALUES(15,'1015',25,23,'2026-08-17',80.0,'efectivo','Sellante de fosas y fisuras',0,NULL,1,'2026-12-08 08:42:36.238949');
INSERT INTO "pagos" VALUES(16,'1016',26,24,'2026-08-12',125.0,'transferencia','Raspado y alisado radicular',0,NULL,1,'2026-12-08 08:42:36.238950');
INSERT INTO "pagos" VALUES(17,'1017',28,26,'2026-08-02',180.0,'efectivo','Restauración con resina',0,NULL,1,'2026-12-08 08:42:36.238950');
INSERT INTO "pagos" VALUES(18,'1018',29,27,'2026-07-28',300.0,'qr','Tratamiento de conducto',0,NULL,1,'2026-12-08 08:42:36.238950');
INSERT INTO "pagos" VALUES(19,'1019',31,29,'2026-07-18',150.0,'transferencia','Profilaxis y destartraje',0,NULL,1,'2026-12-08 08:42:36.238951');
INSERT INTO "pagos" VALUES(20,'1020',32,30,'2026-07-13',450.0,'tarjeta','Corona metal-cerámica',0,NULL,1,'2026-12-08 08:42:36.238951');
INSERT INTO "pagos" VALUES(21,'1021',34,32,'2026-07-03',2750.0,'qr','Ortodoncia con brackets metálicos (cuota 1)',0,NULL,1,'2026-12-08 08:42:36.238951');
INSERT INTO "pagos" VALUES(22,'1022',34,32,'2026-11-30',2750.0,'efectivo','Ortodoncia con brackets metálicos (cuota 2)',0,NULL,1,'2026-12-08 08:42:36.238951');
INSERT INTO "pagos" VALUES(23,'1023',35,33,'2026-06-28',40.0,'efectivo','Sellante de fosas y fisuras',0,NULL,1,'2026-12-08 08:42:36.238952');
INSERT INTO "pagos" VALUES(24,'1024',7,NULL,'2026-07-11',50.0,'qr','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241094');
INSERT INTO "pagos" VALUES(25,'1025',8,NULL,'2026-07-15',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241098');
INSERT INTO "pagos" VALUES(26,'1026',9,NULL,'2026-07-19',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241098');
INSERT INTO "pagos" VALUES(27,'1027',10,NULL,'2026-07-23',50.0,'qr','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241098');
INSERT INTO "pagos" VALUES(28,'1028',11,NULL,'2026-07-27',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241099');
INSERT INTO "pagos" VALUES(29,'1029',12,NULL,'2026-07-31',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241099');
INSERT INTO "pagos" VALUES(30,'1030',13,NULL,'2026-08-04',50.0,'qr','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241100');
INSERT INTO "pagos" VALUES(31,'1031',14,NULL,'2026-08-08',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241100');
INSERT INTO "pagos" VALUES(32,'1032',15,NULL,'2026-08-12',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241100');
INSERT INTO "pagos" VALUES(33,'1033',16,NULL,'2026-08-16',50.0,'qr','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241101');
INSERT INTO "pagos" VALUES(34,'1034',17,NULL,'2026-08-20',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241101');
INSERT INTO "pagos" VALUES(35,'1035',18,NULL,'2026-08-24',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241101');
INSERT INTO "pagos" VALUES(36,'1036',19,NULL,'2026-08-28',50.0,'qr','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241102');
INSERT INTO "pagos" VALUES(37,'1037',20,NULL,'2026-09-01',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241102');
INSERT INTO "pagos" VALUES(38,'1038',21,NULL,'2026-09-05',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241102');
INSERT INTO "pagos" VALUES(39,'1039',22,NULL,'2026-09-09',50.0,'qr','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241103');
INSERT INTO "pagos" VALUES(40,'1040',23,NULL,'2026-09-13',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241103');
INSERT INTO "pagos" VALUES(41,'1041',24,NULL,'2026-09-17',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241103');
INSERT INTO "pagos" VALUES(42,'1042',25,NULL,'2026-09-21',50.0,'qr','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241103');
INSERT INTO "pagos" VALUES(43,'1043',26,NULL,'2026-09-25',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241104');
INSERT INTO "pagos" VALUES(44,'1044',27,NULL,'2026-09-29',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241104');
INSERT INTO "pagos" VALUES(45,'1045',28,NULL,'2026-10-03',50.0,'qr','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241104');
INSERT INTO "pagos" VALUES(46,'1046',29,NULL,'2026-10-07',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241105');
INSERT INTO "pagos" VALUES(47,'1047',30,NULL,'2026-10-11',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241105');
INSERT INTO "pagos" VALUES(48,'1048',31,NULL,'2026-10-15',50.0,'qr','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241105');
INSERT INTO "pagos" VALUES(49,'1049',32,NULL,'2026-10-19',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241105');
INSERT INTO "pagos" VALUES(50,'1050',33,NULL,'2026-10-23',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241106');
INSERT INTO "pagos" VALUES(51,'1051',34,NULL,'2026-10-27',50.0,'qr','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241106');
INSERT INTO "pagos" VALUES(52,'1052',35,NULL,'2026-10-31',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241106');
INSERT INTO "pagos" VALUES(53,'1053',36,NULL,'2026-11-04',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241107');
INSERT INTO "pagos" VALUES(54,'1054',6,NULL,'2026-11-13',50.0,'qr','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241107');
INSERT INTO "pagos" VALUES(55,'1055',5,NULL,'2026-11-17',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241107');
INSERT INTO "pagos" VALUES(56,'1056',4,NULL,'2026-11-21',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241108');
INSERT INTO "pagos" VALUES(57,'1057',3,NULL,'2026-11-25',50.0,'qr','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241108');
INSERT INTO "pagos" VALUES(58,'1058',2,NULL,'2026-11-29',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241109');
INSERT INTO "pagos" VALUES(59,'1059',1,NULL,'2026-12-03',50.0,'efectivo','Consulta y evaluación inicial',0,NULL,1,'2026-12-08 08:42:36.241109');
CREATE TABLE proveedores (
	id INTEGER NOT NULL, 
	nombre VARCHAR(150) NOT NULL, 
	nit VARCHAR(30), 
	contacto VARCHAR(120), 
	telefono VARCHAR(30), 
	email VARCHAR(120), 
	direccion VARCHAR(200), 
	rubro VARCHAR(100), 
	activo BOOLEAN, 
	creado DATETIME, 
	PRIMARY KEY (id)
);
INSERT INTO "proveedores" VALUES(1,'Depósito Dental Illimani','1023456019','Marcela Quispe','2-2456789','ventas@illimani.bo','Calle Comercio 455, La Paz','Depósito dental',1,'2026-12-08 08:42:36.232247');
INSERT INTO "proveedores" VALUES(2,'DentalMed Bolivia S.R.L.','2034567011','Jorge Rivero','71567890','pedidos@dentalmed.bo','Av. 6 de Marzo 1200, El Alto','Depósito dental',1,'2026-12-08 08:42:36.232250');
INSERT INTO "proveedores" VALUES(3,'Laboratorio Dental Andino','4012398015','Téc. Rubén Mamani','72098765','lab.andino@gmail.com','Ciudad Satélite, El Alto','Laboratorio de prótesis',1,'2026-12-08 08:42:36.232251');
INSERT INTO "proveedores" VALUES(4,'Bioseguridad Total','5098712013','Lucía Paredes','2-2812233','contacto@biototal.bo','Av. Juan Pablo II 3021, El Alto','Descartables y bioseguridad',1,'2026-12-08 08:42:36.232251');
CREATE TABLE receta_items (
	id INTEGER NOT NULL, 
	receta_id INTEGER NOT NULL, 
	medicamento_id INTEGER, 
	medicamento VARCHAR(150) NOT NULL, 
	dosis VARCHAR(80), 
	frecuencia VARCHAR(80), 
	duracion VARCHAR(60), 
	via VARCHAR(40), 
	cantidad VARCHAR(40), 
	PRIMARY KEY (id), 
	FOREIGN KEY(receta_id) REFERENCES recetas (id), 
	FOREIGN KEY(medicamento_id) REFERENCES medicamentos (id)
);
INSERT INTO "receta_items" VALUES(1,1,NULL,'Clorhexidina 0,12 % Colutorio','15 ml','cada 12 h','7 días','Enjuague','1 frasco');
INSERT INTO "receta_items" VALUES(2,1,NULL,'Ibuprofeno 400 mg Tabletas','1 tableta','cada 8 h','3 días','Oral','9');
INSERT INTO "receta_items" VALUES(3,2,NULL,'Amoxicilina 500 mg Cápsulas','1 cápsula','cada 8 h','7 días','Oral','21');
INSERT INTO "receta_items" VALUES(4,2,NULL,'Ketorolaco 10 mg Tabletas','1 tableta','cada 8 h','2 días','Oral','6');
INSERT INTO "receta_items" VALUES(5,2,NULL,'Dexametasona 4 mg Tabletas','1 tableta','cada 24 h','3 días','Oral','3');
INSERT INTO "receta_items" VALUES(6,3,NULL,'Ibuprofeno 400 mg Tabletas','1 tableta','cada 8 h','3 días','Oral','9');
CREATE TABLE recetas (
	id INTEGER NOT NULL, 
	numero VARCHAR(20), 
	paciente_id INTEGER NOT NULL, 
	doctor_id INTEGER, 
	fecha DATE, 
	diagnostico VARCHAR(255), 
	indicaciones TEXT, 
	creado DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(paciente_id) REFERENCES pacientes (id), 
	FOREIGN KEY(doctor_id) REFERENCES usuarios (id)
);
INSERT INTO "recetas" VALUES(1,'501',1,2,'2026-12-03','Gingivitis leve asociada a placa. Caries en pieza 16.','Cepillado 3 veces al día con técnica de Bass. Uso de hilo dental. No ingerir alimentos 30 min después del enjuague.','2026-12-08 08:42:36.246923');
INSERT INTO "recetas" VALUES(2,'502',10,2,'2026-11-18','Exodoncia de tercer molar inferior.','Frío local las primeras 24 h. Dieta blanda y fría. No escupir ni usar bombilla. No fumar.','2026-12-08 08:42:36.246926');
INSERT INTO "recetas" VALUES(3,'503',9,2,'2026-11-03','Pulpitis irreversible sintomática.','Evitar masticar del lado tratado hasta colocar la restauración definitiva.','2026-12-08 08:42:36.246926');
CREATE TABLE servicios (
	id INTEGER NOT NULL, 
	codigo VARCHAR(20), 
	nombre VARCHAR(150) NOT NULL, 
	area VARCHAR(60), 
	precio FLOAT, 
	sesiones INTEGER, 
	duracion INTEGER, 
	descripcion VARCHAR(255), 
	activo BOOLEAN, 
	creado DATETIME, 
	PRIMARY KEY (id), 
	UNIQUE (codigo)
);
INSERT INTO "servicios" VALUES(1,'CON-01','Consulta y evaluación inicial','Historia Clínica',50.0,1,30,NULL,1,'2026-12-08 08:42:36.230212');
INSERT INTO "servicios" VALUES(2,'CON-02','Radiografía periapical','Historia Clínica',40.0,1,15,NULL,1,'2026-12-08 08:42:36.230214');
INSERT INTO "servicios" VALUES(3,'PER-01','Profilaxis y destartraje','Periodoncia',150.0,2,45,NULL,1,'2026-12-08 08:42:36.230214');
INSERT INTO "servicios" VALUES(4,'PER-02','Raspado y alisado radicular (por cuadrante)','Periodoncia',250.0,2,60,NULL,1,'2026-12-08 08:42:36.230215');
INSERT INTO "servicios" VALUES(5,'PER-03','Gingivectomía','Periodoncia',400.0,1,60,NULL,1,'2026-12-08 08:42:36.230215');
INSERT INTO "servicios" VALUES(6,'OPE-01','Restauración con resina (1 cara)','Operatoria',150.0,1,45,NULL,1,'2026-12-08 08:42:36.230216');
INSERT INTO "servicios" VALUES(7,'OPE-02','Restauración con resina (2 o más caras)','Operatoria',200.0,1,60,NULL,1,'2026-12-08 08:42:36.230216');
INSERT INTO "servicios" VALUES(8,'OPE-03','Sellante de fosas y fisuras','Operatoria',80.0,1,20,NULL,1,'2026-12-08 08:42:36.230216');
INSERT INTO "servicios" VALUES(9,'OPE-04','Blanqueamiento dental','Operatoria',900.0,2,60,NULL,1,'2026-12-08 08:42:36.230216');
INSERT INTO "servicios" VALUES(10,'END-01','Tratamiento de conducto (unirradicular)','Endodoncia',450.0,2,60,NULL,1,'2026-12-08 08:42:36.230217');
INSERT INTO "servicios" VALUES(11,'END-02','Tratamiento de conducto (multirradicular)','Endodoncia',600.0,3,90,NULL,1,'2026-12-08 08:42:36.230217');
INSERT INTO "servicios" VALUES(12,'CIR-01','Exodoncia simple','Cirugía',120.0,1,30,NULL,1,'2026-12-08 08:42:36.230217');
INSERT INTO "servicios" VALUES(13,'CIR-02','Exodoncia de tercer molar','Cirugía',350.0,1,60,NULL,1,'2026-12-08 08:42:36.230218');
INSERT INTO "servicios" VALUES(14,'PED-01','Aplicación de flúor y sellantes (niños)','Odontopediatría',120.0,1,30,NULL,1,'2026-12-08 08:42:36.230218');
INSERT INTO "servicios" VALUES(15,'PED-02','Pulpotomía en pieza temporal','Odontopediatría',180.0,1,45,NULL,1,'2026-12-08 08:42:36.230218');
INSERT INTO "servicios" VALUES(16,'PFI-01','Corona metal-cerámica','Prótesis Fija',900.0,3,60,NULL,1,'2026-12-08 08:42:36.230219');
INSERT INTO "servicios" VALUES(17,'PFI-02','Corona de zirconio','Prótesis Fija',1600.0,3,60,NULL,1,'2026-12-08 08:42:36.230219');
INSERT INTO "servicios" VALUES(18,'PRE-01','Prótesis parcial removible','Prótesis Removible',1200.0,4,45,NULL,1,'2026-12-08 08:42:36.230219');
INSERT INTO "servicios" VALUES(19,'PRE-02','Prótesis total (por arcada)','Prótesis Removible',1500.0,5,45,NULL,1,'2026-12-08 08:42:36.230220');
INSERT INTO "servicios" VALUES(20,'ORT-01','Ortodoncia con brackets metálicos','Ortodoncia',5500.0,24,30,NULL,1,'2026-12-08 08:42:36.230220');
INSERT INTO "servicios" VALUES(21,'ORT-02','Control mensual de ortodoncia','Ortodoncia',150.0,1,30,NULL,1,'2026-12-08 08:42:36.230220');
CREATE TABLE tratamientos (
	id INTEGER NOT NULL, 
	paciente_id INTEGER NOT NULL, 
	area VARCHAR(60), 
	pieza VARCHAR(20), 
	descripcion VARCHAR(200) NOT NULL, 
	estado VARCHAR(20), 
	sesiones INTEGER, 
	costo FLOAT, 
	creado DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(paciente_id) REFERENCES pacientes (id)
);
INSERT INTO "tratamientos" VALUES(1,1,'Periodoncia','—','Profilaxis y destartraje','en_curso',2,150.0,'2026-12-08 08:42:36.211619');
INSERT INTO "tratamientos" VALUES(2,1,'Operatoria','16','Restauración con resina (O-M)','planificado',1,200.0,'2026-12-08 08:42:36.211620');
INSERT INTO "tratamientos" VALUES(3,1,'Endodoncia','36','Tratamiento de conducto','completado',3,600.0,'2026-12-08 08:42:36.211620');
INSERT INTO "tratamientos" VALUES(4,6,'Periodoncia','—','Raspado y alisado radicular','planificado',2,250.0,'2026-12-08 08:42:36.211620');
INSERT INTO "tratamientos" VALUES(5,7,'Periodoncia','—','Profilaxis y destartraje','completado',2,150.0,'2026-12-08 08:42:36.226102');
INSERT INTO "tratamientos" VALUES(6,8,'Operatoria','26','Restauración con resina','en_curso',1,180.0,'2026-12-08 08:42:36.226104');
INSERT INTO "tratamientos" VALUES(7,9,'Endodoncia','46','Tratamiento de conducto','planificado',3,600.0,'2026-12-08 08:42:36.226104');
INSERT INTO "tratamientos" VALUES(8,10,'Cirugía','38','Exodoncia de tercer molar','completado',1,350.0,'2026-12-08 08:42:36.226104');
INSERT INTO "tratamientos" VALUES(9,11,'Periodoncia','—','Profilaxis y destartraje','en_curso',2,150.0,'2026-12-08 08:42:36.226104');
INSERT INTO "tratamientos" VALUES(10,12,'Prótesis Fija','21','Corona metal-cerámica','planificado',3,900.0,'2026-12-08 08:42:36.226105');
INSERT INTO "tratamientos" VALUES(11,13,'Odontopediatría','—','Aplicación de flúor y sellantes','completado',1,120.0,'2026-12-08 08:42:36.226105');
INSERT INTO "tratamientos" VALUES(12,14,'Odontopediatría','—','Aplicación de flúor y sellantes','en_curso',1,120.0,'2026-12-08 08:42:36.226105');
INSERT INTO "tratamientos" VALUES(13,15,'Operatoria','36','Sellante de fosas y fisuras','planificado',1,80.0,'2026-12-08 08:42:36.226105');
INSERT INTO "tratamientos" VALUES(14,16,'Periodoncia','—','Raspado y alisado radicular','completado',2,250.0,'2026-12-08 08:42:36.226106');
INSERT INTO "tratamientos" VALUES(15,17,'Periodoncia','—','Profilaxis y destartraje','en_curso',2,150.0,'2026-12-08 08:42:36.226106');
INSERT INTO "tratamientos" VALUES(16,18,'Operatoria','26','Restauración con resina','planificado',1,180.0,'2026-12-08 08:42:36.226106');
INSERT INTO "tratamientos" VALUES(17,19,'Endodoncia','46','Tratamiento de conducto','completado',3,600.0,'2026-12-08 08:42:36.226106');
INSERT INTO "tratamientos" VALUES(18,20,'Cirugía','38','Exodoncia de tercer molar','en_curso',1,350.0,'2026-12-08 08:42:36.226107');
INSERT INTO "tratamientos" VALUES(19,21,'Periodoncia','—','Profilaxis y destartraje','planificado',2,150.0,'2026-12-08 08:42:36.226107');
INSERT INTO "tratamientos" VALUES(20,22,'Odontopediatría','—','Aplicación de flúor y sellantes','completado',1,120.0,'2026-12-08 08:42:36.226107');
INSERT INTO "tratamientos" VALUES(21,23,'Prótesis Removible','—','Prótesis parcial removible','en_curso',4,1200.0,'2026-12-08 08:42:36.226107');
INSERT INTO "tratamientos" VALUES(22,24,'Ortodoncia','—','Ortodoncia con brackets metálicos','planificado',24,5500.0,'2026-12-08 08:42:36.226108');
INSERT INTO "tratamientos" VALUES(23,25,'Operatoria','36','Sellante de fosas y fisuras','completado',1,80.0,'2026-12-08 08:42:36.226108');
INSERT INTO "tratamientos" VALUES(24,26,'Periodoncia','—','Raspado y alisado radicular','en_curso',2,250.0,'2026-12-08 08:42:36.226108');
INSERT INTO "tratamientos" VALUES(25,27,'Periodoncia','—','Profilaxis y destartraje','planificado',2,150.0,'2026-12-08 08:42:36.226108');
INSERT INTO "tratamientos" VALUES(26,28,'Operatoria','26','Restauración con resina','completado',1,180.0,'2026-12-08 08:42:36.226109');
INSERT INTO "tratamientos" VALUES(27,29,'Endodoncia','46','Tratamiento de conducto','en_curso',3,600.0,'2026-12-08 08:42:36.226109');
INSERT INTO "tratamientos" VALUES(28,30,'Cirugía','38','Exodoncia de tercer molar','planificado',1,350.0,'2026-12-08 08:42:36.226109');
INSERT INTO "tratamientos" VALUES(29,31,'Periodoncia','—','Profilaxis y destartraje','completado',2,150.0,'2026-12-08 08:42:36.226109');
INSERT INTO "tratamientos" VALUES(30,32,'Prótesis Fija','21','Corona metal-cerámica','en_curso',3,900.0,'2026-12-08 08:42:36.226110');
INSERT INTO "tratamientos" VALUES(31,33,'Prótesis Removible','—','Prótesis parcial removible','planificado',4,1200.0,'2026-12-08 08:42:36.226110');
INSERT INTO "tratamientos" VALUES(32,34,'Ortodoncia','—','Ortodoncia con brackets metálicos','completado',24,5500.0,'2026-12-08 08:42:36.226110');
INSERT INTO "tratamientos" VALUES(33,35,'Operatoria','36','Sellante de fosas y fisuras','en_curso',1,80.0,'2026-12-08 08:42:36.226110');
INSERT INTO "tratamientos" VALUES(34,36,'Periodoncia','—','Raspado y alisado radicular','planificado',2,250.0,'2026-12-08 08:42:36.226111');
CREATE TABLE usuarios (
	id INTEGER NOT NULL, 
	email VARCHAR(120) NOT NULL, 
	password_hash VARCHAR(256) NOT NULL, 
	rol VARCHAR(20) NOT NULL, 
	nombre VARCHAR(120) NOT NULL, 
	telefono VARCHAR(30), 
	especialidad VARCHAR(120), 
	activo BOOLEAN, 
	creado DATETIME, 
	ultimo_acceso DATETIME, 
	PRIMARY KEY (id)
);
INSERT INTO "usuarios" VALUES(1,'admin@clinica.com','scrypt:32768:8:1$hB85U39EOt1pqyxA$d9d040700020b9c00f7efdbb47a9c62343164f56e2d21ea41db122c786a54059d269c892c9e69a9c2b3d6f452bde7d009d466b481a99b388f235410706bd1475','admin','Valeria Rocha','70000001',NULL,1,'2026-12-08 08:42:36.206525',NULL);
INSERT INTO "usuarios" VALUES(2,'doctor@clinica.com','scrypt:32768:8:1$j90wPxu7elvpz1Uv$8a37988816f53ee7dd7efc6f5901c9eb5f57182e32183e32247c36d4b3bbae17538922d3eaf9ab4b0645db3314ee53e2c9ebe95fc2010025528263b7adbc86ea','doctor','Dr. Andrés Mamani','70000002','Odontología general',1,'2026-12-08 08:42:36.206531',NULL);
INSERT INTO "usuarios" VALUES(3,'paciente@clinica.com','scrypt:32768:8:1$ZLYWMiGhhwYpKwWE$a827ffa8a369e9d1c51598a6fc3c3db71f2500e4499cf763cb86638533e9470f6b5b6454757578b0c5744b4950d4ac0774cf842958c94226ea1909feb91dce0b','paciente','Ana Flores','71234210',NULL,1,'2026-12-08 08:42:36.206532',NULL);
CREATE UNIQUE INDEX ix_usuarios_email ON usuarios (email);
CREATE INDEX ix_notificaciones_usuario_id ON notificaciones (usuario_id);
CREATE INDEX ix_pagos_numero ON pagos (numero);
COMMIT;
