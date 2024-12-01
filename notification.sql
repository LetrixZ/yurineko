--
-- PostgreSQL database dump
--

-- Dumped from database version 16.6 (Debian 16.6-1.pgdg120+1)
-- Dumped by pg_dump version 16.6 (Debian 16.6-1.pgdg120+1)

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

DROP INDEX public.notification_m_user_id_m_is_view_idx;
DROP INDEX public.notification_m_user_id_m_is_read_idx;
DROP INDEX public.notification_m_type_m_object_id_m_created_at_m_is_view_idx;
DROP INDEX public.event_counter_m_last_emitted_at_idx;
ALTER TABLE ONLY public.user_notification_counter DROP CONSTRAINT user_notification_counter_pkey;
ALTER TABLE ONLY public.notification DROP CONSTRAINT notification_pkey;
ALTER TABLE ONLY public.event_counter DROP CONSTRAINT event_counter_pkey;
DROP TABLE public.user_notification_counter;
DROP TABLE public.notification;
DROP TABLE public.event_counter;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: event_counter; Type: TABLE; Schema: public; Owner: yurineko_notification
--

CREATE TABLE public.event_counter (
    m_id text NOT NULL,
    m_last_emitted_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    m_counter integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.event_counter OWNER TO yurineko_notification;

--
-- Name: notification; Type: TABLE; Schema: public; Owner: yurineko_notification
--

CREATE TABLE public.notification (
    m_user_id integer NOT NULL,
    m_id text NOT NULL,
    m_title text NOT NULL,
    m_body text NOT NULL,
    m_type text NOT NULL,
    m_icon text NOT NULL,
    m_image text NOT NULL,
    m_url text NOT NULL,
    m_is_read boolean DEFAULT false NOT NULL,
    m_is_view boolean DEFAULT false NOT NULL,
    m_object_id integer,
    m_sender_id integer,
    m_created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.notification OWNER TO yurineko_notification;

--
-- Name: user_notification_counter; Type: TABLE; Schema: public; Owner: yurineko_notification
--

CREATE TABLE public.user_notification_counter (
    m_user_id integer NOT NULL,
    m_counter integer DEFAULT 1 NOT NULL
);


ALTER TABLE public.user_notification_counter OWNER TO yurineko_notification;

--
-- Name: event_counter event_counter_pkey; Type: CONSTRAINT; Schema: public; Owner: yurineko_notification
--

ALTER TABLE ONLY public.event_counter
    ADD CONSTRAINT event_counter_pkey PRIMARY KEY (m_id);


--
-- Name: notification notification_pkey; Type: CONSTRAINT; Schema: public; Owner: yurineko_notification
--

ALTER TABLE ONLY public.notification
    ADD CONSTRAINT notification_pkey PRIMARY KEY (m_user_id, m_id);


--
-- Name: user_notification_counter user_notification_counter_pkey; Type: CONSTRAINT; Schema: public; Owner: yurineko_notification
--

ALTER TABLE ONLY public.user_notification_counter
    ADD CONSTRAINT user_notification_counter_pkey PRIMARY KEY (m_user_id);


--
-- Name: event_counter_m_last_emitted_at_idx; Type: INDEX; Schema: public; Owner: yurineko_notification
--

CREATE INDEX event_counter_m_last_emitted_at_idx ON public.event_counter USING btree (m_last_emitted_at);


--
-- Name: notification_m_type_m_object_id_m_created_at_m_is_view_idx; Type: INDEX; Schema: public; Owner: yurineko_notification
--

CREATE INDEX notification_m_type_m_object_id_m_created_at_m_is_view_idx ON public.notification USING btree (m_type, m_object_id, m_created_at, m_is_view);


--
-- Name: notification_m_user_id_m_is_read_idx; Type: INDEX; Schema: public; Owner: yurineko_notification
--

CREATE INDEX notification_m_user_id_m_is_read_idx ON public.notification USING btree (m_user_id, m_is_read);


--
-- Name: notification_m_user_id_m_is_view_idx; Type: INDEX; Schema: public; Owner: yurineko_notification
--

CREATE INDEX notification_m_user_id_m_is_view_idx ON public.notification USING btree (m_user_id, m_is_view);


--
-- PostgreSQL database dump complete
--

