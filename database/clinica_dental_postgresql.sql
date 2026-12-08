-- Base de datos del Sistema de Gestión Clínica Odontológica «Cristel Odontología»
-- Motor: PostgreSQL · 22 tablas · datos de demostración ficticios
-- Uso: psql "URL_DE_LA_BASE" -f clinica_dental_postgresql.sql

--
-- PostgreSQL database dump
--

\restrict OmBe5jqzcN4qKnLcanEvv2Ug54xVdnHNCKhsoS9QXtCveK9Jd7CO93QsQBFj5a3

-- Dumped from database version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: actividad; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.actividad (
    id integer NOT NULL,
    usuario_id integer,
    mensaje character varying(255) NOT NULL,
    modulo character varying(40),
    fecha timestamp without time zone
);


--
-- Name: actividad_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.actividad_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: actividad_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.actividad_id_seq OWNED BY public.actividad.id;


--
-- Name: citas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.citas (
    id integer NOT NULL,
    paciente_id integer NOT NULL,
    fecha date NOT NULL,
    hora character varying(5) NOT NULL,
    duracion integer,
    motivo character varying(200),
    area character varying(60),
    estado character varying(20),
    notas text,
    solicitada_por_paciente boolean,
    creado timestamp without time zone
);


--
-- Name: citas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.citas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: citas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.citas_id_seq OWNED BY public.citas.id;


--
-- Name: configuracion; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.configuracion (
    clave character varying(60) NOT NULL,
    valor character varying(500)
);


--
-- Name: consentimientos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.consentimientos (
    id integer NOT NULL,
    numero character varying(20),
    paciente_id integer NOT NULL,
    tratamiento_id integer,
    fecha date,
    procedimiento character varying(200) NOT NULL,
    descripcion text,
    riesgos text,
    alternativas text,
    responsable character varying(120),
    responsable_ci character varying(30),
    parentesco character varying(40),
    aceptado boolean,
    firmado boolean,
    creado timestamp without time zone
);


--
-- Name: consentimientos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.consentimientos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: consentimientos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.consentimientos_id_seq OWNED BY public.consentimientos.id;


--
-- Name: dias_no_laborables; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dias_no_laborables (
    id integer NOT NULL,
    fecha date NOT NULL,
    motivo character varying(150)
);


--
-- Name: dias_no_laborables_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.dias_no_laborables_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: dias_no_laborables_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.dias_no_laborables_id_seq OWNED BY public.dias_no_laborables.id;


--
-- Name: evoluciones; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.evoluciones (
    id integer NOT NULL,
    paciente_id integer NOT NULL,
    fecha date,
    pieza character varying(20),
    procedimiento character varying(150) NOT NULL,
    descripcion text,
    indicaciones text,
    creado timestamp without time zone
);


--
-- Name: evoluciones_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.evoluciones_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: evoluciones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.evoluciones_id_seq OWNED BY public.evoluciones.id;


--
-- Name: fichas_admision; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.fichas_admision (
    id integer NOT NULL,
    numero character varying(20),
    paciente_id integer NOT NULL,
    fecha date,
    operador character varying(120),
    docente character varying(120),
    datos json,
    odontograma json,
    creado timestamp without time zone
);


--
-- Name: fichas_admision_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.fichas_admision_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: fichas_admision_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.fichas_admision_id_seq OWNED BY public.fichas_admision.id;


--
-- Name: gastos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.gastos (
    id integer NOT NULL,
    fecha date,
    categoria character varying(60),
    descripcion character varying(200) NOT NULL,
    monto double precision NOT NULL,
    comprobante character varying(40),
    proveedor_id integer,
    usuario_id integer,
    creado timestamp without time zone
);


--
-- Name: gastos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.gastos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: gastos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.gastos_id_seq OWNED BY public.gastos.id;


--
-- Name: historias; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.historias (
    id integer NOT NULL,
    numero character varying(20),
    paciente_id integer NOT NULL,
    fecha date,
    area character varying(60),
    operador character varying(120),
    docente character varying(120),
    datos json,
    odontograma json,
    creado timestamp without time zone,
    actualizado timestamp without time zone
);


--
-- Name: historias_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.historias_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: historias_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.historias_id_seq OWNED BY public.historias.id;


--
-- Name: insumos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.insumos (
    id integer NOT NULL,
    codigo character varying(20),
    nombre character varying(150) NOT NULL,
    categoria character varying(60),
    unidad character varying(30),
    stock double precision,
    stock_minimo double precision,
    costo_unitario double precision,
    vencimiento date,
    proveedor_id integer,
    activo boolean,
    creado timestamp without time zone
);


--
-- Name: insumos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.insumos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: insumos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.insumos_id_seq OWNED BY public.insumos.id;


--
-- Name: medicamentos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.medicamentos (
    id integer NOT NULL,
    nombre character varying(120) NOT NULL,
    presentacion character varying(80),
    concentracion character varying(60),
    grupo character varying(80),
    dosis_sugerida character varying(150),
    activo boolean
);


--
-- Name: medicamentos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.medicamentos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: medicamentos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.medicamentos_id_seq OWNED BY public.medicamentos.id;


--
-- Name: movimientos_inventario; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.movimientos_inventario (
    id integer NOT NULL,
    insumo_id integer NOT NULL,
    tipo character varying(10) NOT NULL,
    cantidad double precision NOT NULL,
    stock_resultante double precision,
    costo_unitario double precision,
    motivo character varying(200),
    paciente_id integer,
    usuario_id integer,
    fecha timestamp without time zone
);


--
-- Name: movimientos_inventario_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.movimientos_inventario_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: movimientos_inventario_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.movimientos_inventario_id_seq OWNED BY public.movimientos_inventario.id;


--
-- Name: notificaciones; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notificaciones (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    titulo character varying(120) NOT NULL,
    mensaje character varying(255),
    url character varying(255),
    icono character varying(40),
    leida boolean,
    fecha timestamp without time zone
);


--
-- Name: notificaciones_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.notificaciones_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: notificaciones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.notificaciones_id_seq OWNED BY public.notificaciones.id;


--
-- Name: odontogramas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.odontogramas (
    id integer NOT NULL,
    paciente_id integer NOT NULL,
    datos json,
    desdentado_total boolean,
    observaciones text,
    actualizado timestamp without time zone
);


--
-- Name: odontogramas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.odontogramas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: odontogramas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.odontogramas_id_seq OWNED BY public.odontogramas.id;


--
-- Name: pacientes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pacientes (
    id integer NOT NULL,
    usuario_id integer,
    nombres character varying(120) NOT NULL,
    apellidos character varying(120) NOT NULL,
    ci character varying(30),
    fecha_nacimiento date,
    sexo character varying(1),
    estado_civil character varying(30),
    grado_instruccion character varying(60),
    ocupacion character varying(80),
    direccion character varying(200),
    telefono character varying(30),
    emergencia_contacto character varying(120),
    emergencia_telefono character varying(30),
    activo boolean,
    creado timestamp without time zone
);


--
-- Name: pacientes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pacientes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pacientes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pacientes_id_seq OWNED BY public.pacientes.id;


--
-- Name: pagos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pagos (
    id integer NOT NULL,
    numero character varying(20),
    paciente_id integer NOT NULL,
    tratamiento_id integer,
    fecha date,
    monto double precision NOT NULL,
    metodo character varying(20),
    concepto character varying(200),
    anulado boolean,
    motivo_anulacion character varying(200),
    registrado_por integer,
    creado timestamp without time zone
);


--
-- Name: pagos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pagos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pagos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pagos_id_seq OWNED BY public.pagos.id;


--
-- Name: proveedores; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.proveedores (
    id integer NOT NULL,
    nombre character varying(150) NOT NULL,
    nit character varying(30),
    contacto character varying(120),
    telefono character varying(30),
    email character varying(120),
    direccion character varying(200),
    rubro character varying(100),
    activo boolean,
    creado timestamp without time zone
);


--
-- Name: proveedores_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.proveedores_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: proveedores_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.proveedores_id_seq OWNED BY public.proveedores.id;


--
-- Name: receta_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.receta_items (
    id integer NOT NULL,
    receta_id integer NOT NULL,
    medicamento_id integer,
    medicamento character varying(150) NOT NULL,
    dosis character varying(80),
    frecuencia character varying(80),
    duracion character varying(60),
    via character varying(40),
    cantidad character varying(40)
);


--
-- Name: receta_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.receta_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: receta_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.receta_items_id_seq OWNED BY public.receta_items.id;


--
-- Name: recetas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.recetas (
    id integer NOT NULL,
    numero character varying(20),
    paciente_id integer NOT NULL,
    doctor_id integer,
    fecha date,
    diagnostico character varying(255),
    indicaciones text,
    creado timestamp without time zone
);


--
-- Name: recetas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.recetas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: recetas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.recetas_id_seq OWNED BY public.recetas.id;


--
-- Name: servicios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.servicios (
    id integer NOT NULL,
    codigo character varying(20),
    nombre character varying(150) NOT NULL,
    area character varying(60),
    precio double precision,
    sesiones integer,
    duracion integer,
    descripcion character varying(255),
    activo boolean,
    creado timestamp without time zone
);


--
-- Name: servicios_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.servicios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: servicios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.servicios_id_seq OWNED BY public.servicios.id;


--
-- Name: tratamientos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tratamientos (
    id integer NOT NULL,
    paciente_id integer NOT NULL,
    area character varying(60),
    pieza character varying(20),
    descripcion character varying(200) NOT NULL,
    estado character varying(20),
    sesiones integer,
    costo double precision,
    creado timestamp without time zone
);


--
-- Name: tratamientos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.tratamientos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tratamientos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.tratamientos_id_seq OWNED BY public.tratamientos.id;


--
-- Name: usuarios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.usuarios (
    id integer NOT NULL,
    email character varying(120) NOT NULL,
    password_hash character varying(256) NOT NULL,
    rol character varying(20) NOT NULL,
    nombre character varying(120) NOT NULL,
    telefono character varying(30),
    especialidad character varying(120),
    activo boolean,
    creado timestamp without time zone,
    ultimo_acceso timestamp without time zone
);


--
-- Name: usuarios_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.usuarios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: usuarios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.usuarios_id_seq OWNED BY public.usuarios.id;


--
-- Name: actividad id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.actividad ALTER COLUMN id SET DEFAULT nextval('public.actividad_id_seq'::regclass);


--
-- Name: citas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.citas ALTER COLUMN id SET DEFAULT nextval('public.citas_id_seq'::regclass);


--
-- Name: consentimientos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.consentimientos ALTER COLUMN id SET DEFAULT nextval('public.consentimientos_id_seq'::regclass);


--
-- Name: dias_no_laborables id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dias_no_laborables ALTER COLUMN id SET DEFAULT nextval('public.dias_no_laborables_id_seq'::regclass);


--
-- Name: evoluciones id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evoluciones ALTER COLUMN id SET DEFAULT nextval('public.evoluciones_id_seq'::regclass);


--
-- Name: fichas_admision id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.fichas_admision ALTER COLUMN id SET DEFAULT nextval('public.fichas_admision_id_seq'::regclass);


--
-- Name: gastos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gastos ALTER COLUMN id SET DEFAULT nextval('public.gastos_id_seq'::regclass);


--
-- Name: historias id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.historias ALTER COLUMN id SET DEFAULT nextval('public.historias_id_seq'::regclass);


--
-- Name: insumos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insumos ALTER COLUMN id SET DEFAULT nextval('public.insumos_id_seq'::regclass);


--
-- Name: medicamentos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.medicamentos ALTER COLUMN id SET DEFAULT nextval('public.medicamentos_id_seq'::regclass);


--
-- Name: movimientos_inventario id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimientos_inventario ALTER COLUMN id SET DEFAULT nextval('public.movimientos_inventario_id_seq'::regclass);


--
-- Name: notificaciones id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notificaciones ALTER COLUMN id SET DEFAULT nextval('public.notificaciones_id_seq'::regclass);


--
-- Name: odontogramas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.odontogramas ALTER COLUMN id SET DEFAULT nextval('public.odontogramas_id_seq'::regclass);


--
-- Name: pacientes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pacientes ALTER COLUMN id SET DEFAULT nextval('public.pacientes_id_seq'::regclass);


--
-- Name: pagos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pagos ALTER COLUMN id SET DEFAULT nextval('public.pagos_id_seq'::regclass);


--
-- Name: proveedores id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.proveedores ALTER COLUMN id SET DEFAULT nextval('public.proveedores_id_seq'::regclass);


--
-- Name: receta_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.receta_items ALTER COLUMN id SET DEFAULT nextval('public.receta_items_id_seq'::regclass);


--
-- Name: recetas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recetas ALTER COLUMN id SET DEFAULT nextval('public.recetas_id_seq'::regclass);


--
-- Name: servicios id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.servicios ALTER COLUMN id SET DEFAULT nextval('public.servicios_id_seq'::regclass);


--
-- Name: tratamientos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tratamientos ALTER COLUMN id SET DEFAULT nextval('public.tratamientos_id_seq'::regclass);


--
-- Name: usuarios id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN id SET DEFAULT nextval('public.usuarios_id_seq'::regclass);


--
-- Data for Name: actividad; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.actividad (id, usuario_id, mensaje, modulo, fecha) FROM stdin;
1	2	Registró una historia clínica para Ana Flores	historias	2026-12-08 08:30:36.208353
2	1	Nueva cita agendada para Pablo Lima	agenda	2026-12-08 08:07:36.208374
3	3	Ana Flores inició sesión	acceso	2026-12-08 05:42:36.208383
\.


--
-- Data for Name: citas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.citas (id, paciente_id, fecha, hora, duracion, motivo, area, estado, notas, solicitada_por_paciente, creado) FROM stdin;
1	1	2026-12-07	09:00	30	Limpieza	Periodoncia	confirmada	\N	f	2026-12-08 08:42:36.210363
2	2	2026-12-08	10:30	30	Control	Operatoria	espera	\N	f	2026-12-08 08:42:36.210366
3	3	2026-12-09	11:30	30	Periodoncia	Periodoncia	confirmada	\N	f	2026-12-08 08:42:36.210366
4	4	2026-12-10	14:00	30	Evaluación	Historia Clínica	pendiente	\N	f	2026-12-08 08:42:36.210367
5	5	2026-12-11	15:30	30	Control	Endodoncia	confirmada	\N	f	2026-12-08 08:42:36.210367
6	6	2026-12-08	16:00	30	Revisión	Operatoria	pendiente	\N	f	2026-12-08 08:42:36.210368
7	3	2026-12-08	09:30	30	Control de encías	Periodoncia	confirmada	\N	f	2026-12-08 08:42:36.210368
8	6	2026-12-08	11:00	30	Evaluación inicial	Historia Clínica	pendiente	\N	t	2026-12-08 08:42:36.210541
9	1	2026-12-03	10:00	30	Consulta	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.210648
10	2	2026-11-29	10:00	30	Consulta	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.210649
11	3	2026-11-25	10:00	30	Consulta	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.210649
12	4	2026-11-21	10:00	30	Consulta	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.21065
13	5	2026-11-17	10:00	30	Consulta	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.21065
14	6	2026-11-13	10:00	30	Consulta	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.21065
15	1	2026-12-17	09:00	30	Control y limpieza dental	Periodoncia	confirmada	\N	f	2026-12-08 08:42:36.210651
16	7	2026-07-11	08:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.222502
17	7	2026-07-18	10:00	30	Limpieza dental	Periodoncia	atendida	\N	f	2026-12-08 08:42:36.222505
18	7	2026-12-09	11:00	30	Control	Periodoncia	confirmada	\N	f	2026-12-08 08:42:36.222642
19	8	2026-07-15	09:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.222768
20	8	2026-07-23	10:30	30	Dolor al comer dulce	Operatoria	atendida	\N	f	2026-12-08 08:42:36.222769
21	8	2026-12-11	11:30	30	Control	Operatoria	pendiente	\N	t	2026-12-08 08:42:36.22285
22	9	2026-07-19	09:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.222924
23	9	2026-07-28	11:00	30	Dolor espontáneo intenso	Endodoncia	atendida	\N	f	2026-12-08 08:42:36.222924
24	10	2026-07-23	10:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.222925
25	10	2026-08-02	11:30	30	Molestia en muela del juicio	Cirugía	atendida	\N	f	2026-12-08 08:42:36.222925
26	10	2026-12-15	14:30	30	Control	Cirugía	pendiente	\N	f	2026-12-08 08:42:36.22301
27	11	2026-07-27	10:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.22307
28	11	2026-08-07	14:00	30	Limpieza dental	Periodoncia	atendida	\N	f	2026-12-08 08:42:36.223071
29	11	2026-12-17	15:00	30	Control	Periodoncia	confirmada	\N	f	2026-12-08 08:42:36.223137
30	12	2026-07-31	11:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.223201
31	12	2026-08-07	14:30	30	Diente fracturado	Prótesis Fija	atendida	\N	f	2026-12-08 08:42:36.223202
32	13	2026-08-04	11:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.223202
33	13	2026-08-12	15:00	30	Control del niño	Odontopediatría	atendida	\N	f	2026-12-08 08:42:36.223203
34	13	2026-12-21	16:00	30	Control	Odontopediatría	confirmada	\N	f	2026-12-08 08:42:36.223342
35	14	2026-08-08	14:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.223403
36	14	2026-08-17	15:30	30	Control del niño	Odontopediatría	atendida	\N	f	2026-12-08 08:42:36.223404
37	14	2026-12-23	16:30	30	Control	Odontopediatría	pendiente	\N	f	2026-12-08 08:42:36.223464
38	15	2026-08-12	14:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.223527
39	15	2026-08-22	16:00	30	Mancha en diente	Operatoria	atendida	\N	f	2026-12-08 08:42:36.223528
40	16	2026-08-16	15:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.223528
41	16	2026-08-27	16:30	30	Sangrado de encías	Periodoncia	atendida	\N	f	2026-12-08 08:42:36.223529
42	16	2026-12-28	09:00	30	Control	Periodoncia	pendiente	\N	t	2026-12-08 08:42:36.223603
43	17	2026-08-20	15:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.223654
44	17	2026-08-27	08:30	30	Limpieza dental	Periodoncia	atendida	\N	f	2026-12-08 08:42:36.223655
45	17	2026-12-09	09:30	30	Control	Periodoncia	confirmada	\N	f	2026-12-08 08:42:36.22375
46	18	2026-08-24	16:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.22381
47	18	2026-09-01	09:00	30	Dolor al comer dulce	Operatoria	atendida	\N	f	2026-12-08 08:42:36.223811
48	19	2026-08-28	16:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.223811
49	19	2026-09-06	09:30	30	Dolor espontáneo intenso	Endodoncia	atendida	\N	f	2026-12-08 08:42:36.223812
50	19	2026-12-14	10:30	30	Control	Endodoncia	confirmada	\N	f	2026-12-08 08:42:36.22389
51	20	2026-09-01	08:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.22394
52	20	2026-09-11	10:00	30	Molestia en muela del juicio	Cirugía	atendida	\N	f	2026-12-08 08:42:36.22394
53	20	2026-12-15	11:00	30	Control	Cirugía	pendiente	\N	t	2026-12-08 08:42:36.223995
54	21	2026-09-05	09:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.224051
55	21	2026-09-16	10:30	30	Limpieza dental	Periodoncia	atendida	\N	f	2026-12-08 08:42:36.224052
56	22	2026-09-09	09:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.224052
57	22	2026-09-16	11:00	30	Control del niño	Odontopediatría	atendida	\N	f	2026-12-08 08:42:36.224053
58	22	2026-12-19	14:00	30	Control	Odontopediatría	pendiente	\N	f	2026-12-08 08:42:36.224121
59	23	2026-09-13	10:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.22417
60	23	2026-09-21	11:30	30	Faltan piezas	Prótesis Removible	atendida	\N	f	2026-12-08 08:42:36.224171
61	23	2026-12-21	14:30	30	Control	Prótesis Removible	confirmada	\N	f	2026-12-08 08:42:36.224227
62	24	2026-09-17	10:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.224284
63	24	2026-09-26	14:00	30	Dientes apiñados	Ortodoncia	atendida	\N	f	2026-12-08 08:42:36.224285
64	25	2026-09-21	11:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.224285
65	25	2026-10-01	14:30	30	Mancha en diente	Operatoria	atendida	\N	f	2026-12-08 08:42:36.224285
66	25	2026-12-25	15:30	30	Control	Operatoria	confirmada	\N	f	2026-12-08 08:42:36.224355
67	26	2026-09-25	11:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.224402
68	26	2026-10-06	15:00	30	Sangrado de encías	Periodoncia	atendida	\N	f	2026-12-08 08:42:36.224403
69	26	2026-12-28	16:00	30	Control	Periodoncia	pendiente	\N	f	2026-12-08 08:42:36.224457
70	27	2026-09-29	14:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.224512
71	27	2026-10-06	15:30	30	Limpieza dental	Periodoncia	atendida	\N	f	2026-12-08 08:42:36.224513
72	28	2026-10-03	14:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.224513
73	28	2026-10-11	16:00	30	Dolor al comer dulce	Operatoria	atendida	\N	f	2026-12-08 08:42:36.224514
74	28	2026-12-11	08:30	30	Control	Operatoria	pendiente	\N	t	2026-12-08 08:42:36.224584
75	29	2026-10-07	15:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.224631
76	29	2026-10-16	16:30	30	Dolor espontáneo intenso	Endodoncia	atendida	\N	f	2026-12-08 08:42:36.224632
77	29	2026-12-14	09:00	30	Control	Endodoncia	confirmada	\N	f	2026-12-08 08:42:36.224709
78	30	2026-10-11	15:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.22477
79	30	2026-10-21	08:30	30	Molestia en muela del juicio	Cirugía	atendida	\N	f	2026-12-08 08:42:36.224771
80	31	2026-10-15	16:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.224772
81	31	2026-10-26	09:00	30	Limpieza dental	Periodoncia	atendida	\N	f	2026-12-08 08:42:36.224772
82	31	2026-12-17	10:00	30	Control	Periodoncia	confirmada	\N	f	2026-12-08 08:42:36.224843
83	32	2026-10-19	16:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.224893
84	32	2026-10-26	09:30	30	Diente fracturado	Prótesis Fija	atendida	\N	f	2026-12-08 08:42:36.224893
85	32	2026-12-19	10:30	30	Control	Prótesis Fija	pendiente	\N	t	2026-12-08 08:42:36.224953
86	33	2026-10-23	08:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.225009
87	33	2026-10-31	10:00	30	Faltan piezas	Prótesis Removible	atendida	\N	f	2026-12-08 08:42:36.22501
88	34	2026-10-27	09:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.225011
89	34	2026-11-05	10:30	30	Dientes apiñados	Ortodoncia	atendida	\N	f	2026-12-08 08:42:36.225011
90	34	2026-12-23	11:30	30	Control	Ortodoncia	pendiente	\N	f	2026-12-08 08:42:36.225084
91	35	2026-10-31	09:30	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.225134
92	35	2026-11-10	11:00	30	Mancha en diente	Operatoria	atendida	\N	f	2026-12-08 08:42:36.225135
93	35	2026-12-25	14:00	30	Control	Operatoria	confirmada	\N	f	2026-12-08 08:42:36.225189
94	36	2026-11-04	10:00	30	Evaluación inicial	Historia Clínica	atendida	\N	f	2026-12-08 08:42:36.225235
95	36	2026-11-15	11:30	30	Sangrado de encías	Periodoncia	atendida	\N	f	2026-12-08 08:42:36.225235
\.


--
-- Data for Name: configuracion; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.configuracion (clave, valor) FROM stdin;
\.


--
-- Data for Name: consentimientos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.consentimientos (id, numero, paciente_id, tratamiento_id, fecha, procedimiento, descripcion, riesgos, alternativas, responsable, responsable_ci, parentesco, aceptado, firmado, creado) FROM stdin;
1	201	10	8	2026-11-17	Exodoncia	Extracción de la pieza dental indicada bajo anestesia local.	Dolor e inflamación postoperatoria, sangrado, infección del alvéolo (alveolitis), parestesia temporal o permanente del labio o lengua, fractura de raíces o de tabla ósea, comunicación bucosinusal en piezas superiores.	Mantener la pieza con controles; tratamiento de conducto si es restaurable.	\N	\N	\N	t	t	2026-12-08 08:42:36.248659
2	202	1	3	2026-11-17	Tratamiento de conducto	Eliminación del tejido pulpar, limpieza, conformación y obturación de los conductos radiculares.	Dolor postoperatorio, fractura de instrumentos dentro del conducto, perforaciones, fractura de la pieza, necesidad de retratamiento o cirugía apical.	Extracción de la pieza dental.	\N	\N	\N	t	t	2026-12-08 08:42:36.249537
\.


--
-- Data for Name: dias_no_laborables; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.dias_no_laborables (id, fecha, motivo) FROM stdin;
1	2026-12-25	Navidad
2	2027-01-01	Año Nuevo
3	2027-01-22	Día del Estado Plurinacional
4	2027-05-01	Día del Trabajo
5	2027-06-21	Año Nuevo Andino Amazónico
6	2027-08-06	Día de la Independencia
\.


--
-- Data for Name: evoluciones; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.evoluciones (id, paciente_id, fecha, pieza, procedimiento, descripcion, indicaciones, creado) FROM stdin;
1	1	2026-12-03	—	Evaluación inicial	Se completa historia clínica y odontograma.	Uso de hilo dental diario.	2026-12-08 08:42:36.210911
2	1	2026-10-09	36	Control endodoncia	Pieza asintomática, sin signos de reinfección.	\N	2026-12-08 08:42:36.210913
3	7	2026-07-11	—	Evaluación inicial	Motivo de consulta: limpieza dental. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225549
4	8	2026-07-15	—	Evaluación inicial	Motivo de consulta: dolor al comer dulce. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.22555
5	9	2026-07-19	—	Evaluación inicial	Motivo de consulta: dolor espontáneo intenso. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.22555
6	10	2026-07-23	—	Evaluación inicial	Motivo de consulta: molestia en muela del juicio. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.22555
7	11	2026-07-27	—	Evaluación inicial	Motivo de consulta: limpieza dental. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225551
8	12	2026-07-31	—	Evaluación inicial	Motivo de consulta: diente fracturado. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225551
9	13	2026-08-04	—	Evaluación inicial	Motivo de consulta: control del niño. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225551
10	14	2026-08-08	—	Evaluación inicial	Motivo de consulta: control del niño. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225552
11	15	2026-08-12	—	Evaluación inicial	Motivo de consulta: mancha en diente. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225552
12	16	2026-08-16	—	Evaluación inicial	Motivo de consulta: sangrado de encías. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225552
13	17	2026-08-20	—	Evaluación inicial	Motivo de consulta: limpieza dental. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225552
14	18	2026-08-24	—	Evaluación inicial	Motivo de consulta: dolor al comer dulce. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225553
15	19	2026-08-28	—	Evaluación inicial	Motivo de consulta: dolor espontáneo intenso. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225553
16	20	2026-09-01	—	Evaluación inicial	Motivo de consulta: molestia en muela del juicio. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225553
17	21	2026-09-05	—	Evaluación inicial	Motivo de consulta: limpieza dental. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225553
18	22	2026-09-09	—	Evaluación inicial	Motivo de consulta: control del niño. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225554
19	23	2026-09-13	—	Evaluación inicial	Motivo de consulta: faltan piezas. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225554
20	24	2026-09-17	—	Evaluación inicial	Motivo de consulta: dientes apiñados. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225554
21	25	2026-09-21	—	Evaluación inicial	Motivo de consulta: mancha en diente. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225554
22	26	2026-09-25	—	Evaluación inicial	Motivo de consulta: sangrado de encías. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225555
23	27	2026-09-29	—	Evaluación inicial	Motivo de consulta: limpieza dental. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225555
24	28	2026-10-03	—	Evaluación inicial	Motivo de consulta: dolor al comer dulce. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225555
25	29	2026-10-07	—	Evaluación inicial	Motivo de consulta: dolor espontáneo intenso. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225555
26	30	2026-10-11	—	Evaluación inicial	Motivo de consulta: molestia en muela del juicio. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225556
27	31	2026-10-15	—	Evaluación inicial	Motivo de consulta: limpieza dental. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225556
28	32	2026-10-19	—	Evaluación inicial	Motivo de consulta: diente fracturado. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225556
29	33	2026-10-23	—	Evaluación inicial	Motivo de consulta: faltan piezas. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225556
30	34	2026-10-27	—	Evaluación inicial	Motivo de consulta: dientes apiñados. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225557
31	35	2026-10-31	—	Evaluación inicial	Motivo de consulta: mancha en diente. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225557
32	36	2026-11-04	—	Evaluación inicial	Motivo de consulta: sangrado de encías. Se registra odontograma y plan de tratamiento.	Cepillado 3 veces al día y uso de hilo dental.	2026-12-08 08:42:36.225557
\.


--
-- Data for Name: fichas_admision; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.fichas_admision (id, numero, paciente_id, fecha, operador, docente, datos, odontograma, creado) FROM stdin;
1	6323	6	2026-11-13	\N	Dr. Andrés Mamani	{"motivo": "Quiero que me limpien los dientes", "enfermedad_actual": "Paciente refiere no presentar odontalgia. Frecuencia de cepillado 1 vez al d\\u00eda.", "estado_fisico": "Bueno", "peso": "78", "temperatura": "36.5", "pulso": "74", "presion": "97/55", "fr": "18", "asimetria": "NO", "cambio_color": "NO", "abultamiento": "NO", "ganglios": "No palpables", "atm_ruidos": "SI", "atm_tipo": "Unilaterales", "atm_obs": "Chasquidos", "mucosa_bucal": "Sin alteraciones aparentes", "mucosa_gingival": "Con alteraciones", "calculos": "NO", "diagnostico": "Patolog\\u00eda periodontal", "area_derivada": ["Periodoncia"]}	{}	2026-12-08 08:42:36.211102
\.


--
-- Data for Name: gastos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.gastos (id, fecha, categoria, descripcion, monto, comprobante, proveedor_id, usuario_id, creado) FROM stdin;
1	2026-12-05	Alquiler	Alquiler del consultorio	1080	F-20261201	\N	1	2026-12-08 08:42:36.243503
2	2026-11-05	Alquiler	Alquiler del consultorio	1200	F-20261101	\N	1	2026-12-08 08:42:36.243506
3	2026-11-09	Servicios básicos	Energía eléctrica y agua	234	F-20261102	\N	1	2026-12-08 08:42:36.243506
4	2026-11-13	Servicios básicos	Internet y telefonía	157.5	F-20261103	\N	1	2026-12-08 08:42:36.243507
5	2026-11-17	Insumos	Compra de materiales dentales	456	F-20261104	1	1	2026-12-08 08:42:36.243507
6	2026-11-21	Laboratorio dental	Trabajos de laboratorio (coronas y prótesis)	495	F-20261105	3	1	2026-12-08 08:42:36.243507
7	2026-10-05	Alquiler	Alquiler del consultorio	1320	F-20261001	\N	1	2026-12-08 08:42:36.243508
8	2026-10-09	Servicios básicos	Energía eléctrica y agua	260	F-20261002	\N	1	2026-12-08 08:42:36.243508
9	2026-10-13	Servicios básicos	Internet y telefonía	135	F-20261003	\N	1	2026-12-08 08:42:36.243508
10	2026-10-17	Insumos	Compra de materiales dentales	504	F-20261004	1	1	2026-12-08 08:42:36.243508
11	2026-10-21	Laboratorio dental	Trabajos de laboratorio (coronas y prótesis)	427.5	F-20261005	3	1	2026-12-08 08:42:36.243509
12	2026-09-05	Alquiler	Alquiler del consultorio	1140	F-20260901	\N	1	2026-12-08 08:42:36.243509
13	2026-09-09	Servicios básicos	Energía eléctrica y agua	286	F-20260902	\N	1	2026-12-08 08:42:36.243509
14	2026-09-13	Servicios básicos	Internet y telefonía	150	F-20260903	\N	1	2026-12-08 08:42:36.243509
15	2026-09-17	Insumos	Compra de materiales dentales	432	F-20260904	1	1	2026-12-08 08:42:36.24351
16	2026-09-21	Laboratorio dental	Trabajos de laboratorio (coronas y prótesis)	472.5	F-20260905	3	1	2026-12-08 08:42:36.24351
17	2026-08-05	Alquiler	Alquiler del consultorio	1260	F-20260801	\N	1	2026-12-08 08:42:36.24351
18	2026-08-09	Servicios básicos	Energía eléctrica y agua	247	F-20260802	\N	1	2026-12-08 08:42:36.24351
19	2026-08-13	Servicios básicos	Internet y telefonía	165	F-20260803	\N	1	2026-12-08 08:42:36.243511
20	2026-08-17	Insumos	Compra de materiales dentales	480	F-20260804	1	1	2026-12-08 08:42:36.243511
21	2026-08-21	Laboratorio dental	Trabajos de laboratorio (coronas y prótesis)	405	F-20260805	3	1	2026-12-08 08:42:36.243511
22	2026-07-05	Alquiler	Alquiler del consultorio	1080	F-20260701	\N	1	2026-12-08 08:42:36.243511
23	2026-07-09	Servicios básicos	Energía eléctrica y agua	273	F-20260702	\N	1	2026-12-08 08:42:36.243512
24	2026-07-13	Servicios básicos	Internet y telefonía	142.5	F-20260703	\N	1	2026-12-08 08:42:36.243512
25	2026-07-17	Insumos	Compra de materiales dentales	528	F-20260704	1	1	2026-12-08 08:42:36.243512
26	2026-07-21	Laboratorio dental	Trabajos de laboratorio (coronas y prótesis)	450	F-20260705	3	1	2026-12-08 08:42:36.243512
\.


--
-- Data for Name: historias; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.historias (id, numero, paciente_id, fecha, area, operador, docente, datos, odontograma, creado, actualizado) FROM stdin;
1	3139	1	2026-12-03	Historia Clínica	Univ. J. Condori	Dr. Andrés Mamani	{"motivo": "Control y limpieza dental", "enfermedad_actual": "Paciente refiere sensibilidad al fr\\u00edo en pieza 16 desde hace dos semanas. Cepillado 2 veces al d\\u00eda.", "ap": {"0": {"sn": "NO", "obs": "", "fam": ""}, "2": {"sn": "NO", "obs": "", "fam": "Madre hipertensa"}}, "preguntas": {"1": {"sn": "NO", "obs": ""}}, "estado_salud": "Bueno", "estado_nutricional": "Normal", "hidratacion": "Normohidrataci\\u00f3n", "peso": "58", "talla": "1.60", "temperatura": "36.5", "pulso": "72", "presion": "120/80", "fr": "18", "perfil": "Recto", "higiene": "Regular", "alergia_anestesia": "NO", "dieta": ["Balanceada"], "gl_0": "Permeable", "gl_1": "Permeable", "gl_2": "Permeable", "gl_3": "Permeable", "diagnostico": "Caries dental en pieza 16 (oclusal y mesial). Gingivitis leve asociada a placa.", "plan": "Profilaxis y destartraje. Restauraci\\u00f3n con resina en pieza 16. Control en 6 meses.", "derivacion": ["Periodoncia", "Operatoria"]}	{"16": {"estado": "", "caras": {"O": "caries", "M": "caries"}, "obs": "Caries oclusal profunda"}, "26": {"estado": "", "caras": {"O": "obturado"}, "obs": ""}, "36": {"estado": "endodoncia", "caras": {"O": "obturado", "D": "obturado"}, "obs": "Tratamiento de conducto 2024"}, "46": {"estado": "corona", "caras": {}, "obs": ""}, "18": {"estado": "ausente", "caras": {}, "obs": ""}, "38": {"estado": "extraccion", "caras": {}, "obs": "Tercer molar semi-incluido"}, "14": {"estado": "", "caras": {"V": "sellante"}, "obs": ""}}	2026-12-08 08:42:36.211306	2026-12-08 08:42:36.211307
\.


--
-- Data for Name: insumos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.insumos (id, codigo, nombre, categoria, unidad, stock, stock_minimo, costo_unitario, vencimiento, proveedor_id, activo, creado) FROM stdin;
1	RES-A2	Resina compuesta A2 (jeringa 4 g)	Material de restauración	jeringa	8	4	95	2028-01-12	1	t	2026-12-08 08:42:36.235405
2	RES-A3	Resina compuesta A3 (jeringa 4 g)	Material de restauración	jeringa	3	4	95	2027-12-23	1	t	2026-12-08 08:42:36.235408
3	ADH-01	Adhesivo universal 5 ml	Material de restauración	frasco	2	1	320	2027-10-04	1	t	2026-12-08 08:42:36.235408
4	ACI-37	Ácido grabador 37 %	Material de restauración	jeringa	6	3	35	2027-06-26	2	t	2026-12-08 08:42:36.235408
5	ION-01	Ionómero de vidrio	Material de restauración	kit	2	1	260	2027-01-22	2	t	2026-12-08 08:42:36.235409
6	LID-2	Lidocaína 2 % con epinefrina	Anestésicos	cartucho	120	50	4.5	2027-01-27	2	t	2026-12-08 08:42:36.235409
7	MEP-3	Mepivacaína 3 % sin vasoconstrictor	Anestésicos	cartucho	30	20	6	2027-08-05	2	t	2026-12-08 08:42:36.235409
8	AGU-27	Agujas dentales 27G	Descartables	unidad	90	50	1.2	2028-11-07	4	t	2026-12-08 08:42:36.235409
9	GUA-M	Guantes de nitrilo talla M	Bioseguridad	caja	4	5	65	2029-05-26	4	t	2026-12-08 08:42:36.23541
10	BAR-01	Barbijos tricapa	Bioseguridad	caja	10	4	30	2029-05-26	4	t	2026-12-08 08:42:36.23541
11	EYE-01	Eyectores de saliva	Descartables	paquete	7	3	18	\N	4	t	2026-12-08 08:42:36.23541
12	LIM-25	Limas K 25 mm (#15-40)	Endodoncia	caja	5	2	85	\N	1	t	2026-12-08 08:42:36.235411
13	GUT-01	Conos de gutapercha surtidos	Endodoncia	caja	3	2	70	\N	1	t	2026-12-08 08:42:36.235411
14	HIP-25	Hipoclorito de sodio 2,5 %	Endodoncia	frasco	1	2	25	2027-05-07	2	t	2026-12-08 08:42:36.235411
15	PEL-RX	Películas radiográficas periapicales	Radiología	caja	2	1	210	2026-12-28	1	t	2026-12-08 08:42:36.235412
\.


--
-- Data for Name: medicamentos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.medicamentos (id, nombre, presentacion, concentracion, grupo, dosis_sugerida, activo) FROM stdin;
1	Ibuprofeno	Tabletas	400 mg	Antiinflamatorio (AINE)	1 tableta cada 8 horas por 3 días	t
2	Ibuprofeno	Suspensión	100 mg/5 ml	Antiinflamatorio (AINE)	Según peso, cada 8 horas por 3 días	t
3	Paracetamol	Tabletas	500 mg	Analgésico	1 tableta cada 6 horas por 3 días	t
4	Ketorolaco	Tabletas	10 mg	Analgésico	1 tableta cada 8 horas por 2 días	t
5	Diclofenaco sódico	Tabletas	50 mg	Antiinflamatorio (AINE)	1 tableta cada 8 horas por 3 días	t
6	Amoxicilina	Cápsulas	500 mg	Antibiótico	1 cápsula cada 8 horas por 7 días	t
7	Amoxicilina + ácido clavulánico	Tabletas	875/125 mg	Antibiótico	1 tableta cada 12 horas por 7 días	t
8	Clindamicina	Cápsulas	300 mg	Antibiótico	1 cápsula cada 8 horas por 7 días	t
9	Azitromicina	Tabletas	500 mg	Antibiótico	1 tableta cada 24 horas por 3 días	t
10	Metronidazol	Tabletas	500 mg	Antibiótico	1 tableta cada 8 horas por 7 días	t
11	Clorhexidina	Colutorio	0,12 %	Antiséptico bucal	15 ml cada 12 horas por 7 días	t
12	Dexametasona	Tabletas	4 mg	Corticoide	1 tableta cada 24 horas por 3 días	t
13	Nistatina	Suspensión	100 000 UI/ml	Antifúngico	5 ml cada 6 horas por 7 días	t
14	Aciclovir	Crema	5 %	Antiviral	Aplicar cada 4 horas por 5 días	t
\.


--
-- Data for Name: movimientos_inventario; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.movimientos_inventario (id, insumo_id, tipo, cantidad, stock_resultante, costo_unitario, motivo, paciente_id, usuario_id, fecha) FROM stdin;
1	1	entrada	8	8	95	Stock inicial	\N	1	2026-10-24 08:42:36.233315
2	2	entrada	5	5	95	Stock inicial	\N	1	2026-10-24 08:42:36.233414
3	2	salida	2	3	\N	Uso en consulta	2	2	2026-11-29 07:42:36.233447
4	3	entrada	6	6	320	Stock inicial	\N	1	2026-10-24 08:42:36.233505
5	3	salida	4	2	\N	Uso en consulta	3	2	2026-11-30 06:42:36.233535
6	4	entrada	12	12	35	Stock inicial	\N	1	2026-10-24 08:42:36.233589
7	4	salida	6	6	\N	Uso en consulta	4	2	2026-12-01 05:42:36.233617
8	5	entrada	2	2	260	Stock inicial	\N	1	2026-10-24 08:42:36.233666
9	6	entrada	122	122	4.5	Stock inicial	\N	1	2026-10-24 08:42:36.233773
10	6	salida	2	120	\N	Uso en consulta	6	2	2026-12-03 03:42:36.233803
11	7	entrada	34	34	6	Stock inicial	\N	1	2026-10-24 08:42:36.233852
12	7	salida	4	30	\N	Uso en consulta	1	2	2026-12-04 02:42:36.233879
13	8	entrada	96	96	1.2	Stock inicial	\N	1	2026-10-24 08:42:36.233932
14	8	salida	6	90	\N	Uso en consulta	2	2	2026-11-28 01:42:36.23396
15	9	entrada	4	4	65	Stock inicial	\N	1	2026-10-24 08:42:36.234012
16	10	entrada	12	12	30	Stock inicial	\N	1	2026-10-24 08:42:36.234065
17	10	salida	2	10	\N	Uso en consulta	4	2	2026-11-29 23:42:36.234091
18	11	entrada	11	11	18	Stock inicial	\N	1	2026-10-24 08:42:36.234142
19	11	salida	4	7	\N	Uso en consulta	5	2	2026-11-30 22:42:36.234169
20	12	entrada	11	11	85	Stock inicial	\N	1	2026-10-24 08:42:36.234219
21	12	salida	6	5	\N	Uso en consulta	6	2	2026-12-01 21:42:36.234245
22	13	entrada	3	3	70	Stock inicial	\N	1	2026-10-24 08:42:36.234291
23	14	entrada	3	3	25	Stock inicial	\N	1	2026-10-24 08:42:36.234341
24	14	salida	2	1	\N	Uso en consulta	2	2	2026-12-03 19:42:36.234371
25	15	entrada	6	6	210	Stock inicial	\N	1	2026-10-24 08:42:36.23442
26	15	salida	4	2	\N	Uso en consulta	3	2	2026-11-27 18:42:36.234446
\.


--
-- Data for Name: notificaciones; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.notificaciones (id, usuario_id, titulo, mensaje, url, icono, leida, fecha) FROM stdin;
1	2	Nueva solicitud de cita	Pablo Lima · hoy 11:00	/doctor/solicitudes	bi-calendar-plus	f	2026-12-08 08:02:36.250924
2	1	Stock bajo	Resina compuesta A3: quedan 3 jeringas	/gestion/inventario?filtro=bajo	bi-box-seam	f	2026-12-08 06:42:36.250956
3	3	Nueva receta	Receta N° 501 con 2 medicamento(s)	/paciente/recetas	bi-capsule	f	2026-12-03 08:42:36.25099
4	3	Tu cita fue confirmada	Control y limpieza dental	/paciente/citas	bi-calendar-check	f	2026-12-07 08:42:36.250999
\.


--
-- Data for Name: odontogramas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.odontogramas (id, paciente_id, datos, desdentado_total, observaciones, actualizado) FROM stdin;
1	1	{"16": {"estado": "", "caras": {"O": "caries", "M": "caries"}, "obs": "Caries oclusal profunda"}, "26": {"estado": "", "caras": {"O": "obturado"}, "obs": ""}, "36": {"estado": "endodoncia", "caras": {"O": "obturado", "D": "obturado"}, "obs": "Tratamiento de conducto 2024"}, "46": {"estado": "corona", "caras": {}, "obs": ""}, "18": {"estado": "ausente", "caras": {}, "obs": ""}, "38": {"estado": "extraccion", "caras": {}, "obs": "Tercer molar semi-incluido"}, "14": {"estado": "", "caras": {"V": "sellante"}, "obs": ""}}	f	Higiene regular. Control en 6 meses.	2026-12-08 08:42:36.211454
\.


--
-- Data for Name: pacientes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.pacientes (id, usuario_id, nombres, apellidos, ci, fecha_nacimiento, sexo, estado_civil, grado_instruccion, ocupacion, direccion, telefono, emergencia_contacto, emergencia_telefono, activo, creado) FROM stdin;
1	3	Ana	Flores	4567214	1992-03-14	F	Soltera	Universitario	Contadora	El Alto, zona Villa Esperanza	71234210	Familiar directo	70011223	t	2026-12-08 08:42:36.207185
2	\N	Carlos	Rojas	5521582	1985-07-02	M	Casado	Técnico	Electricista	El Alto, zona Villa Esperanza	71891183	Familiar directo	70011223	t	2026-12-08 08:42:36.207187
3	\N	Elena	Quispe	6012039	1978-11-20	F	Casada	Secundaria	Comerciante	El Alto, zona Villa Esperanza	62453021	Familiar directo	70011223	t	2026-12-08 08:42:36.207187
4	\N	Mateo	Vargas	7311761	2001-05-09	M	Soltero	Universitario	Estudiante	El Alto, zona Villa Esperanza	77219904	Familiar directo	70011223	t	2026-12-08 08:42:36.207188
5	\N	Lucía	Soto	8122443	1996-01-30	F	Soltera	Universitario	Diseñadora	El Alto, zona Villa Esperanza	63355821	Familiar directo	70011223	t	2026-12-08 08:42:36.207188
6	\N	Pablo	Lima	3920887	1969-09-12	M	Casado	Primaria	Sastre	El Alto, zona Villa Esperanza	71122652	Familiar directo	70011223	t	2026-12-08 08:42:36.207189
7	\N	María José	Mamani Choque	6834512	1990-04-18	F	Casada	Universitario	Profesora	El Alto, zona 16 de Julio	71548823	Familiar directo	73288451	t	2026-05-22 00:00:00
8	\N	Jorge Luis	Condori Apaza	5938471	1983-08-25	M	Casado	Técnico	Mecánico	El Alto, Ciudad Satélite	72019934	Familiar directo	74399102	t	2026-05-28 00:00:00
9	\N	Rosa	Huanca Laura	4721093	1975-02-03	F	Casada	Secundaria	Comerciante	El Alto, zona Ballivián	67012245	Familiar directo	75422107	t	2026-06-03 00:00:00
10	\N	Diego	Ticona Patzi	9012387	2003-10-11	M	Soltero	Universitario	Estudiante	El Alto, Villa Adela	77654410	Familiar directo	70144567	t	2026-06-09 00:00:00
11	\N	Gabriela	Choque Ramos	8456721	1998-06-22	F	Soltera	Universitario	Enfermera	La Paz, Miraflores	73390018	Familiar directo	78100933	t	2026-06-15 00:00:00
12	\N	Fernando	Aruquipa Limachi	4398210	1972-12-09	M	Casado	Secundaria	Chofer	El Alto, Río Seco	71876601	Familiar directo	71066781	t	2026-06-21 00:00:00
13	\N	Valentina	Quispe Mamani	13254876	2016-03-15	F	Soltera	Primaria	Estudiante	El Alto, Villa Esperanza	70122334	Familiar directo	74332210	t	2026-06-27 00:00:00
14	\N	Sebastián	Callisaya Ticona	13987102	2014-09-01	M	Soltero	Primaria	Estudiante	El Alto, Senkata	70122335	Familiar directo	75332210	t	2026-07-03 00:00:00
15	\N	Patricia	Gutiérrez Flores	5123987	1987-01-27	F	Divorciada	Universitario	Abogada	La Paz, Sopocachi	72589014	Familiar directo	74109852	t	2026-07-09 00:00:00
16	\N	Juan Carlos	Alanoca Mendoza	3876520	1966-05-30	M	Casado	Primaria	Albañil	El Alto, zona Rosas Pampa	67345589	Familiar directo	79855437	t	2026-07-15 00:00:00
17	\N	Carmen	Nina Calle	4987123	1980-07-14	F	Casada	Secundaria	Ama de casa	El Alto, Villa Dolores	71203367	Familiar directo	77633021	t	2026-07-21 00:00:00
18	\N	Luis Fernando	Poma Quisbert	7654398	1995-11-05	M	Soltero	Universitario	Ingeniero	El Alto, Ciudad Satélite	76091123	Familiar directo	73211906	t	2026-07-27 00:00:00
19	\N	Daniela	Vargas Copa	8890231	2000-02-19	F	Soltera	Universitario	Estudiante	El Alto, Villa Esperanza	77812290	Familiar directo	70922187	t	2026-08-02 00:00:00
20	\N	Ricardo	Mendoza Cruz	4210987	1970-04-08	M	Casado	Técnico	Carpintero	El Alto, zona Los Andes	71456678	Familiar directo	78766541	t	2026-08-08 00:00:00
21	\N	Silvia	Torrez Huanca	6098345	1988-09-29	F	Casada	Universitario	Secretaria	La Paz, Villa Fátima	72234451	Familiar directo	71544322	t	2026-08-14 00:00:00
22	\N	Mateo Andrés	Limachi Yujra	14321098	2018-06-12	M	Soltero	Inicial	—	El Alto, Villa Adela	70988112	Familiar directo	72118890	t	2026-08-20 00:00:00
23	\N	Isabel	Apaza Chura	3567219	1962-01-21	F	Viuda	Primaria	Comerciante	El Alto, zona 12 de Octubre	67890012	Familiar directo	72100987	t	2026-08-26 00:00:00
24	\N	Óscar	Quisbert Mamani	5789034	1984-03-03	M	Casado	Secundaria	Policía	El Alto, Río Seco	73345567	Familiar directo	77655433	t	2026-09-01 00:00:00
25	\N	Camila	Rojas Chambi	9345761	2005-08-17	F	Soltera	Secundaria	Estudiante	El Alto, Senkata	77001234	Familiar directo	74321007	t	2026-09-07 00:00:00
26	\N	Hugo	Chambi Tola	3012874	1958-10-02	M	Casado	Primaria	Jubilado	El Alto, Villa Esperanza	71190087	Familiar directo	77800911	t	2026-09-13 00:00:00
27	\N	Paola	Yujra Callisaya	7120938	1993-12-24	F	Casada	Universitario	Contadora	El Alto, Ciudad Satélite	72678890	Familiar directo	70988762	t	2026-09-19 00:00:00
28	\N	Miguel Ángel	Copa Nina	6543217	1989-05-16	M	Soltero	Técnico	Electricista	La Paz, Villa San Antonio	76543398	Familiar directo	78933456	t	2026-09-25 00:00:00
29	\N	Lizeth	Laura Poma	8012376	1997-07-07	F	Soltera	Universitario	Psicóloga	El Alto, zona Ballivián	73987765	Familiar directo	75677893	t	2026-10-01 00:00:00
30	\N	Ramiro	Tola Gutiérrez	4456102	1976-11-13	M	Casado	Secundaria	Panadero	El Alto, Villa Dolores	71672239	Familiar directo	79322761	t	2026-10-07 00:00:00
31	\N	Sofía	Cruz Alanoca	13765409	2012-04-25	F	Soltera	Primaria	Estudiante	El Alto, Villa Esperanza	70345598	Familiar directo	78955430	t	2026-10-13 00:00:00
32	\N	Wilson	Patzi Torrez	5302198	1981-02-10	M	Casado	Universitario	Docente	El Alto, zona 16 de Julio	72456612	Familiar directo	72166542	t	2026-10-19 00:00:00
33	\N	Verónica	Chura Aruquipa	6678120	1991-09-08	F	Casada	Técnico	Cosmetóloga	El Alto, Villa Adela	76219980	Familiar directo	70899126	t	2026-10-25 00:00:00
34	\N	Alejandro	Ramos Quispe	8567342	1999-01-03	M	Soltero	Universitario	Estudiante	La Paz, Obrajes	77345521	Familiar directo	71255437	t	2026-10-31 00:00:00
35	\N	Norma	Calle Condori	3789012	1968-06-19	F	Casada	Primaria	Artesana	El Alto, Senkata	67123390	Familiar directo	70933217	t	2026-11-06 00:00:00
36	\N	Kevin	Mamani Huanca	9876123	2007-12-01	M	Soltero	Secundaria	Estudiante	El Alto, Río Seco	77890034	Familiar directo	74300987	t	2026-11-12 00:00:00
\.


--
-- Data for Name: pagos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.pagos (id, numero, paciente_id, tratamiento_id, fecha, monto, metodo, concepto, anulado, motivo_anulacion, registrado_por, creado) FROM stdin;
1	1001	1	1	2026-12-05	75	efectivo	Profilaxis y destartraje	f	\N	1	2026-12-08 08:42:36.238942
2	1002	1	3	2026-11-25	600	efectivo	Tratamiento de conducto	f	\N	1	2026-12-08 08:42:36.238945
3	1003	7	5	2026-11-15	150	tarjeta	Profilaxis y destartraje	f	\N	1	2026-12-08 08:42:36.238946
4	1004	8	6	2026-11-10	90	efectivo	Restauración con resina	f	\N	1	2026-12-08 08:42:36.238946
5	1005	10	8	2026-10-31	350	efectivo	Exodoncia de tercer molar	f	\N	1	2026-12-08 08:42:36.238946
6	1006	11	9	2026-10-26	75	transferencia	Profilaxis y destartraje	f	\N	1	2026-12-08 08:42:36.238947
7	1007	13	11	2026-10-16	120	efectivo	Aplicación de flúor y sellantes	f	\N	1	2026-12-08 08:42:36.238947
8	1008	14	12	2026-10-11	60	qr	Aplicación de flúor y sellantes	f	\N	1	2026-12-08 08:42:36.238947
9	1009	16	14	2026-10-01	250	transferencia	Raspado y alisado radicular	f	\N	1	2026-12-08 08:42:36.238948
10	1010	17	15	2026-09-26	75	tarjeta	Profilaxis y destartraje	f	\N	1	2026-12-08 08:42:36.238948
11	1011	19	17	2026-09-16	600	qr	Tratamiento de conducto	f	\N	1	2026-12-08 08:42:36.238948
12	1012	20	18	2026-09-11	175	efectivo	Exodoncia de tercer molar	f	\N	1	2026-12-08 08:42:36.238948
13	1013	22	20	2026-09-01	120	tarjeta	Aplicación de flúor y sellantes	f	\N	1	2026-12-08 08:42:36.238949
14	1014	23	21	2026-08-27	360	efectivo	Prótesis parcial removible	f	\N	1	2026-12-08 08:42:36.238949
15	1015	25	23	2026-08-17	80	efectivo	Sellante de fosas y fisuras	f	\N	1	2026-12-08 08:42:36.238949
16	1016	26	24	2026-08-12	125	transferencia	Raspado y alisado radicular	f	\N	1	2026-12-08 08:42:36.23895
17	1017	28	26	2026-08-02	180	efectivo	Restauración con resina	f	\N	1	2026-12-08 08:42:36.23895
18	1018	29	27	2026-07-28	300	qr	Tratamiento de conducto	f	\N	1	2026-12-08 08:42:36.23895
19	1019	31	29	2026-07-18	150	transferencia	Profilaxis y destartraje	f	\N	1	2026-12-08 08:42:36.238951
20	1020	32	30	2026-07-13	450	tarjeta	Corona metal-cerámica	f	\N	1	2026-12-08 08:42:36.238951
21	1021	34	32	2026-07-03	2750	qr	Ortodoncia con brackets metálicos (cuota 1)	f	\N	1	2026-12-08 08:42:36.238951
22	1022	34	32	2026-11-30	2750	efectivo	Ortodoncia con brackets metálicos (cuota 2)	f	\N	1	2026-12-08 08:42:36.238951
23	1023	35	33	2026-06-28	40	efectivo	Sellante de fosas y fisuras	f	\N	1	2026-12-08 08:42:36.238952
24	1024	7	\N	2026-07-11	50	qr	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241094
25	1025	8	\N	2026-07-15	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241098
26	1026	9	\N	2026-07-19	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241098
27	1027	10	\N	2026-07-23	50	qr	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241098
28	1028	11	\N	2026-07-27	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241099
29	1029	12	\N	2026-07-31	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241099
30	1030	13	\N	2026-08-04	50	qr	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.2411
31	1031	14	\N	2026-08-08	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.2411
32	1032	15	\N	2026-08-12	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.2411
33	1033	16	\N	2026-08-16	50	qr	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241101
34	1034	17	\N	2026-08-20	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241101
35	1035	18	\N	2026-08-24	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241101
36	1036	19	\N	2026-08-28	50	qr	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241102
37	1037	20	\N	2026-09-01	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241102
38	1038	21	\N	2026-09-05	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241102
39	1039	22	\N	2026-09-09	50	qr	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241103
40	1040	23	\N	2026-09-13	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241103
41	1041	24	\N	2026-09-17	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241103
42	1042	25	\N	2026-09-21	50	qr	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241103
43	1043	26	\N	2026-09-25	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241104
44	1044	27	\N	2026-09-29	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241104
45	1045	28	\N	2026-10-03	50	qr	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241104
46	1046	29	\N	2026-10-07	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241105
47	1047	30	\N	2026-10-11	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241105
48	1048	31	\N	2026-10-15	50	qr	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241105
49	1049	32	\N	2026-10-19	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241105
50	1050	33	\N	2026-10-23	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241106
51	1051	34	\N	2026-10-27	50	qr	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241106
52	1052	35	\N	2026-10-31	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241106
53	1053	36	\N	2026-11-04	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241107
54	1054	6	\N	2026-11-13	50	qr	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241107
55	1055	5	\N	2026-11-17	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241107
56	1056	4	\N	2026-11-21	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241108
57	1057	3	\N	2026-11-25	50	qr	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241108
58	1058	2	\N	2026-11-29	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241109
59	1059	1	\N	2026-12-03	50	efectivo	Consulta y evaluación inicial	f	\N	1	2026-12-08 08:42:36.241109
\.


--
-- Data for Name: proveedores; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.proveedores (id, nombre, nit, contacto, telefono, email, direccion, rubro, activo, creado) FROM stdin;
1	Depósito Dental Illimani	1023456019	Marcela Quispe	2-2456789	ventas@illimani.bo	Calle Comercio 455, La Paz	Depósito dental	t	2026-12-08 08:42:36.232247
2	DentalMed Bolivia S.R.L.	2034567011	Jorge Rivero	71567890	pedidos@dentalmed.bo	Av. 6 de Marzo 1200, El Alto	Depósito dental	t	2026-12-08 08:42:36.23225
3	Laboratorio Dental Andino	4012398015	Téc. Rubén Mamani	72098765	lab.andino@gmail.com	Ciudad Satélite, El Alto	Laboratorio de prótesis	t	2026-12-08 08:42:36.232251
4	Bioseguridad Total	5098712013	Lucía Paredes	2-2812233	contacto@biototal.bo	Av. Juan Pablo II 3021, El Alto	Descartables y bioseguridad	t	2026-12-08 08:42:36.232251
\.


--
-- Data for Name: receta_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.receta_items (id, receta_id, medicamento_id, medicamento, dosis, frecuencia, duracion, via, cantidad) FROM stdin;
1	1	\N	Clorhexidina 0,12 % Colutorio	15 ml	cada 12 h	7 días	Enjuague	1 frasco
2	1	\N	Ibuprofeno 400 mg Tabletas	1 tableta	cada 8 h	3 días	Oral	9
3	2	\N	Amoxicilina 500 mg Cápsulas	1 cápsula	cada 8 h	7 días	Oral	21
4	2	\N	Ketorolaco 10 mg Tabletas	1 tableta	cada 8 h	2 días	Oral	6
5	2	\N	Dexametasona 4 mg Tabletas	1 tableta	cada 24 h	3 días	Oral	3
6	3	\N	Ibuprofeno 400 mg Tabletas	1 tableta	cada 8 h	3 días	Oral	9
\.


--
-- Data for Name: recetas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.recetas (id, numero, paciente_id, doctor_id, fecha, diagnostico, indicaciones, creado) FROM stdin;
1	501	1	2	2026-12-03	Gingivitis leve asociada a placa. Caries en pieza 16.	Cepillado 3 veces al día con técnica de Bass. Uso de hilo dental. No ingerir alimentos 30 min después del enjuague.	2026-12-08 08:42:36.246923
2	502	10	2	2026-11-18	Exodoncia de tercer molar inferior.	Frío local las primeras 24 h. Dieta blanda y fría. No escupir ni usar bombilla. No fumar.	2026-12-08 08:42:36.246926
3	503	9	2	2026-11-03	Pulpitis irreversible sintomática.	Evitar masticar del lado tratado hasta colocar la restauración definitiva.	2026-12-08 08:42:36.246926
\.


--
-- Data for Name: servicios; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.servicios (id, codigo, nombre, area, precio, sesiones, duracion, descripcion, activo, creado) FROM stdin;
1	CON-01	Consulta y evaluación inicial	Historia Clínica	50	1	30	\N	t	2026-12-08 08:42:36.230212
2	CON-02	Radiografía periapical	Historia Clínica	40	1	15	\N	t	2026-12-08 08:42:36.230214
3	PER-01	Profilaxis y destartraje	Periodoncia	150	2	45	\N	t	2026-12-08 08:42:36.230214
4	PER-02	Raspado y alisado radicular (por cuadrante)	Periodoncia	250	2	60	\N	t	2026-12-08 08:42:36.230215
5	PER-03	Gingivectomía	Periodoncia	400	1	60	\N	t	2026-12-08 08:42:36.230215
6	OPE-01	Restauración con resina (1 cara)	Operatoria	150	1	45	\N	t	2026-12-08 08:42:36.230216
7	OPE-02	Restauración con resina (2 o más caras)	Operatoria	200	1	60	\N	t	2026-12-08 08:42:36.230216
8	OPE-03	Sellante de fosas y fisuras	Operatoria	80	1	20	\N	t	2026-12-08 08:42:36.230216
9	OPE-04	Blanqueamiento dental	Operatoria	900	2	60	\N	t	2026-12-08 08:42:36.230216
10	END-01	Tratamiento de conducto (unirradicular)	Endodoncia	450	2	60	\N	t	2026-12-08 08:42:36.230217
11	END-02	Tratamiento de conducto (multirradicular)	Endodoncia	600	3	90	\N	t	2026-12-08 08:42:36.230217
12	CIR-01	Exodoncia simple	Cirugía	120	1	30	\N	t	2026-12-08 08:42:36.230217
13	CIR-02	Exodoncia de tercer molar	Cirugía	350	1	60	\N	t	2026-12-08 08:42:36.230218
14	PED-01	Aplicación de flúor y sellantes (niños)	Odontopediatría	120	1	30	\N	t	2026-12-08 08:42:36.230218
15	PED-02	Pulpotomía en pieza temporal	Odontopediatría	180	1	45	\N	t	2026-12-08 08:42:36.230218
16	PFI-01	Corona metal-cerámica	Prótesis Fija	900	3	60	\N	t	2026-12-08 08:42:36.230219
17	PFI-02	Corona de zirconio	Prótesis Fija	1600	3	60	\N	t	2026-12-08 08:42:36.230219
18	PRE-01	Prótesis parcial removible	Prótesis Removible	1200	4	45	\N	t	2026-12-08 08:42:36.230219
19	PRE-02	Prótesis total (por arcada)	Prótesis Removible	1500	5	45	\N	t	2026-12-08 08:42:36.23022
20	ORT-01	Ortodoncia con brackets metálicos	Ortodoncia	5500	24	30	\N	t	2026-12-08 08:42:36.23022
21	ORT-02	Control mensual de ortodoncia	Ortodoncia	150	1	30	\N	t	2026-12-08 08:42:36.23022
\.


--
-- Data for Name: tratamientos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.tratamientos (id, paciente_id, area, pieza, descripcion, estado, sesiones, costo, creado) FROM stdin;
1	1	Periodoncia	—	Profilaxis y destartraje	en_curso	2	150	2026-12-08 08:42:36.211619
2	1	Operatoria	16	Restauración con resina (O-M)	planificado	1	200	2026-12-08 08:42:36.21162
3	1	Endodoncia	36	Tratamiento de conducto	completado	3	600	2026-12-08 08:42:36.21162
4	6	Periodoncia	—	Raspado y alisado radicular	planificado	2	250	2026-12-08 08:42:36.21162
5	7	Periodoncia	—	Profilaxis y destartraje	completado	2	150	2026-12-08 08:42:36.226102
6	8	Operatoria	26	Restauración con resina	en_curso	1	180	2026-12-08 08:42:36.226104
7	9	Endodoncia	46	Tratamiento de conducto	planificado	3	600	2026-12-08 08:42:36.226104
8	10	Cirugía	38	Exodoncia de tercer molar	completado	1	350	2026-12-08 08:42:36.226104
9	11	Periodoncia	—	Profilaxis y destartraje	en_curso	2	150	2026-12-08 08:42:36.226104
10	12	Prótesis Fija	21	Corona metal-cerámica	planificado	3	900	2026-12-08 08:42:36.226105
11	13	Odontopediatría	—	Aplicación de flúor y sellantes	completado	1	120	2026-12-08 08:42:36.226105
12	14	Odontopediatría	—	Aplicación de flúor y sellantes	en_curso	1	120	2026-12-08 08:42:36.226105
13	15	Operatoria	36	Sellante de fosas y fisuras	planificado	1	80	2026-12-08 08:42:36.226105
14	16	Periodoncia	—	Raspado y alisado radicular	completado	2	250	2026-12-08 08:42:36.226106
15	17	Periodoncia	—	Profilaxis y destartraje	en_curso	2	150	2026-12-08 08:42:36.226106
16	18	Operatoria	26	Restauración con resina	planificado	1	180	2026-12-08 08:42:36.226106
17	19	Endodoncia	46	Tratamiento de conducto	completado	3	600	2026-12-08 08:42:36.226106
18	20	Cirugía	38	Exodoncia de tercer molar	en_curso	1	350	2026-12-08 08:42:36.226107
19	21	Periodoncia	—	Profilaxis y destartraje	planificado	2	150	2026-12-08 08:42:36.226107
20	22	Odontopediatría	—	Aplicación de flúor y sellantes	completado	1	120	2026-12-08 08:42:36.226107
21	23	Prótesis Removible	—	Prótesis parcial removible	en_curso	4	1200	2026-12-08 08:42:36.226107
22	24	Ortodoncia	—	Ortodoncia con brackets metálicos	planificado	24	5500	2026-12-08 08:42:36.226108
23	25	Operatoria	36	Sellante de fosas y fisuras	completado	1	80	2026-12-08 08:42:36.226108
24	26	Periodoncia	—	Raspado y alisado radicular	en_curso	2	250	2026-12-08 08:42:36.226108
25	27	Periodoncia	—	Profilaxis y destartraje	planificado	2	150	2026-12-08 08:42:36.226108
26	28	Operatoria	26	Restauración con resina	completado	1	180	2026-12-08 08:42:36.226109
27	29	Endodoncia	46	Tratamiento de conducto	en_curso	3	600	2026-12-08 08:42:36.226109
28	30	Cirugía	38	Exodoncia de tercer molar	planificado	1	350	2026-12-08 08:42:36.226109
29	31	Periodoncia	—	Profilaxis y destartraje	completado	2	150	2026-12-08 08:42:36.226109
30	32	Prótesis Fija	21	Corona metal-cerámica	en_curso	3	900	2026-12-08 08:42:36.22611
31	33	Prótesis Removible	—	Prótesis parcial removible	planificado	4	1200	2026-12-08 08:42:36.22611
32	34	Ortodoncia	—	Ortodoncia con brackets metálicos	completado	24	5500	2026-12-08 08:42:36.22611
33	35	Operatoria	36	Sellante de fosas y fisuras	en_curso	1	80	2026-12-08 08:42:36.22611
34	36	Periodoncia	—	Raspado y alisado radicular	planificado	2	250	2026-12-08 08:42:36.226111
\.


--
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.usuarios (id, email, password_hash, rol, nombre, telefono, especialidad, activo, creado, ultimo_acceso) FROM stdin;
1	admin@clinica.com	scrypt:32768:8:1$hB85U39EOt1pqyxA$d9d040700020b9c00f7efdbb47a9c62343164f56e2d21ea41db122c786a54059d269c892c9e69a9c2b3d6f452bde7d009d466b481a99b388f235410706bd1475	admin	Valeria Rocha	70000001	\N	t	2026-12-08 08:42:36.206525	\N
2	doctor@clinica.com	scrypt:32768:8:1$j90wPxu7elvpz1Uv$8a37988816f53ee7dd7efc6f5901c9eb5f57182e32183e32247c36d4b3bbae17538922d3eaf9ab4b0645db3314ee53e2c9ebe95fc2010025528263b7adbc86ea	doctor	Dr. Andrés Mamani	70000002	Odontología general	t	2026-12-08 08:42:36.206531	\N
3	paciente@clinica.com	scrypt:32768:8:1$ZLYWMiGhhwYpKwWE$a827ffa8a369e9d1c51598a6fc3c3db71f2500e4499cf763cb86638533e9470f6b5b6454757578b0c5744b4950d4ac0774cf842958c94226ea1909feb91dce0b	paciente	Ana Flores	71234210	\N	t	2026-12-08 08:42:36.206532	\N
\.


--
-- Name: actividad_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.actividad_id_seq', 3, true);


--
-- Name: citas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.citas_id_seq', 95, true);


--
-- Name: consentimientos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.consentimientos_id_seq', 2, true);


--
-- Name: dias_no_laborables_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.dias_no_laborables_id_seq', 6, true);


--
-- Name: evoluciones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.evoluciones_id_seq', 32, true);


--
-- Name: fichas_admision_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.fichas_admision_id_seq', 1, true);


--
-- Name: gastos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.gastos_id_seq', 26, true);


--
-- Name: historias_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.historias_id_seq', 1, true);


--
-- Name: insumos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.insumos_id_seq', 15, true);


--
-- Name: medicamentos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.medicamentos_id_seq', 14, true);


--
-- Name: movimientos_inventario_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.movimientos_inventario_id_seq', 26, true);


--
-- Name: notificaciones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.notificaciones_id_seq', 4, true);


--
-- Name: odontogramas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.odontogramas_id_seq', 1, true);


--
-- Name: pacientes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pacientes_id_seq', 36, true);


--
-- Name: pagos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pagos_id_seq', 59, true);


--
-- Name: proveedores_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.proveedores_id_seq', 4, true);


--
-- Name: receta_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.receta_items_id_seq', 6, true);


--
-- Name: recetas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.recetas_id_seq', 3, true);


--
-- Name: servicios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.servicios_id_seq', 21, true);


--
-- Name: tratamientos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.tratamientos_id_seq', 34, true);


--
-- Name: usuarios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.usuarios_id_seq', 3, true);


--
-- Name: actividad actividad_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.actividad
    ADD CONSTRAINT actividad_pkey PRIMARY KEY (id);


--
-- Name: citas citas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.citas
    ADD CONSTRAINT citas_pkey PRIMARY KEY (id);


--
-- Name: configuracion configuracion_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.configuracion
    ADD CONSTRAINT configuracion_pkey PRIMARY KEY (clave);


--
-- Name: consentimientos consentimientos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.consentimientos
    ADD CONSTRAINT consentimientos_pkey PRIMARY KEY (id);


--
-- Name: dias_no_laborables dias_no_laborables_fecha_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dias_no_laborables
    ADD CONSTRAINT dias_no_laborables_fecha_key UNIQUE (fecha);


--
-- Name: dias_no_laborables dias_no_laborables_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dias_no_laborables
    ADD CONSTRAINT dias_no_laborables_pkey PRIMARY KEY (id);


--
-- Name: evoluciones evoluciones_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evoluciones
    ADD CONSTRAINT evoluciones_pkey PRIMARY KEY (id);


--
-- Name: fichas_admision fichas_admision_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.fichas_admision
    ADD CONSTRAINT fichas_admision_pkey PRIMARY KEY (id);


--
-- Name: gastos gastos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gastos
    ADD CONSTRAINT gastos_pkey PRIMARY KEY (id);


--
-- Name: historias historias_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.historias
    ADD CONSTRAINT historias_pkey PRIMARY KEY (id);


--
-- Name: insumos insumos_codigo_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insumos
    ADD CONSTRAINT insumos_codigo_key UNIQUE (codigo);


--
-- Name: insumos insumos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insumos
    ADD CONSTRAINT insumos_pkey PRIMARY KEY (id);


--
-- Name: medicamentos medicamentos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.medicamentos
    ADD CONSTRAINT medicamentos_pkey PRIMARY KEY (id);


--
-- Name: movimientos_inventario movimientos_inventario_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimientos_inventario
    ADD CONSTRAINT movimientos_inventario_pkey PRIMARY KEY (id);


--
-- Name: notificaciones notificaciones_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notificaciones
    ADD CONSTRAINT notificaciones_pkey PRIMARY KEY (id);


--
-- Name: odontogramas odontogramas_paciente_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.odontogramas
    ADD CONSTRAINT odontogramas_paciente_id_key UNIQUE (paciente_id);


--
-- Name: odontogramas odontogramas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.odontogramas
    ADD CONSTRAINT odontogramas_pkey PRIMARY KEY (id);


--
-- Name: pacientes pacientes_ci_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_ci_key UNIQUE (ci);


--
-- Name: pacientes pacientes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_pkey PRIMARY KEY (id);


--
-- Name: pacientes pacientes_usuario_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_usuario_id_key UNIQUE (usuario_id);


--
-- Name: pagos pagos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT pagos_pkey PRIMARY KEY (id);


--
-- Name: proveedores proveedores_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.proveedores
    ADD CONSTRAINT proveedores_pkey PRIMARY KEY (id);


--
-- Name: receta_items receta_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.receta_items
    ADD CONSTRAINT receta_items_pkey PRIMARY KEY (id);


--
-- Name: recetas recetas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recetas
    ADD CONSTRAINT recetas_pkey PRIMARY KEY (id);


--
-- Name: servicios servicios_codigo_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.servicios
    ADD CONSTRAINT servicios_codigo_key UNIQUE (codigo);


--
-- Name: servicios servicios_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.servicios
    ADD CONSTRAINT servicios_pkey PRIMARY KEY (id);


--
-- Name: tratamientos tratamientos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tratamientos
    ADD CONSTRAINT tratamientos_pkey PRIMARY KEY (id);


--
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id);


--
-- Name: ix_notificaciones_usuario_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_notificaciones_usuario_id ON public.notificaciones USING btree (usuario_id);


--
-- Name: ix_pagos_numero; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_pagos_numero ON public.pagos USING btree (numero);


--
-- Name: ix_usuarios_email; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX ix_usuarios_email ON public.usuarios USING btree (email);


--
-- Name: actividad actividad_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.actividad
    ADD CONSTRAINT actividad_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id);


--
-- Name: citas citas_paciente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.citas
    ADD CONSTRAINT citas_paciente_id_fkey FOREIGN KEY (paciente_id) REFERENCES public.pacientes(id);


--
-- Name: consentimientos consentimientos_paciente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.consentimientos
    ADD CONSTRAINT consentimientos_paciente_id_fkey FOREIGN KEY (paciente_id) REFERENCES public.pacientes(id);


--
-- Name: consentimientos consentimientos_tratamiento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.consentimientos
    ADD CONSTRAINT consentimientos_tratamiento_id_fkey FOREIGN KEY (tratamiento_id) REFERENCES public.tratamientos(id);


--
-- Name: evoluciones evoluciones_paciente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evoluciones
    ADD CONSTRAINT evoluciones_paciente_id_fkey FOREIGN KEY (paciente_id) REFERENCES public.pacientes(id);


--
-- Name: fichas_admision fichas_admision_paciente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.fichas_admision
    ADD CONSTRAINT fichas_admision_paciente_id_fkey FOREIGN KEY (paciente_id) REFERENCES public.pacientes(id);


--
-- Name: gastos gastos_proveedor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gastos
    ADD CONSTRAINT gastos_proveedor_id_fkey FOREIGN KEY (proveedor_id) REFERENCES public.proveedores(id);


--
-- Name: gastos gastos_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gastos
    ADD CONSTRAINT gastos_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id);


--
-- Name: historias historias_paciente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.historias
    ADD CONSTRAINT historias_paciente_id_fkey FOREIGN KEY (paciente_id) REFERENCES public.pacientes(id);


--
-- Name: insumos insumos_proveedor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insumos
    ADD CONSTRAINT insumos_proveedor_id_fkey FOREIGN KEY (proveedor_id) REFERENCES public.proveedores(id);


--
-- Name: movimientos_inventario movimientos_inventario_insumo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimientos_inventario
    ADD CONSTRAINT movimientos_inventario_insumo_id_fkey FOREIGN KEY (insumo_id) REFERENCES public.insumos(id);


--
-- Name: movimientos_inventario movimientos_inventario_paciente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimientos_inventario
    ADD CONSTRAINT movimientos_inventario_paciente_id_fkey FOREIGN KEY (paciente_id) REFERENCES public.pacientes(id);


--
-- Name: movimientos_inventario movimientos_inventario_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimientos_inventario
    ADD CONSTRAINT movimientos_inventario_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id);


--
-- Name: notificaciones notificaciones_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notificaciones
    ADD CONSTRAINT notificaciones_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id);


--
-- Name: odontogramas odontogramas_paciente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.odontogramas
    ADD CONSTRAINT odontogramas_paciente_id_fkey FOREIGN KEY (paciente_id) REFERENCES public.pacientes(id);


--
-- Name: pacientes pacientes_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id);


--
-- Name: pagos pagos_paciente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT pagos_paciente_id_fkey FOREIGN KEY (paciente_id) REFERENCES public.pacientes(id);


--
-- Name: pagos pagos_registrado_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT pagos_registrado_por_fkey FOREIGN KEY (registrado_por) REFERENCES public.usuarios(id);


--
-- Name: pagos pagos_tratamiento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT pagos_tratamiento_id_fkey FOREIGN KEY (tratamiento_id) REFERENCES public.tratamientos(id);


--
-- Name: receta_items receta_items_medicamento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.receta_items
    ADD CONSTRAINT receta_items_medicamento_id_fkey FOREIGN KEY (medicamento_id) REFERENCES public.medicamentos(id);


--
-- Name: receta_items receta_items_receta_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.receta_items
    ADD CONSTRAINT receta_items_receta_id_fkey FOREIGN KEY (receta_id) REFERENCES public.recetas(id);


--
-- Name: recetas recetas_doctor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recetas
    ADD CONSTRAINT recetas_doctor_id_fkey FOREIGN KEY (doctor_id) REFERENCES public.usuarios(id);


--
-- Name: recetas recetas_paciente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recetas
    ADD CONSTRAINT recetas_paciente_id_fkey FOREIGN KEY (paciente_id) REFERENCES public.pacientes(id);


--
-- Name: tratamientos tratamientos_paciente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tratamientos
    ADD CONSTRAINT tratamientos_paciente_id_fkey FOREIGN KEY (paciente_id) REFERENCES public.pacientes(id);


--
-- PostgreSQL database dump complete
--

\unrestrict OmBe5jqzcN4qKnLcanEvv2Ug54xVdnHNCKhsoS9QXtCveK9Jd7CO93QsQBFj5a3

