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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    description text,
    is_periodic boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth numeric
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
    name character varying(40) NOT NULL,
    description text,
    is_spherical boolean,
    radius_km integer,
    planet_id integer NOT NULL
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
    name character varying(40) NOT NULL,
    description text,
    number_of_moons integer,
    orbital_period_days numeric,
    has_rings boolean,
    star_id integer NOT NULL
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
    star_id integer NOT NULL,
    name character varying(40) NOT NULL,
    description text,
    star_type character varying(40),
    is_luminous boolean,
    galaxy_id integer NOT NULL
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halleys Comet', 'The most famous periodic comet in our solar system.', true, 1);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 'An exceptionally bright comet that passed near Earth in 1997.', false, 1);
INSERT INTO public.comet VALUES (3, 'Sirius Stray', 'A long-period interstellar ice rock passing by Sirius.', false, 2);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home spiral galaxy.', true, 0.0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'The closest large spiral galaxy to us.', false, 2.5);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'A small spiral galaxy in the Local Group.', false, 3.0);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'A distinctive galaxy with a bright nucleus.', false, 28.0);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'A classic spiral galaxy interacting with a smaller one.', false, 23.0);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 'A prominent starburst galaxy with a huge dust lane.', false, 11.0);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 'Earths only natural satellite.', true, 1737, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'The larger and closer of Mars two moons.', false, 11, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'The smaller and outer moon of Mars.', false, 6, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Volcanically active moon of Jupiter.', true, 1821, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Has an icy crust hiding a global ocean.', true, 1560, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'The largest moon in our solar system.', true, 2634, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'A heavily cratered, ancient world.', true, 2410, 5);
INSERT INTO public.moon VALUES (8, 'Mimas', 'Known for its giant crater resembling the Death Star.', true, 198, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Shoots plumes of icy water into space.', true, 252, 6);
INSERT INTO public.moon VALUES (10, 'Tethys', 'Composed almost entirely of water ice.', true, 531, 6);
INSERT INTO public.moon VALUES (11, 'Dione', 'Has heavily cratered terrain and bright ice cliffs.', true, 561, 6);
INSERT INTO public.moon VALUES (12, 'Rhea', 'A heavily cratered moon with a thin oxygen atmosphere.', true, 763, 6);
INSERT INTO public.moon VALUES (13, 'Titan', 'Has a thick atmosphere and liquid methane lakes.', true, 2574, 6);
INSERT INTO public.moon VALUES (14, 'Hyperion', 'A deeply cratered, sponge-like moon.', false, 135, 6);
INSERT INTO public.moon VALUES (15, 'Iapetus', 'Features a massive mountain ridge along its equator.', true, 734, 6);
INSERT INTO public.moon VALUES (16, 'Andromeda Lunar A', 'The brightest moon of Andromeda Rock.', true, 450, 8);
INSERT INTO public.moon VALUES (17, 'Andromeda Lunar B', 'A small potato-shaped rock orbiting Andromeda.', false, 25, 8);
INSERT INTO public.moon VALUES (18, 'Triangulum Outpost', 'A gas giant moon with a subterranean ocean.', true, 1120, 9);
INSERT INTO public.moon VALUES (19, 'Sombrero Shield', 'A large outer moon keeping the planetary ring stable.', true, 890, 10);
INSERT INTO public.moon VALUES (20, 'Whirlpool Tide', 'A tiny moon causing massive ocean tides on its planet.', false, 14, 11);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'The smallest and closest planet to the Sun.', 0, 87.97, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'A planet with a thick, toxic atmosphere.', 0, 224.70, false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home planet and the only known world with life.', 1, 365.25, false, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'The dusty, cold desert world with a thin atmosphere.', 2, 686.98, false, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'The largest planet in our solar system.', 95, 4332.59, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Adorned with a dazzling, complex system of icy rings.', 146, 10759.22, true, 1);
INSERT INTO public.planet VALUES (7, 'Sirius Prime', 'A scorching hot rocky planet orbiting Sirius.', 0, 4.25, false, 2);
INSERT INTO public.planet VALUES (8, 'Andromeda Rock', 'A massive rocky planet in the Andromeda system.', 3, 450.10, false, 3);
INSERT INTO public.planet VALUES (9, 'Triangulum Gas', 'A large gas giant with a faint ring system.', 5, 1200.50, true, 4);
INSERT INTO public.planet VALUES (10, 'Sombrero Giant', 'A super-Jupiter class planet with immense gravity.', 8, 3100.75, true, 5);
INSERT INTO public.planet VALUES (11, 'Whirlpool World', 'An ocean world orbiting its host star tightly.', 1, 12.40, false, 6);
INSERT INTO public.planet VALUES (12, 'Centaurus Exo', 'An exotic planet on the edge of its system.', 0, 98.00, false, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The star at the center of our Solar System.', 'Main Sequence', true, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'The brightest star in the night sky.', 'Main Sequence', true, 1);
INSERT INTO public.star VALUES (3, 'Alpheratz', 'A bright star located in the Andromeda galaxy.', 'Subgiant', true, 2);
INSERT INTO public.star VALUES (4, 'Triangulum Star A', 'A luminous star within Triangulum.', 'Giant', true, 3);
INSERT INTO public.star VALUES (5, 'Sombrero Core Star', 'A massive star near the Sombrero core.', 'Supergiant', true, 4);
INSERT INTO public.star VALUES (6, 'Whirlpool Supernova Source', 'A high-mass star in the Whirlpool arms.', 'Hypergiant', true, 5);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: comet comet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

