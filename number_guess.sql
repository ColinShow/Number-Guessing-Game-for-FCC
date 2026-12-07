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

DROP DATABASE leaderboard;
--
-- Name: leaderboard; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE leaderboard WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE leaderboard OWNER TO freecodecamp;

\connect leaderboard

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
-- Name: leaderboard; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.leaderboard (
    username character varying(22) NOT NULL,
    games_played integer,
    high_score integer
);


ALTER TABLE public.leaderboard OWNER TO freecodecamp;

--
-- Data for Name: leaderboard; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.leaderboard VALUES ('user_1796617272092', 2, 423);
INSERT INTO public.leaderboard VALUES ('user_1796617272093', 5, 81);
INSERT INTO public.leaderboard VALUES ('user_1796617345727', 2, 135);
INSERT INTO public.leaderboard VALUES ('user_1796617345728', 5, 367);
INSERT INTO public.leaderboard VALUES ('Colin', 3, 10);
INSERT INTO public.leaderboard VALUES ('user_1796617493809', 2, 620);
INSERT INTO public.leaderboard VALUES ('user_1796617493810', 5, 896);
INSERT INTO public.leaderboard VALUES ('user_1796617527246', 2, 487);
INSERT INTO public.leaderboard VALUES ('user_1796617527247', 5, 686);


--
-- Name: leaderboard leaderboard_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.leaderboard
    ADD CONSTRAINT leaderboard_pkey PRIMARY KEY (username);


--
-- Name: leaderboard leaderboard_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.leaderboard
    ADD CONSTRAINT leaderboard_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

