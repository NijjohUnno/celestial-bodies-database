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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    name character varying(50),
    size numeric(4,2) NOT NULL,
    speed numeric(4,2) NOT NULL,
    description text,
    active boolean,
    hazardous boolean,
    asteroid_id integer NOT NULL
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    no_of_stars integer,
    no_of_planets integer,
    mass numeric(4,2),
    description text,
    active boolean,
    visible boolean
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
    name character varying(50) NOT NULL,
    diameter_km integer,
    orbital_period_days integer,
    mass numeric(4,2),
    description text,
    active boolean,
    visible boolean,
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
    name character varying(50) NOT NULL,
    diameter_in_km integer,
    moons_count integer,
    mass numeric(4,2),
    description text,
    has_water boolean,
    has_life boolean,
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
    name character varying(50) NOT NULL,
    temperature integer,
    age_in_millions integer,
    mass numeric(4,2),
    description text,
    active boolean,
    visible boolean,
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES ('Astra-01', 12.50, 25.40, 'A medium sized rocky asteroid.', true, false, 1);
INSERT INTO public.asteroid VALUES ('Borealis-02', 8.75, 31.20, 'A fast moving asteroid with a dark surface.', true, false, 2);
INSERT INTO public.asteroid VALUES ('Cygnus-03', 45.60, 18.30, 'A large asteroid with an irregular shape.', true, true, 3);
INSERT INTO public.asteroid VALUES ('Draco-04', 6.40, 42.15, 'A small asteroid travelling at high speed.', true, false, 4);
INSERT INTO public.asteroid VALUES ('Eclipse-05', 28.90, 22.70, 'A rocky asteroid with a reflective surface.', true, true, 5);
INSERT INTO public.asteroid VALUES ('Fenix-06', 15.25, 35.80, 'A relatively small asteroid with a stable orbit.', true, false, 6);
INSERT INTO public.asteroid VALUES ('Gemini-07', 52.30, 16.45, 'A large asteroid with a slow orbital velocity.', true, true, 7);
INSERT INTO public.asteroid VALUES ('Helios-08', 9.80, 39.60, 'A small asteroid approaching the inner system.', true, false, 8);
INSERT INTO public.asteroid VALUES ('Icarus-09', 34.75, 27.35, 'An asteroid with an elongated orbit.', true, true, 9);
INSERT INTO public.asteroid VALUES ('Juno-10', 18.60, 29.90, 'A rocky body with a relatively stable trajectory.', true, false, 10);
INSERT INTO public.asteroid VALUES ('Kronos-11', 67.40, 12.80, 'A massive asteroid with a slow trajectory.', true, true, 11);
INSERT INTO public.asteroid VALUES ('Lyra-12', 5.95, 44.70, 'A small fast-moving asteroid.', true, false, 12);
INSERT INTO public.asteroid VALUES ('Meteor-13', 24.80, 33.25, 'A medium asteroid with a rocky composition.', true, false, 13);
INSERT INTO public.asteroid VALUES ('Nova-14', 41.35, 20.60, 'A large asteroid with an unusual orbit.', true, true, 14);
INSERT INTO public.asteroid VALUES ('Orion-15', 11.70, 37.45, 'A small asteroid with a bright surface.', true, false, 15);
INSERT INTO public.asteroid VALUES ('Phoenix-16', 73.25, 14.90, 'A large asteroid with significant mass.', false, true, 16);
INSERT INTO public.asteroid VALUES ('Quasar-17', 16.40, 32.75, 'A medium sized asteroid with a stable path.', true, false, 17);
INSERT INTO public.asteroid VALUES ('Rhea-18', 38.55, 24.10, 'A rocky asteroid with a fragmented surface.', true, true, 18);
INSERT INTO public.asteroid VALUES ('Solaris-19', 7.85, 41.30, 'A small asteroid travelling rapidly.', true, false, 19);
INSERT INTO public.asteroid VALUES ('Titan-20', 58.90, 17.55, 'A large asteroid with a distant orbit.', false, true, 20);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', 1000, 2500, 85.40, 'A large spiral galaxy.', true, true);
INSERT INTO public.galaxy VALUES (2, 'Milky Way', 800, 2200, 92.10, 'A spiral galaxy containing our solar system.', true, true);
INSERT INTO public.galaxy VALUES (3, 'Sombrero', 650, 1400, 74.30, 'A bright galaxy with a prominent central bulge.', true, true);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 720, 1800, 68.50, 'A well defined spiral galaxy.', true, true);
INSERT INTO public.galaxy VALUES (5, 'Triangulum', 450, 1100, 51.20, 'A smaller spiral galaxy.', true, true);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 580, 1300, 63.70, 'A ring shaped galaxy formed by a collision.', true, true);
INSERT INTO public.galaxy VALUES (7, 'Pinwheel', 690, 1600, 71.40, 'A face on spiral galaxy.', true, true);
INSERT INTO public.galaxy VALUES (8, 'Black Eye', 520, 1250, 59.80, 'A galaxy with a distinctive dark dust band.', true, true);
INSERT INTO public.galaxy VALUES (9, 'Centaurus A', 610, 900, 77.60, 'A galaxy with a strong radio source.', true, true);
INSERT INTO public.galaxy VALUES (10, 'Messier 87', 900, 1900, 96.20, 'A massive elliptical galaxy.', true, true);
INSERT INTO public.galaxy VALUES (11, 'Sculptor', 340, 750, 42.50, 'A nearby galaxy with active star formation.', true, true);
INSERT INTO public.galaxy VALUES (12, 'Bode', 480, 1000, 55.60, 'A bright spiral galaxy.', true, true);
INSERT INTO public.galaxy VALUES (13, 'Cigar', 390, 850, 48.90, 'A starburst galaxy with intense activity.', true, true);
INSERT INTO public.galaxy VALUES (14, 'Tadpole', 275, 600, 36.40, 'A galaxy with a long tidal tail.', true, false);
INSERT INTO public.galaxy VALUES (15, 'Antennae', 560, 1200, 61.30, 'Two interacting galaxies.', true, true);
INSERT INTO public.galaxy VALUES (16, 'Hercules', 430, 950, 53.70, 'A distant galaxy with active regions.', true, false);
INSERT INTO public.galaxy VALUES (17, 'Phoenix', 310, 680, 39.20, 'A faint galaxy with scattered star clusters.', false, false);
INSERT INTO public.galaxy VALUES (18, 'Dragonfly', 225, 500, 31.80, 'A diffuse galaxy with low surface brightness.', true, false);
INSERT INTO public.galaxy VALUES (19, 'Fireworks', 370, 820, 46.50, 'A galaxy with frequent stellar activity.', true, true);
INSERT INTO public.galaxy VALUES (20, 'Centaurus B', 290, 640, 34.70, 'A distant galaxy with an unusual structure.', false, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'Luna', 3474, 27, 0.01, 'A rocky moon with a heavily cratered surface.', true, true, 21);
INSERT INTO public.moon VALUES (22, 'Phobos', 23, 1, 0.01, 'A small irregular moon close to its planet.', true, true, 22);
INSERT INTO public.moon VALUES (23, 'Deimos', 13, 1, 0.01, 'A small distant moon with an irregular shape.', true, true, 23);
INSERT INTO public.moon VALUES (24, 'Selar', 1820, 18, 0.08, 'A rocky moon with large impact basins.', true, true, 24);
INSERT INTO public.moon VALUES (25, 'Neris', 2450, 32, 0.12, 'A large icy moon with a frozen surface.', true, true, 25);
INSERT INTO public.moon VALUES (26, 'Calypso', 980, 14, 0.04, 'A bright moon covered with icy plains.', true, true, 26);
INSERT INTO public.moon VALUES (27, 'Orion', 3100, 42, 0.18, 'A large moon with a thin atmosphere.', true, true, 27);
INSERT INTO public.moon VALUES (28, 'Vesta', 620, 9, 0.02, 'A small rocky moon with a rugged surface.', true, true, 28);
INSERT INTO public.moon VALUES (29, 'Thalia', 2750, 36, 0.15, 'An icy moon with deep surface valleys.', true, true, 29);
INSERT INTO public.moon VALUES (30, 'Eos', 4100, 55, 0.25, 'A large moon with a complex surface.', true, true, 30);
INSERT INTO public.moon VALUES (31, 'Rhea', 1520, 16, 0.06, 'A bright icy moon with a reflective surface.', true, true, 31);
INSERT INTO public.moon VALUES (32, 'Dione', 1120, 11, 0.04, 'A frozen moon with bright surface features.', true, true, 32);
INSERT INTO public.moon VALUES (33, 'Elara', 860, 21, 0.03, 'A distant irregular moon.', true, false, 33);
INSERT INTO public.moon VALUES (34, 'Nyx', 540, 7, 0.02, 'A dark rocky moon.', true, false, 34);
INSERT INTO public.moon VALUES (35, 'Astra', 1980, 28, 0.09, 'A large moon with icy mountains.', true, true, 35);
INSERT INTO public.moon VALUES (36, 'Phoebe', 220, 6, 0.01, 'A small dark outer moon.', false, false, 36);
INSERT INTO public.moon VALUES (37, 'Triton', 2700, 6, 0.14, 'A large icy moon with a thin atmosphere.', true, true, 37);
INSERT INTO public.moon VALUES (38, 'Miranda', 470, 2, 0.02, 'A small moon with unusual geological features.', true, true, 38);
INSERT INTO public.moon VALUES (39, 'Ariel', 1160, 3, 0.05, 'An icy moon with deep surface canyons.', true, true, 39);
INSERT INTO public.moon VALUES (40, 'Oberon', 1520, 13, 0.07, 'A distant icy moon with a dark surface.', true, true, 40);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (21, 'Aurelia', 12500, 2, 5.20, 'A rocky planet with a dense atmosphere.', true, false, 1);
INSERT INTO public.planet VALUES (22, 'Velora', 8900, 0, 2.80, 'A small and dry terrestrial planet.', false, false, 2);
INSERT INTO public.planet VALUES (23, 'Novera', 14200, 4, 6.40, 'A temperate planet with large oceans.', true, true, 3);
INSERT INTO public.planet VALUES (24, 'Caldris', 17600, 7, 8.70, 'A large planet with strong seasonal changes.', true, false, 4);
INSERT INTO public.planet VALUES (25, 'Elyra', 10300, 1, 4.10, 'A rocky world with a thin atmosphere.', false, false, 5);
INSERT INTO public.planet VALUES (26, 'Thalora', 22100, 12, 14.50, 'A massive planet covered largely by clouds.', true, false, 6);
INSERT INTO public.planet VALUES (27, 'Zerion', 7600, 0, 1.90, 'A small barren planet close to its star.', false, false, 7);
INSERT INTO public.planet VALUES (28, 'Marovia', 13400, 3, 5.90, 'A blue planet with extensive water systems.', true, true, 8);
INSERT INTO public.planet VALUES (29, 'Orvantis', 19800, 9, 11.30, 'A cold gas-rich planet with several moons.', false, false, 9);
INSERT INTO public.planet VALUES (30, 'Lunaris', 11500, 2, 4.80, 'A rocky planet with shallow seas.', true, false, 10);
INSERT INTO public.planet VALUES (31, 'Virelia', 9700, 1, 3.60, 'A warm planet with volcanic regions.', false, false, 11);
INSERT INTO public.planet VALUES (32, 'Dravon', 24500, 15, 18.20, 'A large outer planet with a thick atmosphere.', false, false, 12);
INSERT INTO public.planet VALUES (33, 'Selene', 12800, 5, 5.50, 'A temperate world with freshwater lakes.', true, true, 13);
INSERT INTO public.planet VALUES (34, 'Korvax', 8200, 0, 2.30, 'A rocky and heavily cratered planet.', false, false, 14);
INSERT INTO public.planet VALUES (35, 'Elvaris', 15900, 6, 9.40, 'A planet with extensive ice formations.', true, false, 15);
INSERT INTO public.planet VALUES (36, 'Tavora', 11000, 2, 4.30, 'A habitable planet with diverse ecosystems.', true, true, 16);
INSERT INTO public.planet VALUES (37, 'Nyxara', 7300, 0, 1.70, 'A dark and barren rocky world.', false, false, 17);
INSERT INTO public.planet VALUES (38, 'Arden', 14500, 4, 6.80, 'A green planet with large continents.', true, true, 18);
INSERT INTO public.planet VALUES (39, 'Solvane', 18700, 8, 10.60, 'A distant planet with a cold atmosphere.', false, false, 19);
INSERT INTO public.planet VALUES (40, 'Meridia', 9900, 1, 3.20, 'A small planet with underground water reserves.', true, false, 20);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sirius', 9940, 242, 2.06, 'A bright white star in a nearby system.', true, true, 1);
INSERT INTO public.star VALUES (2, 'Vega', 9600, 455, 2.14, 'A bright blue white star.', true, true, 2);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 3500, 8000, 18.00, 'A large red supergiant star.', true, true, 3);
INSERT INTO public.star VALUES (4, 'Rigel', 12100, 8600, 21.00, 'A massive blue supergiant.', true, true, 4);
INSERT INTO public.star VALUES (5, 'Procyon', 6530, 1870, 1.50, 'A bright star with a companion.', true, true, 5);
INSERT INTO public.star VALUES (6, 'Altair', 7550, 1250, 1.79, 'A rapidly rotating white star.', true, true, 6);
INSERT INTO public.star VALUES (7, 'Antares', 3400, 11000, 12.40, 'A red supergiant near the end of its life.', true, true, 7);
INSERT INTO public.star VALUES (8, 'Aldebaran', 3910, 6500, 1.16, 'An orange giant star.', true, true, 8);
INSERT INTO public.star VALUES (9, 'Spica', 22400, 12000, 10.30, 'A hot blue binary star system.', true, true, 9);
INSERT INTO public.star VALUES (10, 'Pollux', 4865, 7240, 1.91, 'An orange giant star.', true, true, 10);
INSERT INTO public.star VALUES (11, 'Deneb', 8525, 10000, 19.00, 'A luminous blue white supergiant.', true, true, 11);
INSERT INTO public.star VALUES (12, 'Arcturus', 4286, 7100, 1.08, 'An old orange giant star.', true, true, 12);
INSERT INTO public.star VALUES (13, 'Capella', 4970, 5900, 2.69, 'A bright multiple star system.', true, true, 13);
INSERT INTO public.star VALUES (14, 'Regulus', 12460, 1000, 3.40, 'A hot blue white star.', true, true, 14);
INSERT INTO public.star VALUES (15, 'Fomalhaut', 8590, 440, 1.92, 'A young bright star surrounded by debris.', true, true, 15);
INSERT INTO public.star VALUES (16, 'Canopus', 7350, 25, 8.50, 'A bright yellow white supergiant.', true, true, 16);
INSERT INTO public.star VALUES (17, 'Bellatrix', 22000, 25, 8.60, 'A hot blue giant star.', true, true, 17);
INSERT INTO public.star VALUES (18, 'Alnilam', 27500, 6, 40.00, 'A massive blue supergiant.', true, true, 18);
INSERT INTO public.star VALUES (19, 'Polaris', 6015, 70, 5.40, 'A famous yellow white supergiant.', true, true, 19);
INSERT INTO public.star VALUES (20, 'Mimosa', 27000, 8, 14.00, 'A hot blue giant star.', true, true, 20);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 20, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 20, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 40, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 40, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 20, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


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

