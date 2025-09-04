--
-- PostgreSQL database dump
--

-- Dumped from database version 16.9 (Ubuntu 16.9-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.9 (Ubuntu 16.9-0ubuntu0.24.04.1)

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
-- Name: client; Type: TABLE; Schema: public; Owner: wenm
--

CREATE TABLE public.client (
    client_id integer NOT NULL,
    name character varying(100) NOT NULL,
    phone character varying(20),
    email character varying(100)
);


ALTER TABLE public.client OWNER TO wenm;

--
-- Name: client_client_id_seq; Type: SEQUENCE; Schema: public; Owner: wenm
--

CREATE SEQUENCE public.client_client_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.client_client_id_seq OWNER TO wenm;

--
-- Name: client_client_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenm
--

ALTER SEQUENCE public.client_client_id_seq OWNED BY public.client.client_id;


--
-- Name: insurer; Type: TABLE; Schema: public; Owner: wenm
--

CREATE TABLE public.insurer (
    insurer_id integer NOT NULL,
    name character varying(100) NOT NULL,
    phone character varying(20),
    email character varying(100)
);


ALTER TABLE public.insurer OWNER TO wenm;

--
-- Name: insurer_insurer_id_seq; Type: SEQUENCE; Schema: public; Owner: wenm
--

CREATE SEQUENCE public.insurer_insurer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.insurer_insurer_id_seq OWNER TO wenm;

--
-- Name: insurer_insurer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenm
--

ALTER SEQUENCE public.insurer_insurer_id_seq OWNED BY public.insurer.insurer_id;


--
-- Name: mechanic; Type: TABLE; Schema: public; Owner: wenm
--

CREATE TABLE public.mechanic (
    mechanic_id integer NOT NULL,
    name character varying(100) NOT NULL,
    specialty character varying(100)
);


ALTER TABLE public.mechanic OWNER TO wenm;

--
-- Name: mechanic_mechanic_id_seq; Type: SEQUENCE; Schema: public; Owner: wenm
--

CREATE SEQUENCE public.mechanic_mechanic_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mechanic_mechanic_id_seq OWNER TO wenm;

--
-- Name: mechanic_mechanic_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenm
--

ALTER SEQUENCE public.mechanic_mechanic_id_seq OWNED BY public.mechanic.mechanic_id;


--
-- Name: part; Type: TABLE; Schema: public; Owner: wenm
--

CREATE TABLE public.part (
    part_id integer NOT NULL,
    name character varying(100) NOT NULL,
    price numeric(10,2) NOT NULL
);


ALTER TABLE public.part OWNER TO wenm;

--
-- Name: part_part_id_seq; Type: SEQUENCE; Schema: public; Owner: wenm
--

CREATE SEQUENCE public.part_part_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.part_part_id_seq OWNER TO wenm;

--
-- Name: part_part_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenm
--

ALTER SEQUENCE public.part_part_id_seq OWNED BY public.part.part_id;


--
-- Name: service; Type: TABLE; Schema: public; Owner: wenm
--

CREATE TABLE public.service (
    service_id integer NOT NULL,
    description character varying(255) NOT NULL,
    price numeric(10,2) NOT NULL
);


ALTER TABLE public.service OWNER TO wenm;

--
-- Name: service_service_id_seq; Type: SEQUENCE; Schema: public; Owner: wenm
--

CREATE SEQUENCE public.service_service_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.service_service_id_seq OWNER TO wenm;

--
-- Name: service_service_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenm
--

ALTER SEQUENCE public.service_service_id_seq OWNED BY public.service.service_id;


--
-- Name: vehicle; Type: TABLE; Schema: public; Owner: wenm
--

CREATE TABLE public.vehicle (
    vehicle_id integer NOT NULL,
    client_id integer,
    insurer_id integer,
    brand character varying(50),
    model character varying(50),
    year integer,
    license_plate character varying(20)
);


ALTER TABLE public.vehicle OWNER TO wenm;

--
-- Name: vehicle_vehicle_id_seq; Type: SEQUENCE; Schema: public; Owner: wenm
--

CREATE SEQUENCE public.vehicle_vehicle_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vehicle_vehicle_id_seq OWNER TO wenm;

--
-- Name: vehicle_vehicle_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenm
--

ALTER SEQUENCE public.vehicle_vehicle_id_seq OWNED BY public.vehicle.vehicle_id;


--
-- Name: work_order; Type: TABLE; Schema: public; Owner: wenm
--

CREATE TABLE public.work_order (
    work_order_id integer NOT NULL,
    vehicle_id integer,
    mechanic_id integer,
    service_id integer,
    part_id integer,
    work_date date NOT NULL,
    status character varying(50)
);


ALTER TABLE public.work_order OWNER TO wenm;

--
-- Name: work_order_work_order_id_seq; Type: SEQUENCE; Schema: public; Owner: wenm
--

CREATE SEQUENCE public.work_order_work_order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.work_order_work_order_id_seq OWNER TO wenm;

--
-- Name: work_order_work_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenm
--

ALTER SEQUENCE public.work_order_work_order_id_seq OWNED BY public.work_order.work_order_id;


--
-- Name: client client_id; Type: DEFAULT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.client ALTER COLUMN client_id SET DEFAULT nextval('public.client_client_id_seq'::regclass);


--
-- Name: insurer insurer_id; Type: DEFAULT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.insurer ALTER COLUMN insurer_id SET DEFAULT nextval('public.insurer_insurer_id_seq'::regclass);


--
-- Name: mechanic mechanic_id; Type: DEFAULT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.mechanic ALTER COLUMN mechanic_id SET DEFAULT nextval('public.mechanic_mechanic_id_seq'::regclass);


--
-- Name: part part_id; Type: DEFAULT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.part ALTER COLUMN part_id SET DEFAULT nextval('public.part_part_id_seq'::regclass);


--
-- Name: service service_id; Type: DEFAULT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.service ALTER COLUMN service_id SET DEFAULT nextval('public.service_service_id_seq'::regclass);


--
-- Name: vehicle vehicle_id; Type: DEFAULT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.vehicle ALTER COLUMN vehicle_id SET DEFAULT nextval('public.vehicle_vehicle_id_seq'::regclass);


--
-- Name: work_order work_order_id; Type: DEFAULT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.work_order ALTER COLUMN work_order_id SET DEFAULT nextval('public.work_order_work_order_id_seq'::regclass);


--
-- Data for Name: client; Type: TABLE DATA; Schema: public; Owner: wenm
--

COPY public.client (client_id, name, phone, email) FROM stdin;
\.


--
-- Data for Name: insurer; Type: TABLE DATA; Schema: public; Owner: wenm
--

COPY public.insurer (insurer_id, name, phone, email) FROM stdin;
\.


--
-- Data for Name: mechanic; Type: TABLE DATA; Schema: public; Owner: wenm
--

COPY public.mechanic (mechanic_id, name, specialty) FROM stdin;
\.


--
-- Data for Name: part; Type: TABLE DATA; Schema: public; Owner: wenm
--

COPY public.part (part_id, name, price) FROM stdin;
\.


--
-- Data for Name: service; Type: TABLE DATA; Schema: public; Owner: wenm
--

COPY public.service (service_id, description, price) FROM stdin;
\.


--
-- Data for Name: vehicle; Type: TABLE DATA; Schema: public; Owner: wenm
--

COPY public.vehicle (vehicle_id, client_id, insurer_id, brand, model, year, license_plate) FROM stdin;
\.


--
-- Data for Name: work_order; Type: TABLE DATA; Schema: public; Owner: wenm
--

COPY public.work_order (work_order_id, vehicle_id, mechanic_id, service_id, part_id, work_date, status) FROM stdin;
\.


--
-- Name: client_client_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenm
--

SELECT pg_catalog.setval('public.client_client_id_seq', 1, false);


--
-- Name: insurer_insurer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenm
--

SELECT pg_catalog.setval('public.insurer_insurer_id_seq', 1, false);


--
-- Name: mechanic_mechanic_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenm
--

SELECT pg_catalog.setval('public.mechanic_mechanic_id_seq', 1, false);


--
-- Name: part_part_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenm
--

SELECT pg_catalog.setval('public.part_part_id_seq', 1, false);


--
-- Name: service_service_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenm
--

SELECT pg_catalog.setval('public.service_service_id_seq', 1, false);


--
-- Name: vehicle_vehicle_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenm
--

SELECT pg_catalog.setval('public.vehicle_vehicle_id_seq', 1, false);


--
-- Name: work_order_work_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenm
--

SELECT pg_catalog.setval('public.work_order_work_order_id_seq', 1, false);


--
-- Name: client client_pkey; Type: CONSTRAINT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.client
    ADD CONSTRAINT client_pkey PRIMARY KEY (client_id);


--
-- Name: insurer insurer_pkey; Type: CONSTRAINT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.insurer
    ADD CONSTRAINT insurer_pkey PRIMARY KEY (insurer_id);


--
-- Name: mechanic mechanic_pkey; Type: CONSTRAINT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.mechanic
    ADD CONSTRAINT mechanic_pkey PRIMARY KEY (mechanic_id);


--
-- Name: part part_pkey; Type: CONSTRAINT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.part
    ADD CONSTRAINT part_pkey PRIMARY KEY (part_id);


--
-- Name: service service_pkey; Type: CONSTRAINT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.service
    ADD CONSTRAINT service_pkey PRIMARY KEY (service_id);


--
-- Name: vehicle vehicle_pkey; Type: CONSTRAINT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.vehicle
    ADD CONSTRAINT vehicle_pkey PRIMARY KEY (vehicle_id);


--
-- Name: work_order work_order_pkey; Type: CONSTRAINT; Schema: public; Owner: wenm
--

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT work_order_pkey PRIMARY KEY (work_order_id);


--
-- PostgreSQL database dump complete
--

