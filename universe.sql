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
    speed integer,
    description text NOT NULL,
    name character varying(255),
    no_of_black_holes integer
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
    name character varying(255),
    scientific_name character varying(255),
    has_water boolean DEFAULT false,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_monn_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_monn_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_monn_id_seq OWNER TO freecodecamp;

--
-- Name: moon_monn_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_monn_id_seq OWNED BY public.moon.moon_id;


--
-- Name: no_relation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.no_relation (
    no_relation_id integer NOT NULL,
    name character varying(255) NOT NULL,
    unique_name character varying(255),
    int_chaiyo integer
);


ALTER TABLE public.no_relation OWNER TO freecodecamp;

--
-- Name: no_relation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.no_relation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.no_relation_id_seq OWNER TO freecodecamp;

--
-- Name: no_relation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.no_relation_id_seq OWNED BY public.no_relation.no_relation_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(255) NOT NULL,
    distance_from_earth numeric(15,2),
    habitable boolean DEFAULT false NOT NULL,
    star_id integer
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    name character varying(255),
    star_id integer NOT NULL,
    radius integer NOT NULL,
    mass integer,
    galaxy_id integer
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

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_monn_id_seq'::regclass);


--
-- Name: no_relation no_relation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.no_relation ALTER COLUMN no_relation_id SET DEFAULT nextval('public.no_relation_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 55646678, 'Our Galaxy', 'Milky Way', NULL);
INSERT INTO public.galaxy VALUES (2, 22346687, 'Neighbour Galaxy', 'Andromeda', NULL);
INSERT INTO public.galaxy VALUES (3, 99999999, 'Fused Galaxy', 'Milkdromeda', NULL);
INSERT INTO public.galaxy VALUES (4, 220, 'Spiral galaxy and part of the Local Group', 'Triangulum', 1);
INSERT INTO public.galaxy VALUES (5, 300, 'Grand-design spiral galaxy located in the constellation Canes Venatici', 'Whirlpool', 2);
INSERT INTO public.galaxy VALUES (6, 280, 'Unusual galaxy with a bright nucleus and large central bulge', 'Sombrero', 1);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The moon', 'Praggu', true, 1);
INSERT INTO public.moon VALUES (3, 'Phobos', 'Mars I', false, 1);
INSERT INTO public.moon VALUES (4, 'Deimos', 'Mars II', false, 1);
INSERT INTO public.moon VALUES (5, 'Venusian Moon 1', 'Venus I', false, 2);
INSERT INTO public.moon VALUES (6, 'Venusian Moon 2', 'Venus II', false, 2);
INSERT INTO public.moon VALUES (7, 'Io', 'Jupiter I', false, 3);
INSERT INTO public.moon VALUES (8, 'Europa', 'Jupiter II', true, 3);
INSERT INTO public.moon VALUES (9, 'Ganymede', 'Jupiter III', false, 3);
INSERT INTO public.moon VALUES (10, 'Callisto', 'Jupiter IV', false, 3);
INSERT INTO public.moon VALUES (11, 'Titan', 'Saturn I', true, 4);
INSERT INTO public.moon VALUES (12, 'Enceladus', 'Saturn II', true, 4);
INSERT INTO public.moon VALUES (13, 'Proxima b Moon 1', 'Proxima b I', false, 5);
INSERT INTO public.moon VALUES (14, 'Proxima b Moon 2', 'Proxima b II', false, 5);
INSERT INTO public.moon VALUES (15, 'Kepler-22b Moon 1', 'Kepler-22b I', true, 6);
INSERT INTO public.moon VALUES (16, 'Kepler-22b Moon 2', 'Kepler-22b II', false, 6);
INSERT INTO public.moon VALUES (17, 'Gliese 581g Moon', 'Gliese 581g I', false, 7);
INSERT INTO public.moon VALUES (18, 'HD 209458 b Moon', 'HD 209458 b I', false, 8);
INSERT INTO public.moon VALUES (19, '55 Cancri e Moon', '55 Cancri e I', false, 9);
INSERT INTO public.moon VALUES (20, 'Kepler-452b Moon 1', 'Kepler-452b I', true, 10);
INSERT INTO public.moon VALUES (21, 'TRAPPIST-1d Moon', 'TRAPPIST-1d I', true, 11);
INSERT INTO public.moon VALUES (22, 'TRAPPIST-1e Moon', 'TRAPPIST-1e I', true, 12);


--
-- Data for Name: no_relation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.no_relation VALUES (1, 'Alice', 'alice001', 10);
INSERT INTO public.no_relation VALUES (2, 'Bob', 'bob123', 20);
INSERT INTO public.no_relation VALUES (3, 'Charlie', 'charlie_x', 30);
INSERT INTO public.no_relation VALUES (4, 'David', 'david42', 40);
INSERT INTO public.no_relation VALUES (5, 'Eve', 'eve007', 50);
INSERT INTO public.no_relation VALUES (6, 'Frank', 'franky', 60);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'The Earth', 0.00, true, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 225000000.00, false, 1);
INSERT INTO public.planet VALUES (3, 'Venus', 108000000.00, false, 1);
INSERT INTO public.planet VALUES (4, 'Jupiter', 778000000.00, false, 1);
INSERT INTO public.planet VALUES (5, 'Saturn', 1400000000.00, false, 1);
INSERT INTO public.planet VALUES (6, 'Proxima b', 40000000.50, true, 2);
INSERT INTO public.planet VALUES (7, 'Kepler-22b', 600000000.75, true, 2);
INSERT INTO public.planet VALUES (8, 'Gliese 581g', 20000000.25, true, 2);
INSERT INTO public.planet VALUES (9, 'HD 209458 b', 150000000.80, false, 3);
INSERT INTO public.planet VALUES (10, '55 Cancri e', 41000000.60, false, 3);
INSERT INTO public.planet VALUES (11, 'Kepler-452b', 1400000000.90, true, 3);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1d', 39000000.10, true, 4);
INSERT INTO public.planet VALUES (13, 'TRAPPIST-1e', 40000000.20, true, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('The Sun', 1, 500000, 2400000, 1);
INSERT INTO public.star VALUES ('Sirius', 2, 1189640, 2020000, 1);
INSERT INTO public.star VALUES ('Betelgeuse', 3, 617100000, 20000000, 2);
INSERT INTO public.star VALUES ('Rigel', 4, 54890000, 21000000, 3);
INSERT INTO public.star VALUES ('Vega', 5, 2030000, 2200000, 4);
INSERT INTO public.star VALUES ('Altair', 6, 1700000, 1900000, 5);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_monn_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_monn_id_seq', 22, true);


--
-- Name: no_relation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.no_relation_id_seq', 6, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_description_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_description_unique UNIQUE (description);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: moon moon_scientific_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_scientific_name_key UNIQUE (scientific_name);


--
-- Name: no_relation no_relation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.no_relation
    ADD CONSTRAINT no_relation_pkey PRIMARY KEY (no_relation_id);


--
-- Name: no_relation no_relation_unique_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.no_relation
    ADD CONSTRAINT no_relation_unique_name_key UNIQUE (unique_name);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star fk_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon fk_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

