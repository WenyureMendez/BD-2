--
-- PostgreSQL database dump
--

\restrict TtWVQ1IM28a7phI1g7HbG6qPBnVuSipKWNKxWlOEo5SsVwIvMHNmR3Chb1aG2Ez

-- Dumped from database version 16.10 (Debian 16.10-1.pgdg13+1)
-- Dumped by pg_dump version 17.6

-- Started on 2025-09-03 21:54:52

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- TOC entry 230 (class 1259 OID 16459)
-- Name: appointment; Type: TABLE; Schema: public; Owner: wenyu
--

CREATE TABLE public.appointment (
    appointment_id integer NOT NULL,
    appointment_date date,
    reason character varying(200),
    client_id integer,
    vehicle_id integer
);


ALTER TABLE public.appointment OWNER TO wenyu;

--
-- TOC entry 229 (class 1259 OID 16458)
-- Name: appointment_appointment_id_seq; Type: SEQUENCE; Schema: public; Owner: wenyu
--

CREATE SEQUENCE public.appointment_appointment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.appointment_appointment_id_seq OWNER TO wenyu;

--
-- TOC entry 3525 (class 0 OID 0)
-- Dependencies: 229
-- Name: appointment_appointment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenyu
--

ALTER SEQUENCE public.appointment_appointment_id_seq OWNED BY public.appointment.appointment_id;


--
-- TOC entry 218 (class 1259 OID 16397)
-- Name: client; Type: TABLE; Schema: public; Owner: wenyu
--

CREATE TABLE public.client (
    client_id integer NOT NULL,
    name character varying(100),
    phone character varying(20),
    email character varying(100)
);


ALTER TABLE public.client OWNER TO wenyu;

--
-- TOC entry 217 (class 1259 OID 16396)
-- Name: client_client_id_seq; Type: SEQUENCE; Schema: public; Owner: wenyu
--

CREATE SEQUENCE public.client_client_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.client_client_id_seq OWNER TO wenyu;

--
-- TOC entry 3526 (class 0 OID 0)
-- Dependencies: 217
-- Name: client_client_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenyu
--

ALTER SEQUENCE public.client_client_id_seq OWNED BY public.client.client_id;


--
-- TOC entry 216 (class 1259 OID 16390)
-- Name: insurer; Type: TABLE; Schema: public; Owner: wenyu
--

CREATE TABLE public.insurer (
    insurer_id integer NOT NULL,
    name character varying(100),
    policy character varying(50),
    validity date
);


ALTER TABLE public.insurer OWNER TO wenyu;

--
-- TOC entry 215 (class 1259 OID 16389)
-- Name: insurer_insurer_id_seq; Type: SEQUENCE; Schema: public; Owner: wenyu
--

CREATE SEQUENCE public.insurer_insurer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.insurer_insurer_id_seq OWNER TO wenyu;

--
-- TOC entry 3527 (class 0 OID 0)
-- Dependencies: 215
-- Name: insurer_insurer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenyu
--

ALTER SEQUENCE public.insurer_insurer_id_seq OWNED BY public.insurer.insurer_id;


--
-- TOC entry 220 (class 1259 OID 16404)
-- Name: mechanic; Type: TABLE; Schema: public; Owner: wenyu
--

CREATE TABLE public.mechanic (
    mechanic_id integer NOT NULL,
    name character varying(100),
    specialty character varying(50)
);


ALTER TABLE public.mechanic OWNER TO wenyu;

--
-- TOC entry 219 (class 1259 OID 16403)
-- Name: mechanic_mechanic_id_seq; Type: SEQUENCE; Schema: public; Owner: wenyu
--

CREATE SEQUENCE public.mechanic_mechanic_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mechanic_mechanic_id_seq OWNER TO wenyu;

--
-- TOC entry 3528 (class 0 OID 0)
-- Dependencies: 219
-- Name: mechanic_mechanic_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenyu
--

ALTER SEQUENCE public.mechanic_mechanic_id_seq OWNED BY public.mechanic.mechanic_id;


--
-- TOC entry 232 (class 1259 OID 16490)
-- Name: order_part; Type: TABLE; Schema: public; Owner: wenyu
--

CREATE TABLE public.order_part (
    order_id integer NOT NULL,
    part_id integer NOT NULL,
    quantity integer,
    subtotal numeric(10,2)
);


ALTER TABLE public.order_part OWNER TO wenyu;

--
-- TOC entry 231 (class 1259 OID 16475)
-- Name: order_service; Type: TABLE; Schema: public; Owner: wenyu
--

CREATE TABLE public.order_service (
    order_id integer NOT NULL,
    service_id integer NOT NULL,
    quantity integer,
    subtotal numeric(10,2)
);


ALTER TABLE public.order_service OWNER TO wenyu;

--
-- TOC entry 226 (class 1259 OID 16435)
-- Name: part; Type: TABLE; Schema: public; Owner: wenyu
--

CREATE TABLE public.part (
    part_id integer NOT NULL,
    description character varying(100),
    unit_price numeric(10,2)
);


ALTER TABLE public.part OWNER TO wenyu;

--
-- TOC entry 225 (class 1259 OID 16434)
-- Name: part_part_id_seq; Type: SEQUENCE; Schema: public; Owner: wenyu
--

CREATE SEQUENCE public.part_part_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.part_part_id_seq OWNER TO wenyu;

--
-- TOC entry 3529 (class 0 OID 0)
-- Dependencies: 225
-- Name: part_part_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenyu
--

ALTER SEQUENCE public.part_part_id_seq OWNED BY public.part.part_id;


--
-- TOC entry 234 (class 1259 OID 16506)
-- Name: payment; Type: TABLE; Schema: public; Owner: wenyu
--

CREATE TABLE public.payment (
    payment_id integer NOT NULL,
    order_id integer,
    total_amount numeric(10,2),
    payment_date date
);


ALTER TABLE public.payment OWNER TO wenyu;

--
-- TOC entry 233 (class 1259 OID 16505)
-- Name: payment_payment_id_seq; Type: SEQUENCE; Schema: public; Owner: wenyu
--

CREATE SEQUENCE public.payment_payment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_payment_id_seq OWNER TO wenyu;

--
-- TOC entry 3530 (class 0 OID 0)
-- Dependencies: 233
-- Name: payment_payment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenyu
--

ALTER SEQUENCE public.payment_payment_id_seq OWNED BY public.payment.payment_id;


--
-- TOC entry 224 (class 1259 OID 16428)
-- Name: service; Type: TABLE; Schema: public; Owner: wenyu
--

CREATE TABLE public.service (
    service_id integer NOT NULL,
    description character varying(100),
    labor_cost numeric(10,2)
);


ALTER TABLE public.service OWNER TO wenyu;

--
-- TOC entry 223 (class 1259 OID 16427)
-- Name: service_service_id_seq; Type: SEQUENCE; Schema: public; Owner: wenyu
--

CREATE SEQUENCE public.service_service_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.service_service_id_seq OWNER TO wenyu;

--
-- TOC entry 3531 (class 0 OID 0)
-- Dependencies: 223
-- Name: service_service_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenyu
--

ALTER SEQUENCE public.service_service_id_seq OWNED BY public.service.service_id;


--
-- TOC entry 222 (class 1259 OID 16411)
-- Name: vehicle; Type: TABLE; Schema: public; Owner: wenyu
--

CREATE TABLE public.vehicle (
    vehicle_id integer NOT NULL,
    plate character varying(10),
    brand character varying(50),
    model character varying(50),
    client_id integer,
    insurer_id integer
);


ALTER TABLE public.vehicle OWNER TO wenyu;

--
-- TOC entry 221 (class 1259 OID 16410)
-- Name: vehicle_vehicle_id_seq; Type: SEQUENCE; Schema: public; Owner: wenyu
--

CREATE SEQUENCE public.vehicle_vehicle_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vehicle_vehicle_id_seq OWNER TO wenyu;

--
-- TOC entry 3532 (class 0 OID 0)
-- Dependencies: 221
-- Name: vehicle_vehicle_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenyu
--

ALTER SEQUENCE public.vehicle_vehicle_id_seq OWNED BY public.vehicle.vehicle_id;


--
-- TOC entry 228 (class 1259 OID 16442)
-- Name: work_order; Type: TABLE; Schema: public; Owner: wenyu
--

CREATE TABLE public.work_order (
    order_id integer NOT NULL,
    work_date date,
    status character varying(20),
    vehicle_id integer,
    mechanic_id integer
);


ALTER TABLE public.work_order OWNER TO wenyu;

--
-- TOC entry 227 (class 1259 OID 16441)
-- Name: work_order_order_id_seq; Type: SEQUENCE; Schema: public; Owner: wenyu
--

CREATE SEQUENCE public.work_order_order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.work_order_order_id_seq OWNER TO wenyu;

--
-- TOC entry 3533 (class 0 OID 0)
-- Dependencies: 227
-- Name: work_order_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: wenyu
--

ALTER SEQUENCE public.work_order_order_id_seq OWNED BY public.work_order.order_id;


--
-- TOC entry 3322 (class 2604 OID 16462)
-- Name: appointment appointment_id; Type: DEFAULT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.appointment ALTER COLUMN appointment_id SET DEFAULT nextval('public.appointment_appointment_id_seq'::regclass);


--
-- TOC entry 3316 (class 2604 OID 16400)
-- Name: client client_id; Type: DEFAULT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.client ALTER COLUMN client_id SET DEFAULT nextval('public.client_client_id_seq'::regclass);


--
-- TOC entry 3315 (class 2604 OID 16393)
-- Name: insurer insurer_id; Type: DEFAULT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.insurer ALTER COLUMN insurer_id SET DEFAULT nextval('public.insurer_insurer_id_seq'::regclass);


--
-- TOC entry 3317 (class 2604 OID 16407)
-- Name: mechanic mechanic_id; Type: DEFAULT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.mechanic ALTER COLUMN mechanic_id SET DEFAULT nextval('public.mechanic_mechanic_id_seq'::regclass);


--
-- TOC entry 3320 (class 2604 OID 16438)
-- Name: part part_id; Type: DEFAULT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.part ALTER COLUMN part_id SET DEFAULT nextval('public.part_part_id_seq'::regclass);


--
-- TOC entry 3323 (class 2604 OID 16509)
-- Name: payment payment_id; Type: DEFAULT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.payment ALTER COLUMN payment_id SET DEFAULT nextval('public.payment_payment_id_seq'::regclass);


--
-- TOC entry 3319 (class 2604 OID 16431)
-- Name: service service_id; Type: DEFAULT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.service ALTER COLUMN service_id SET DEFAULT nextval('public.service_service_id_seq'::regclass);


--
-- TOC entry 3318 (class 2604 OID 16414)
-- Name: vehicle vehicle_id; Type: DEFAULT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.vehicle ALTER COLUMN vehicle_id SET DEFAULT nextval('public.vehicle_vehicle_id_seq'::regclass);


--
-- TOC entry 3321 (class 2604 OID 16445)
-- Name: work_order order_id; Type: DEFAULT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.work_order ALTER COLUMN order_id SET DEFAULT nextval('public.work_order_order_id_seq'::regclass);


--
-- TOC entry 3515 (class 0 OID 16459)
-- Dependencies: 230
-- Data for Name: appointment; Type: TABLE DATA; Schema: public; Owner: wenyu
--

COPY public.appointment (appointment_id, appointment_date, reason, client_id, vehicle_id) FROM stdin;
\.


--
-- TOC entry 3503 (class 0 OID 16397)
-- Dependencies: 218
-- Data for Name: client; Type: TABLE DATA; Schema: public; Owner: wenyu
--

COPY public.client (client_id, name, phone, email) FROM stdin;
\.


--
-- TOC entry 3501 (class 0 OID 16390)
-- Dependencies: 216
-- Data for Name: insurer; Type: TABLE DATA; Schema: public; Owner: wenyu
--

COPY public.insurer (insurer_id, name, policy, validity) FROM stdin;
\.


--
-- TOC entry 3505 (class 0 OID 16404)
-- Dependencies: 220
-- Data for Name: mechanic; Type: TABLE DATA; Schema: public; Owner: wenyu
--

COPY public.mechanic (mechanic_id, name, specialty) FROM stdin;
\.


--
-- TOC entry 3517 (class 0 OID 16490)
-- Dependencies: 232
-- Data for Name: order_part; Type: TABLE DATA; Schema: public; Owner: wenyu
--

COPY public.order_part (order_id, part_id, quantity, subtotal) FROM stdin;
\.


--
-- TOC entry 3516 (class 0 OID 16475)
-- Dependencies: 231
-- Data for Name: order_service; Type: TABLE DATA; Schema: public; Owner: wenyu
--

COPY public.order_service (order_id, service_id, quantity, subtotal) FROM stdin;
\.


--
-- TOC entry 3511 (class 0 OID 16435)
-- Dependencies: 226
-- Data for Name: part; Type: TABLE DATA; Schema: public; Owner: wenyu
--

COPY public.part (part_id, description, unit_price) FROM stdin;
\.


--
-- TOC entry 3519 (class 0 OID 16506)
-- Dependencies: 234
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: wenyu
--

COPY public.payment (payment_id, order_id, total_amount, payment_date) FROM stdin;
\.


--
-- TOC entry 3509 (class 0 OID 16428)
-- Dependencies: 224
-- Data for Name: service; Type: TABLE DATA; Schema: public; Owner: wenyu
--

COPY public.service (service_id, description, labor_cost) FROM stdin;
\.


--
-- TOC entry 3507 (class 0 OID 16411)
-- Dependencies: 222
-- Data for Name: vehicle; Type: TABLE DATA; Schema: public; Owner: wenyu
--

COPY public.vehicle (vehicle_id, plate, brand, model, client_id, insurer_id) FROM stdin;
\.


--
-- TOC entry 3513 (class 0 OID 16442)
-- Dependencies: 228
-- Data for Name: work_order; Type: TABLE DATA; Schema: public; Owner: wenyu
--

COPY public.work_order (order_id, work_date, status, vehicle_id, mechanic_id) FROM stdin;
\.


--
-- TOC entry 3534 (class 0 OID 0)
-- Dependencies: 229
-- Name: appointment_appointment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenyu
--

SELECT pg_catalog.setval('public.appointment_appointment_id_seq', 1, false);


--
-- TOC entry 3535 (class 0 OID 0)
-- Dependencies: 217
-- Name: client_client_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenyu
--

SELECT pg_catalog.setval('public.client_client_id_seq', 1, false);


--
-- TOC entry 3536 (class 0 OID 0)
-- Dependencies: 215
-- Name: insurer_insurer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenyu
--

SELECT pg_catalog.setval('public.insurer_insurer_id_seq', 1, false);


--
-- TOC entry 3537 (class 0 OID 0)
-- Dependencies: 219
-- Name: mechanic_mechanic_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenyu
--

SELECT pg_catalog.setval('public.mechanic_mechanic_id_seq', 1, false);


--
-- TOC entry 3538 (class 0 OID 0)
-- Dependencies: 225
-- Name: part_part_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenyu
--

SELECT pg_catalog.setval('public.part_part_id_seq', 1, false);


--
-- TOC entry 3539 (class 0 OID 0)
-- Dependencies: 233
-- Name: payment_payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenyu
--

SELECT pg_catalog.setval('public.payment_payment_id_seq', 1, false);


--
-- TOC entry 3540 (class 0 OID 0)
-- Dependencies: 223
-- Name: service_service_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenyu
--

SELECT pg_catalog.setval('public.service_service_id_seq', 1, false);


--
-- TOC entry 3541 (class 0 OID 0)
-- Dependencies: 221
-- Name: vehicle_vehicle_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenyu
--

SELECT pg_catalog.setval('public.vehicle_vehicle_id_seq', 1, false);


--
-- TOC entry 3542 (class 0 OID 0)
-- Dependencies: 227
-- Name: work_order_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: wenyu
--

SELECT pg_catalog.setval('public.work_order_order_id_seq', 1, false);


--
-- TOC entry 3339 (class 2606 OID 16464)
-- Name: appointment appointment_pkey; Type: CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.appointment
    ADD CONSTRAINT appointment_pkey PRIMARY KEY (appointment_id);


--
-- TOC entry 3327 (class 2606 OID 16402)
-- Name: client client_pkey; Type: CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.client
    ADD CONSTRAINT client_pkey PRIMARY KEY (client_id);


--
-- TOC entry 3325 (class 2606 OID 16395)
-- Name: insurer insurer_pkey; Type: CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.insurer
    ADD CONSTRAINT insurer_pkey PRIMARY KEY (insurer_id);


--
-- TOC entry 3329 (class 2606 OID 16409)
-- Name: mechanic mechanic_pkey; Type: CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.mechanic
    ADD CONSTRAINT mechanic_pkey PRIMARY KEY (mechanic_id);


--
-- TOC entry 3343 (class 2606 OID 16494)
-- Name: order_part order_part_pkey; Type: CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.order_part
    ADD CONSTRAINT order_part_pkey PRIMARY KEY (order_id, part_id);


--
-- TOC entry 3341 (class 2606 OID 16479)
-- Name: order_service order_service_pkey; Type: CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.order_service
    ADD CONSTRAINT order_service_pkey PRIMARY KEY (order_id, service_id);


--
-- TOC entry 3335 (class 2606 OID 16440)
-- Name: part part_pkey; Type: CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.part
    ADD CONSTRAINT part_pkey PRIMARY KEY (part_id);


--
-- TOC entry 3345 (class 2606 OID 16511)
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY (payment_id);


--
-- TOC entry 3333 (class 2606 OID 16433)
-- Name: service service_pkey; Type: CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.service
    ADD CONSTRAINT service_pkey PRIMARY KEY (service_id);


--
-- TOC entry 3331 (class 2606 OID 16416)
-- Name: vehicle vehicle_pkey; Type: CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.vehicle
    ADD CONSTRAINT vehicle_pkey PRIMARY KEY (vehicle_id);


--
-- TOC entry 3337 (class 2606 OID 16447)
-- Name: work_order work_order_pkey; Type: CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT work_order_pkey PRIMARY KEY (order_id);


--
-- TOC entry 3350 (class 2606 OID 16465)
-- Name: appointment appointment_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.appointment
    ADD CONSTRAINT appointment_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.client(client_id);


--
-- TOC entry 3351 (class 2606 OID 16470)
-- Name: appointment appointment_vehicle_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.appointment
    ADD CONSTRAINT appointment_vehicle_id_fkey FOREIGN KEY (vehicle_id) REFERENCES public.vehicle(vehicle_id);


--
-- TOC entry 3354 (class 2606 OID 16495)
-- Name: order_part order_part_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.order_part
    ADD CONSTRAINT order_part_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.work_order(order_id);


--
-- TOC entry 3355 (class 2606 OID 16500)
-- Name: order_part order_part_part_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.order_part
    ADD CONSTRAINT order_part_part_id_fkey FOREIGN KEY (part_id) REFERENCES public.part(part_id);


--
-- TOC entry 3352 (class 2606 OID 16480)
-- Name: order_service order_service_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.order_service
    ADD CONSTRAINT order_service_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.work_order(order_id);


--
-- TOC entry 3353 (class 2606 OID 16485)
-- Name: order_service order_service_service_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.order_service
    ADD CONSTRAINT order_service_service_id_fkey FOREIGN KEY (service_id) REFERENCES public.service(service_id);


--
-- TOC entry 3356 (class 2606 OID 16512)
-- Name: payment payment_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.work_order(order_id);


--
-- TOC entry 3346 (class 2606 OID 16417)
-- Name: vehicle vehicle_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.vehicle
    ADD CONSTRAINT vehicle_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.client(client_id);


--
-- TOC entry 3347 (class 2606 OID 16422)
-- Name: vehicle vehicle_insurer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.vehicle
    ADD CONSTRAINT vehicle_insurer_id_fkey FOREIGN KEY (insurer_id) REFERENCES public.insurer(insurer_id);


--
-- TOC entry 3348 (class 2606 OID 16453)
-- Name: work_order work_order_mechanic_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT work_order_mechanic_id_fkey FOREIGN KEY (mechanic_id) REFERENCES public.mechanic(mechanic_id);


--
-- TOC entry 3349 (class 2606 OID 16448)
-- Name: work_order work_order_vehicle_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: wenyu
--

ALTER TABLE ONLY public.work_order
    ADD CONSTRAINT work_order_vehicle_id_fkey FOREIGN KEY (vehicle_id) REFERENCES public.vehicle(vehicle_id);


-- Completed on 2025-09-03 21:54:52

--
-- PostgreSQL database dump complete
--

\unrestrict TtWVQ1IM28a7phI1g7HbG6qPBnVuSipKWNKxWlOEo5SsVwIvMHNmR3Chb1aG2Ez

