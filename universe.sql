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
    name character varying(100) NOT NULL,
    description text,
    is_active boolean,
    distance_from_earth integer,
    has_black_hole boolean,
    galaxy_type_id integer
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
-- Name: galaxy_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_type (
    galaxy_type_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text
);


ALTER TABLE public.galaxy_type OWNER TO freecodecamp;

--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_type_galaxy_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_type_galaxy_type_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_type_galaxy_type_id_seq OWNED BY public.galaxy_type.galaxy_type_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    is_spherical boolean,
    radius_in_km numeric,
    description text,
    discovery_year integer,
    planet_id integer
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
    name character varying(100) NOT NULL,
    is_habitable boolean,
    has_moons boolean,
    distance_from_star numeric,
    planet_types text,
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
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    is_spherical boolean,
    age_in_millions_of_years numeric,
    is_main_sequence boolean,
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
-- Name: galaxy_type galaxy_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type ALTER COLUMN galaxy_type_id SET DEFAULT nextval('public.galaxy_type_galaxy_type_id_seq'::regclass);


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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (3, 'Triangulum Galaxy - M33', 'sssssssssssss', true, 3433210, true, 1);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Known for its bright nucleus and a large central bulge.', true, 29, true, 1);
INSERT INTO public.galaxy VALUES (5, 'Black Eye', 'Has a spectacular dark band of absorbing dust in front of the nucleus.', false, 17, true, 1);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 'A classic spiral galaxy interacting with a smaller neighbor.', true, 24, true, 1);
INSERT INTO public.galaxy VALUES (7, 'Cigar Galaxy', 'A starburst galaxy in the constellation Ursa Major.', true, 12, true, 1);
INSERT INTO public.galaxy VALUES (8, 'Hoags Object', 'A rare non-typical galaxy of the type known as a ring galaxy.', false, 613, false, 1);
INSERT INTO public.galaxy VALUES (9, 'Cartwheel', 'Its visual appearance is similar to that of the spoked wheel of a chariot.', true, 500, true, 1);
INSERT INTO public.galaxy VALUES (10, 'Large Magellanic Cloud', 'A satellite galaxy of the Milky Way.', true, 0, false, 1);
INSERT INTO public.galaxy VALUES (1, 'Milky Way Galaxy', 'The galaxy that contains our Solar System.', true, 0, true, 1);
INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy - M31', 'A spiral galaxy in the constellation Triangulum.', true, 2403333, false, 1);


--
-- Data for Name: galaxy_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_type VALUES (1, 'Spiral', 'Disk-shaped with spiral arms');
INSERT INTO public.galaxy_type VALUES (2, 'Elliptical', 'Smooth, featureless light distribution');
INSERT INTO public.galaxy_type VALUES (3, 'Irregular', 'No particular shape');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', true, 1737.4, 'The only natural satellite of Earth.', -4500, 3);
INSERT INTO public.moon VALUES (2, 'Astra', true, 120.5, 'A newly discovered small spherical moon.', 2024, 3);
INSERT INTO public.moon VALUES (3, 'Echo', false, 15.2, 'A small, irregularly shaped captured asteroid.', 2025, 3);
INSERT INTO public.moon VALUES (4, 'Nova', true, 450.0, 'A bright moon with high albedo.', 2026, 3);
INSERT INTO public.moon VALUES (5, 'Zephyr', false, 8.4, 'A tiny moonlet in a distant orbit.', 2027, 3);
INSERT INTO public.moon VALUES (6, 'Iris', true, 312.2, 'A moon covered in frozen water ice.', 2028, 3);
INSERT INTO public.moon VALUES (7, 'Nyx', false, 45.0, 'Named after the Greek goddess of the night.', 2028, 3);
INSERT INTO public.moon VALUES (8, 'Orion-M', true, 890.0, 'Large satellite discovered by deep space survey.', 2029, 3);
INSERT INTO public.moon VALUES (9, 'Phoebe-II', false, 22.1, 'An asteroid-like moon with dark surface.', 2030, 3);
INSERT INTO public.moon VALUES (10, 'Vesper', true, 150.8, 'The last moon added to the terrestrial orbit system.', 2031, 3);
INSERT INTO public.moon VALUES (11, 'Astraea-Prime', true, 85.5, 'Small spherical satellite in outer stable orbit.', 2032, 3);
INSERT INTO public.moon VALUES (12, 'Echo-II', false, 12.0, 'Fragment of a captured planetesimal.', 2035, 3);
INSERT INTO public.moon VALUES (13, 'Nyx-Minor', false, 5.2, 'Dark surface object with irregular rotation.', 2038, 3);
INSERT INTO public.moon VALUES (14, 'Selene-B', true, 210.0, 'Secondary moon found behind the main Moon.', 2040, 3);
INSERT INTO public.moon VALUES (15, 'Thalassa-E', true, 45.0, 'Frozen crystalline moonlet.', 2042, 3);
INSERT INTO public.moon VALUES (16, 'Phoebe-E', false, 22.1, 'Small rocky body with heavy cratering.', 2045, 3);
INSERT INTO public.moon VALUES (17, 'Vesper-3', true, 130.4, 'Shiny metallic moon discovered by radar.', 2047, 3);
INSERT INTO public.moon VALUES (18, 'Helios-M', false, 9.8, 'Small captured asteroid in polar orbit.', 2049, 3);
INSERT INTO public.moon VALUES (19, 'Chronos-L', true, 55.0, 'A very old moonlet with a slow rotation.', 2050, 3);
INSERT INTO public.moon VALUES (20, 'Gaia-S1', false, 3.1, 'Tiny rocky fragment orbiting Earth.', 2052, 3);
INSERT INTO public.moon VALUES (21, 'Iris-7', true, 77.2, 'The 20th satellite recorded in Earth''s vicinity.', 2055, 3);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', false, false, 0.39, 'Terrestrial', 1);
INSERT INTO public.planet VALUES (2, 'Venus', false, false, 0.72, 'Terrestrial', 1);
INSERT INTO public.planet VALUES (3, 'Earth', true, true, 1.00, 'Terrestrial', 1);
INSERT INTO public.planet VALUES (4, 'Mars', false, true, 1.52, 'Terrestrial', 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', false, true, 5.20, 'Gas Giant', 1);
INSERT INTO public.planet VALUES (6, 'Saturn', false, true, 9.54, 'Gas Giant', 1);
INSERT INTO public.planet VALUES (7, 'Uranus', false, true, 19.22, 'Ice Giant', 1);
INSERT INTO public.planet VALUES (8, 'Neptune', false, true, 30.06, 'Ice Giant', 1);
INSERT INTO public.planet VALUES (9, 'Ceres', false, false, 2.77, 'Dwarf Planet', 1);
INSERT INTO public.planet VALUES (10, 'Eris', false, true, 67.78, 'Dwarf Planet', 1);
INSERT INTO public.planet VALUES (11, 'Haumea', false, true, 43.13, 'Dwarf Planet', 1);
INSERT INTO public.planet VALUES (12, 'Makemake', false, true, 45.72, 'Dwarf Planet', 1);
INSERT INTO public.planet VALUES (13, 'Sedna', false, false, 525.86, 'Detached Object', 1);
INSERT INTO public.planet VALUES (14, 'Quaoar', false, true, 43.69, 'Cubewano', 1);
INSERT INTO public.planet VALUES (15, 'Orcus', false, true, 39.41, 'Plutino', 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The star at the center of the Solar System.', true, 4600, true, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Small, low-mass star located in the Alpha Centauri System.', true, 4850, true, 1);
INSERT INTO public.star VALUES (3, 'Sirius A', 'The brightest star in the Earth night sky.', false, 242, true, 1);
INSERT INTO public.star VALUES (6, 'Betelgeuse', 'A red supergiant of spectral type M1-2.', true, 10, false, 1);
INSERT INTO public.star VALUES (7, 'Vega', 'The fifth-brightest star in the night sky.', true, 455, true, 1);
INSERT INTO public.star VALUES (8, 'Rigel', 'A blue supergiant star in the constellation of Orion.', NULL, 8, false, 1);
INSERT INTO public.star VALUES (9, 'Antares', 'A red supergiant in the constellation Scorpius.', NULL, 11, false, 1);
INSERT INTO public.star VALUES (10, 'Canopus', 'The brightest star in the southern constellation of Carina.', NULL, 25, false, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 10, true);


--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_type_galaxy_type_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 10, true);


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
-- Name: galaxy_type galaxy_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_name_key UNIQUE (name);


--
-- Name: galaxy_type galaxy_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_pkey PRIMARY KEY (galaxy_type_id);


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
-- Name: galaxy galaxy_galaxy_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_type_id_fkey FOREIGN KEY (galaxy_type_id) REFERENCES public.galaxy_type(galaxy_type_id);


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

