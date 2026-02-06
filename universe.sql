--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30),
    age_in_millions_of_years integer DEFAULT 0,
    age_in_miles_of_years integer DEFAULT 0,
    created_at date DEFAULT now() NOT NULL,
    updated_at date DEFAULT now() NOT NULL,
    uuid uuid DEFAULT uuid_in((md5(((random())::text || (random())::text)))::cstring) NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30),
    planet_id integer NOT NULL,
    created_at date DEFAULT now() NOT NULL,
    updated_at date DEFAULT now() NOT NULL,
    uuid uuid DEFAULT uuid_in((md5(((random())::text || (random())::text)))::cstring) NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30),
    distance_from_earth numeric(5,2),
    description text,
    is_spherical boolean DEFAULT true,
    has_life boolean DEFAULT true,
    star_id integer NOT NULL,
    planet_types_id integer,
    created_at date DEFAULT now() NOT NULL,
    uuid uuid DEFAULT uuid_in((md5(((random())::text || (random())::text)))::cstring) NOT NULL,
    updated_at date DEFAULT now() NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: planet_types; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_types (
    planet_types_id integer NOT NULL,
    name character varying(30),
    is_deleted boolean DEFAULT false,
    created_at date DEFAULT now() NOT NULL,
    updated_at date DEFAULT now() NOT NULL,
    uuid uuid DEFAULT uuid_in((md5(((random())::text || (random())::text)))::cstring) NOT NULL
);


ALTER TABLE public.planet_types OWNER TO freecodecamp;

--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_types_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_types_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_types_planet_type_id_seq OWNED BY public.planet_types.planet_types_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30),
    galaxy_id integer NOT NULL,
    created_at date DEFAULT now() NOT NULL,
    updated_at date DEFAULT now() NOT NULL,
    uuid uuid DEFAULT uuid_in((md5(((random())::text || (random())::text)))::cstring) NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: planet_types planet_types_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types ALTER COLUMN planet_types_id SET DEFAULT nextval('public.planet_types_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Via Lactea', 0, 0, '2026-02-06', '2026-02-06', '272b27e3-8802-7a39-b60d-9b5ab79dc147');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 0, 0, '2026-02-06', '2026-02-06', '78f304b2-8ca6-8d21-08f1-50cf5a4aa0bb');
INSERT INTO public.galaxy VALUES (3, 'Magallanes', 0, 0, '2026-02-06', '2026-02-06', '76e9f375-f7f4-4347-da3a-12cd627cecde');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 0, 0, '2026-02-06', '2026-02-06', '19982f9c-a1b0-a8cf-a727-b264f49033cd');
INSERT INTO public.galaxy VALUES (5, 'Cigarro', 0, 0, '2026-02-06', '2026-02-06', 'b11f0746-2ed3-6923-9d70-34afaeabc912');
INSERT INTO public.galaxy VALUES (6, 'Triangulo', 0, 0, '2026-02-06', '2026-02-06', '0452e855-8016-c3b1-347c-ad9ccfb09212');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 1, '2026-02-06', '2026-02-06', '042ccee2-7494-1a47-bad4-368f4370cf09');
INSERT INTO public.moon VALUES (2, 'Luna de PA', 2, '2026-02-06', '2026-02-06', '2fd6fcb3-cf80-9e31-2159-8b3b3f8d3808');
INSERT INTO public.moon VALUES (3, 'Luna de errante planeta', 3, '2026-02-06', '2026-02-06', '2345739b-91c2-32cc-c740-1e3a7ed3e69d');
INSERT INTO public.moon VALUES (4, 'LUNA 3', 1, '2026-02-06', '2026-02-06', '9ca38e29-179d-3c30-34de-ba525ccf4601');
INSERT INTO public.moon VALUES (5, 'Luna 4', 1, '2026-02-06', '2026-02-06', '21097965-24fe-7f36-922f-8fea9b18788e');
INSERT INTO public.moon VALUES (6, 'Luna 5', 1, '2026-02-06', '2026-02-06', '36f151d9-3046-05e0-adce-a8a1545a43db');
INSERT INTO public.moon VALUES (7, 'Luna 6', 1, '2026-02-06', '2026-02-06', 'be8badd6-4933-44e4-f1d0-555188fabedd');
INSERT INTO public.moon VALUES (8, 'Luna 7', 1, '2026-02-06', '2026-02-06', '488e9c73-d485-4cc5-26a5-ca9ad98516a2');
INSERT INTO public.moon VALUES (9, 'Luna 8', 2, '2026-02-06', '2026-02-06', '488101f4-dad2-c408-0c18-2819b38ae3f0');
INSERT INTO public.moon VALUES (10, 'Luna 9', 3, '2026-02-06', '2026-02-06', '97ebf03b-fbb4-7d04-0544-e41ca304f856');
INSERT INTO public.moon VALUES (11, 'Luna 10', 1, '2026-02-06', '2026-02-06', 'acf05ca4-5321-14d8-2a4a-cc160d870978');
INSERT INTO public.moon VALUES (12, 'Luna 11', 1, '2026-02-06', '2026-02-06', '64222ef4-305a-491b-fbdc-f23b034c7ef6');
INSERT INTO public.moon VALUES (13, 'Luna 12', 3, '2026-02-06', '2026-02-06', '5e7538dd-42e1-cf74-eb05-0208860724e9');
INSERT INTO public.moon VALUES (14, 'LUNA 3', 1, '2026-02-06', '2026-02-06', '3c068775-f731-f55e-1ec8-673db775f8f6');
INSERT INTO public.moon VALUES (15, 'Luna 4', 1, '2026-02-06', '2026-02-06', '225d20f8-9e8f-c4e7-12ac-9597f9a02117');
INSERT INTO public.moon VALUES (16, 'Luna 5', 1, '2026-02-06', '2026-02-06', 'cbe35691-d65e-2b3b-cb13-0af83307fe06');
INSERT INTO public.moon VALUES (17, 'Luna 6', 1, '2026-02-06', '2026-02-06', 'dc96be28-62cc-2d26-39d9-b85619213dd7');
INSERT INTO public.moon VALUES (18, 'Luna 7', 1, '2026-02-06', '2026-02-06', '72e4641a-95fd-3f23-542f-acc0aa2e4be6');
INSERT INTO public.moon VALUES (19, 'Luna 8', 2, '2026-02-06', '2026-02-06', 'ce4d4b53-06a5-b613-43d3-e5840e5792a2');
INSERT INTO public.moon VALUES (20, 'Luna 9', 3, '2026-02-06', '2026-02-06', 'b82036b7-2be4-5abf-4adb-6bd0021390de');
INSERT INTO public.moon VALUES (21, 'Luna 10', 1, '2026-02-06', '2026-02-06', 'a1f8ae12-ed09-c21d-b042-d2faab777f2f');
INSERT INTO public.moon VALUES (22, 'Luna 11', 1, '2026-02-06', '2026-02-06', 'd13b5ba9-8abc-932e-5707-4629c61e2c17');
INSERT INTO public.moon VALUES (23, 'Luna 12', 3, '2026-02-06', '2026-02-06', '539c1f38-3e5b-088f-e20a-db5fb4a810ec');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Tierra', 200.00, 'Tierra god', true, true, 1, 1, '2026-02-06', '29a302c5-1a06-7ba9-4689-73807970418f', '2026-02-06');
INSERT INTO public.planet VALUES (2, 'PA-99-N2', 200.00, 'PA-99-N2 description', true, true, 2, 2, '2026-02-06', '1753a5ff-fc1e-0ac1-29fd-bf7a3f75240f', '2026-02-06');
INSERT INTO public.planet VALUES (3, 'Planet de errante', 292.00, 'description', true, true, 3, 3, '2026-02-06', 'ee2bc7b1-5414-16ca-d918-8ed6e8824762', '2026-02-06');
INSERT INTO public.planet VALUES (4, 'Tierra 2', 23.00, ' ', true, true, 1, 1, '2026-02-06', '415fe8a2-87f7-0d1c-ada5-3597e1107e8e', '2026-02-06');
INSERT INTO public.planet VALUES (5, 'Tierra 3', 23.00, ' ', true, true, 1, 1, '2026-02-06', 'bf912cf7-2468-9b33-1b3e-03b424f9e85c', '2026-02-06');
INSERT INTO public.planet VALUES (6, 'Tierra 4', 23.00, ' ', true, true, 1, 1, '2026-02-06', 'e229ec9f-8145-1db0-8e7a-0b2a2cbe5f0b', '2026-02-06');
INSERT INTO public.planet VALUES (7, 'Tierra 5', 23.00, ' ', true, true, 1, 1, '2026-02-06', '99572777-14a7-c899-fa15-dcbd3b854e69', '2026-02-06');
INSERT INTO public.planet VALUES (8, 'Tierra 6', 23.00, ' ', true, true, 1, 1, '2026-02-06', 'ab5d200a-bab4-eee3-ed90-8c9267ed3246', '2026-02-06');
INSERT INTO public.planet VALUES (9, 'Tierra 7', 21.00, ' ', true, true, 1, 1, '2026-02-06', '7a9bf88c-2c6b-6d68-98dc-70f714a64567', '2026-02-06');
INSERT INTO public.planet VALUES (10, 'Tierra 8', 21.00, ' ', true, true, 1, 1, '2026-02-06', '2c1977e2-4ee6-85fb-c4c2-b607b1af3987', '2026-02-06');
INSERT INTO public.planet VALUES (11, 'Tierra 9', 22.00, ' ', true, true, 1, 1, '2026-02-06', '499c3b8a-d3ad-50ae-c570-28f80287e378', '2026-02-06');
INSERT INTO public.planet VALUES (12, 'Tierra 10', 21.00, ' ', true, true, 1, 1, '2026-02-06', '1305b52d-60e6-1a52-8856-80228a248405', '2026-02-06');


--
-- Data for Name: planet_types; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_types VALUES (1, 'Rocoso', false, '2026-02-06', '2026-02-06', '83a4452b-f5fc-e5a3-1e2c-97ecf1f3f9ce');
INSERT INTO public.planet_types VALUES (2, 'Gaseosos', false, '2026-02-06', '2026-02-06', '57ef9d23-6a9e-dbe9-1d25-4c49b7229941');
INSERT INTO public.planet_types VALUES (3, 'Helados', false, '2026-02-06', '2026-02-06', 'f3bfce57-4757-780a-3f85-426073b24500');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 1, '2026-02-06', '2026-02-06', 'f0446730-fab6-e781-4db2-966d77d0b111');
INSERT INTO public.star VALUES (2, 'Adhil', 2, '2026-02-06', '2026-02-06', '4f421b9a-0323-6b88-f96f-0db1ceab5880');
INSERT INTO public.star VALUES (3, 'Errante', 3, '2026-02-06', '2026-02-06', '81666d8c-77a4-9a40-4661-6a99c4cf1148');
INSERT INTO public.star VALUES (4, 'Aldebara', 1, '2026-02-06', '2026-02-06', '093f0e34-7401-e71e-c2eb-1aafd1137de5');
INSERT INTO public.star VALUES (5, 'Antares', 2, '2026-02-06', '2026-02-06', '27c8cc3f-09a1-e615-1bf0-045f39c8b503');
INSERT INTO public.star VALUES (6, 'Altair', 3, '2026-02-06', '2026-02-06', 'cdee3911-2ce4-bdb4-672b-0e642762e4fe');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 23, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_types_planet_type_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy galaxy_uuid_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_uuid_key UNIQUE (uuid);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: moon moon_uuid_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_uuid_key UNIQUE (uuid);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet_types planet_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_pkey PRIMARY KEY (planet_types_id);


--
-- Name: planet_types planet_types_uuid_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_uuid_key UNIQUE (uuid);


--
-- Name: planet planet_uuid_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_uuid_key UNIQUE (uuid);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_uuid_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_uuid_key UNIQUE (uuid);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_type_id_fkey FOREIGN KEY (planet_types_id) REFERENCES public.planet_types(planet_types_id);


--
-- Name: planet planet_start_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_start_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

