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
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    type character varying(30),
    size integer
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
-- Name: mock; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.mock (
    mock_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL
);


ALTER TABLE public.mock OWNER TO freecodecamp;

--
-- Name: mock_mock_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.mock_mock_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.mock_mock_id_seq OWNER TO freecodecamp;

--
-- Name: mock_mock_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.mock_mock_id_seq OWNED BY public.mock.mock_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years numeric(6,1),
    size integer,
    distance_from_planet_in_km numeric(10,1)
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
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    type character varying(30),
    has_life boolean,
    is_spherical boolean,
    size integer,
    days_of_revolution integer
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
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    type character varying(30),
    distance_from_earth numeric(4,1),
    size integer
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
-- Name: mock mock_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mock ALTER COLUMN mock_id SET DEFAULT nextval('public.mock_mock_id_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'The galaxy containing the Sun and its Solar System, and therefore Earth.', 2000, 'Sb; Sbc; SB(rs)bc', 87400);
INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy', ' Andromeda, which is shortened from "Andromeda Galaxy", gets its name from the area of the sky in which it appears, the constellation of Andromeda.', 68468, 'SA(s)b', 659849);
INSERT INTO public.galaxy VALUES (3, 'Cartwheel Galaxy', 'The large Cartwheel Galaxy is the dominant member of the Cartwheel Galaxy group, consisting of four physically associated spiral galaxies. The three companions are referred to in several studies as G1, the smaller irregular blue Magellanic spiral; G2, the yellow compact spiral with a tidal tail; and G3, a more distant spiral often seen in wide field images.', 498489, 'S pec (Ring)', 6468486);
INSERT INTO public.galaxy VALUES (4, 'Alcyoneus', 'A low-exitation, Fanaroff and Riley Class II radio galaxy, one of the largest discovered.', 4698464, 'E(purported with 89% chance)', 46846468);
INSERT INTO public.galaxy VALUES (5, 'Comet Galaxy', 'The comet effect is caused by tidal stripping by its galaxy cluster', 1984941, 'dIrr', 9896846);
INSERT INTO public.galaxy VALUES (6, 'Black Eye Galaxy', 'aniosudhuiashdiusahdiuasbdiuasbnd ias diuas diuas ', 875657, '(R)SA(rs)ab', 84984194);


--
-- Data for Name: mock; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.mock VALUES (3, '2', '');
INSERT INTO public.mock VALUES (4, '3', '');
INSERT INTO public.mock VALUES (5, '4', '');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 1, 'Luna', 'Earth''s only natural satellite and the brightest object in our night sky.', 4.5, 3474, 384400.0);
INSERT INTO public.moon VALUES (2, 2, 'Phobos', 'The larger and closer of the two Martian moons, heavily cratered and irregularly shaped.', 4.5, 22, 9377.0);
INSERT INTO public.moon VALUES (3, 3, 'Deimos', 'The smaller, outermost moon of Mars, with a smooth surface appearance due to regolith infill.', 4.5, 12, 23460.0);
INSERT INTO public.moon VALUES (4, 4, 'Io', 'The most volcanically active body in the solar system, covered in sulfur and silicate lava.', 4.5, 3643, 421700.0);
INSERT INTO public.moon VALUES (5, 4, 'Europa', 'Features a smooth, bright icy crust covering a global subsurface liquid water ocean.', 4.5, 3121, 670900.0);
INSERT INTO public.moon VALUES (6, 4, 'Ganymede', 'The largest moon in the solar system, even bigger than the planet Mercury.', 4.5, 5268, 1070400.0);
INSERT INTO public.moon VALUES (7, 4, 'Callisto', 'The most heavily cratered object in the solar system, with an extremely ancient landscape.', 4.5, 4821, 1882700.0);
INSERT INTO public.moon VALUES (8, 5, 'Mimas', 'Distinguished by a massive impact crater that makes it look like the Death Star.', 4.5, 396, 185520.0);
INSERT INTO public.moon VALUES (9, 5, 'Enceladus', 'Geologically active moon with a subsurface ocean that shoots icy plumes into space.', 4.5, 504, 238020.0);
INSERT INTO public.moon VALUES (10, 5, 'Tethys', 'A mid-sized icy moon dominated by a massive trench system spanning three-quarters of its circumference.', 4.5, 1062, 294660.0);
INSERT INTO public.moon VALUES (11, 5, 'Dione', 'Features heavily cratered terrain and a network of bright, braided ice cliffs.', 4.5, 1122, 377400.0);
INSERT INTO public.moon VALUES (12, 5, 'Rhea', 'Saturn''s second-largest moon, consisting mostly of water ice with a rocky core.', 4.5, 1527, 527040.0);
INSERT INTO public.moon VALUES (13, 5, 'Titan', 'The only moon known to have a dense atmosphere and stable bodies of liquid surface methane.', 4.5, 5149, 1221830.0);
INSERT INTO public.moon VALUES (14, 5, 'Iapetus', 'Famous for its two-toned coloration and a massive equatorial ridge that gives it a walnut shape.', 4.5, 1469, 3561300.0);
INSERT INTO public.moon VALUES (15, 6, 'Miranda', 'Possesses the most extreme and varied topography in the solar system, with giant canyons and cliffs.', 4.5, 471, 129390.0);
INSERT INTO public.moon VALUES (16, 6, 'Ariel', 'The brightest and youngest-surfaced moon of Uranus, marked by complex valleys and faults.', 4.5, 1158, 191020.0);
INSERT INTO public.moon VALUES (17, 6, 'Umbriel', 'The darkest of Uranus''s large moons, heavily cratered and ancient.', 4.5, 1169, 266000.0);
INSERT INTO public.moon VALUES (18, 6, 'Titania', 'The largest moon of Uranus, featuring deep canyons and scarp networks.', 4.5, 1577, 435910.0);
INSERT INTO public.moon VALUES (19, 6, 'Oberon', 'The outermost large moon of Uranus, heavily cratered with a layer of dark material on crater floors.', 4.5, 1522, 583520.0);
INSERT INTO public.moon VALUES (20, 7, 'Triton', 'The largest moon of Neptune, featuring a retrograde orbit and active nitrogen geysers.', 4.5, 2706, 354760.0);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'Mercury', 'Mercury, the innermost planet of the solar system and the eighth in size and mass. Its closeness to the Sun and its smallness make it the most elusive of the planets visible to the unaided eye.', 564, 'Apollo', false, true, 6458, 321);
INSERT INTO public.planet VALUES (2, 3, 'Venus', 'Venus, second planet from the Sun and sixth in the solar system in size and mass. No planet approaches closer to Earth than Venus; at its nearest it is the closest large body to Earth other than the Moon.', 454, 'Female', false, true, 455, 574);
INSERT INTO public.planet VALUES (3, 4, 'Earth', 'Earth, third planet from the Sun and the fifth largest planet in the solar system in terms of size and mass. Its single most outstanding feature is that its near-surface environments are the only places in the universe known to harbour life.', 475687, 'Terra', true, true, 57, 545);
INSERT INTO public.planet VALUES (4, 1, 'Mars', 'Mars, fourth planet in the solar system in order of distance from the Sun and seventh in size and mass. It is a periodically conspicuous reddish object in the night sky.', 65465, 'Male', false, true, 564, 45247);
INSERT INTO public.planet VALUES (5, 2, 'Jupiter', 'Jupiter, the most massive planet of the solar system and the fifth in distance from the Sun. It is one of the brightest objects in the night sky; only the Moon, Venus, and sometimes Mars are more brilliant.', 457, 'Gaseous', false, true, 5744, 6665);
INSERT INTO public.planet VALUES (6, 6, 'Saturn', 'Saturn, second largest planet of the solar system in mass and size and the sixth nearest planet in distance to the Sun.', 2365, 'Crater', false, true, 2365, 999);
INSERT INTO public.planet VALUES (7, 3, 'Uranus', 'Uranus, seventh planet in distance from the Sun and the least massive of the solar system’s four giant, or Jovian, planets, which also include Jupiter, Saturn, and Neptune.', 5874, 'Butt-Hole', false, true, 3258, 5454);
INSERT INTO public.planet VALUES (8, 1, 'Neptune', 'Neptune, third most massive planet of the solar system and the eighth and outermost planet from the Sun.', 3254, 'Liar', false, true, 2365, 5698);
INSERT INTO public.planet VALUES (9, 4, 'CoRoT-7b', 'CoRoT-7b, the first extrasolar planet that was shown to be a rocky planet like Earth.', 32547, 'Extrasolar', false, false, 25887, 45654);
INSERT INTO public.planet VALUES (10, 2, 'Gliese 581', 'Gliese 581, extrasolar planetary system containing four planets.', 126546, 'Extrasolar', false, true, 2315, 6574896);
INSERT INTO public.planet VALUES (11, 6, 'HD 209458b', 'HD 209458b, the first extrasolar planet detected by its transit across its stars face and the first extrasolar planet whose mass was directly measured.', 354, 'Extrasolar', false, true, 4654, 5456);
INSERT INTO public.planet VALUES (12, 2, 'HIP 13044b', 'HIP 13044b, first extrasolar planet that was found orbiting a star that originated outside the Milky Way Galaxy.', 4564, 'Extrasolar', true, false, 6548, 469848);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'Sol (Sun)', 'The Sun is the star located at the centre of the Solar System', 4600, 'Solar', 149.6, 16516);
INSERT INTO public.star VALUES (2, 2, 'Altair', 'Altair, the brighest star in the northern constellation Aquila and the 12th brightest star in the sky.', 4651, 'Binary', 16.6, 68787);
INSERT INTO public.star VALUES (3, 3, 'Capella', 'Capella, sixth brightest star in the night sky and the brightest in the constellation Auriga, with an apparent visual magnitude of 0.08.', 6574, 'Giant', 42.6, 887687);
INSERT INTO public.star VALUES (4, 4, 'Arcturus', 'Arcturus, the fourth brightest star in the night sky, and the brightest star in the northern constellation Boötes, with an apparent visual magnitude of −0.05.', 65156, 'Solar', 63.2, 1321);
INSERT INTO public.star VALUES (5, 5, 'Praesepe', 'Praesepe, (catalog numbers NGC 2632 and M 44), open, or galactic, cluster of about 1,000 stars in the zodiacal constellation Cancer and located about 550 light-years from Earth.', 3615, 'Greek', 68.1, 5755);
INSERT INTO public.star VALUES (6, 6, 'Cor Caroli', 'Cor Caroli, binary star located 110 light-years from Earth in the constellation Canes Venatici and consisting of a brighter component (A) of visual magnitude 2.9 and a companion (B) of magnitude 5.5.', 676, 'Canes Venatici', 649.1, 67547);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: mock_mock_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.mock_mock_id_seq', 5, true);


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
-- Name: mock mock_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mock
    ADD CONSTRAINT mock_name_key UNIQUE (name);


--
-- Name: mock mock_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mock
    ADD CONSTRAINT mock_pkey PRIMARY KEY (mock_id);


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

