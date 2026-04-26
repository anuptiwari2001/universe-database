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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: constellation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(100) NOT NULL,
    abbreviation character varying(10),
    num_of_stars integer,
    area integer,
    distance numeric,
    description text,
    is_visible boolean,
    is_northern boolean,
    galaxy_id integer
);


ALTER TABLE public.constellation OWNER TO postgres;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellation_constellation_id_seq OWNER TO postgres;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    type character varying(50),
    age bigint,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    num_of_stars integer,
    distance numeric,
    description text,
    is_visible boolean,
    is_active boolean
);


ALTER TABLE public.galaxy OWNER TO postgres;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO postgres;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    radius double precision,
    planet_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    distance_from_planet integer
);


ALTER TABLE public.moon OWNER TO postgres;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO postgres;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    type character varying(50),
    radius double precision,
    star_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    distance_from_star integer
);


ALTER TABLE public.planet OWNER TO postgres;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO postgres;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    type character varying(50),
    temperature double precision,
    galaxy_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    age integer,
    is_visible boolean,
    is_active boolean
);


ALTER TABLE public.star OWNER TO postgres;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO postgres;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.constellation (constellation_id, name, abbreviation, num_of_stars, area, distance, description, is_visible, is_northern, galaxy_id) FROM stdin;
1	Orion	Ori	7	594	1344	One of the most recognizable constellations	t	f	1
2	Ursa Major	UMa	7	1280	100	Contains the Big Dipper asterism	t	t	1
3	Cassiopeia	Cas	5	598	550	W-shaped constellation in northern sky	t	t	1
\.


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.galaxy (galaxy_id, name, type, age, created_at, num_of_stars, distance, description, is_visible, is_active) FROM stdin;
1	Milky Way	Spiral	13600	2026-04-26 01:14:31.17489	400000	0	Our home galaxy	t	t
2	Andromeda	Spiral	10000	2026-04-26 01:14:31.17489	1000000	2537	Nearest spiral galaxy	t	t
3	Triangulum	Spiral	11000	2026-04-26 01:14:31.17489	40000	3000	Third largest in local group	t	t
4	Whirlpool	Spiral	400	2026-04-26 01:14:31.17489	160000	23000	Famous for its structure	t	t
5	Sombrero	Elliptical	13250	2026-04-26 01:14:31.17489	800000	29000	Looks like a sombrero hat	t	f
6	Centaurus A	Elliptical	13270	2026-04-26 01:14:31.17489	100000	13000	Closest radio galaxy	f	t
\.


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.moon (moon_id, name, radius, planet_id, created_at, distance_from_planet) FROM stdin;
1	Moon	1737	3	2026-04-26 01:14:31.199066	384
2	Phobos	11	4	2026-04-26 01:14:31.199066	9
3	Deimos	6	4	2026-04-26 01:14:31.199066	23
4	Io	1821	5	2026-04-26 01:14:31.199066	421
5	Europa	1560	5	2026-04-26 01:14:31.199066	670
6	Ganymede	2634	5	2026-04-26 01:14:31.199066	1070
7	Callisto	2410	5	2026-04-26 01:14:31.199066	1882
8	Titan	2575	6	2026-04-26 01:14:31.199066	1221
9	Enceladus	252	6	2026-04-26 01:14:31.199066	238
10	Mimas	198	6	2026-04-26 01:14:31.199066	185
11	Tethys	531	6	2026-04-26 01:14:31.199066	294
12	Dione	561	6	2026-04-26 01:14:31.199066	377
13	Rhea	764	6	2026-04-26 01:14:31.199066	527
14	Miranda	235	7	2026-04-26 01:14:31.199066	129
15	Ariel	578	7	2026-04-26 01:14:31.199066	190
16	Umbriel	584	7	2026-04-26 01:14:31.199066	265
17	Titania	788	7	2026-04-26 01:14:31.199066	435
18	Oberon	761	7	2026-04-26 01:14:31.199066	583
19	Triton	1353	8	2026-04-26 01:14:31.199066	354
20	Nereid	170	8	2026-04-26 01:14:31.199066	5513
\.


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.planet (planet_id, name, type, radius, star_id, created_at, distance_from_star) FROM stdin;
1	Mercury	Terrestrial	2439	1	2026-04-26 01:14:31.192481	57
2	Venus	Terrestrial	6051	1	2026-04-26 01:14:31.192481	108
3	Earth	Terrestrial	6371	1	2026-04-26 01:14:31.192481	149
4	Mars	Terrestrial	3389	1	2026-04-26 01:14:31.192481	227
5	Jupiter	Gas Giant	69911	1	2026-04-26 01:14:31.192481	778
6	Saturn	Gas Giant	58232	1	2026-04-26 01:14:31.192481	1429
7	Uranus	Ice Giant	25362	1	2026-04-26 01:14:31.192481	2871
8	Neptune	Ice Giant	24622	1	2026-04-26 01:14:31.192481	4495
9	Kepler-22b	Super Earth	15000	2	2026-04-26 01:14:31.192481	229
10	Kepler-442b	Super Earth	7500	3	2026-04-26 01:14:31.192481	194
11	Proxima b	Terrestrial	7000	5	2026-04-26 01:14:31.192481	7
12	Tau Ceti e	Super Earth	9000	6	2026-04-26 01:14:31.192481	90
\.


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.star (star_id, name, type, temperature, galaxy_id, created_at, age, is_visible, is_active) FROM stdin;
1	Sun	Yellow Dwarf	5778	1	2026-04-26 01:14:31.183205	4600	t	t
2	Sirius	White	9940	1	2026-04-26 01:14:31.183205	242	t	t
3	Betelgeuse	Red Supergiant	3500	1	2026-04-26 01:14:31.183205	8000	t	t
4	Rigel	Blue Supergiant	12100	1	2026-04-26 01:14:31.183205	8000	t	t
5	Proxima Centauri	Red Dwarf	3042	1	2026-04-26 01:14:31.183205	4850	f	t
6	Vega	White	9602	2	2026-04-26 01:14:31.183205	455	t	t
\.


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy unique_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_name UNIQUE (name);


--
-- Name: moon unique_moon_name; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon_name UNIQUE (name);


--
-- Name: planet unique_planet_name; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_name UNIQUE (name);


--
-- Name: star unique_star_name; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star_name UNIQUE (name);


--
-- Name: constellation constellation_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

