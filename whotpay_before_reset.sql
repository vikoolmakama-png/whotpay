--
-- PostgreSQL database dump
--

\restrict iegMp4eBFsmn95YH6peggXEKtNLBccyaJpv7aEg6QbNzz5pA4UfSPxihO6Vjx6z

-- Dumped from database version 18.7 (84da7d8)
-- Dumped by pg_dump version 18.7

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

--
-- Name: apexinvest; Type: SCHEMA; Schema: -; Owner: neondb_owner
--

CREATE SCHEMA apexinvest;


ALTER SCHEMA apexinvest OWNER TO neondb_owner;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: daily_reward_claims; Type: TABLE; Schema: apexinvest; Owner: neondb_owner
--

CREATE TABLE apexinvest.daily_reward_claims (
    id integer NOT NULL,
    user_id integer,
    investment_id integer,
    amount numeric(14,2) NOT NULL,
    claim_date date DEFAULT CURRENT_DATE NOT NULL,
    status text DEFAULT 'pending'::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE apexinvest.daily_reward_claims OWNER TO neondb_owner;

--
-- Name: daily_reward_claims_id_seq; Type: SEQUENCE; Schema: apexinvest; Owner: neondb_owner
--

CREATE SEQUENCE apexinvest.daily_reward_claims_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE apexinvest.daily_reward_claims_id_seq OWNER TO neondb_owner;

--
-- Name: daily_reward_claims_id_seq; Type: SEQUENCE OWNED BY; Schema: apexinvest; Owner: neondb_owner
--

ALTER SEQUENCE apexinvest.daily_reward_claims_id_seq OWNED BY apexinvest.daily_reward_claims.id;


--
-- Name: deposit_requests; Type: TABLE; Schema: apexinvest; Owner: neondb_owner
--

CREATE TABLE apexinvest.deposit_requests (
    id integer NOT NULL,
    user_id integer,
    sender_name text NOT NULL,
    amount numeric(14,2) NOT NULL,
    status text DEFAULT 'pending'::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE apexinvest.deposit_requests OWNER TO neondb_owner;

--
-- Name: deposit_requests_id_seq; Type: SEQUENCE; Schema: apexinvest; Owner: neondb_owner
--

CREATE SEQUENCE apexinvest.deposit_requests_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE apexinvest.deposit_requests_id_seq OWNER TO neondb_owner;

--
-- Name: deposit_requests_id_seq; Type: SEQUENCE OWNED BY; Schema: apexinvest; Owner: neondb_owner
--

ALTER SEQUENCE apexinvest.deposit_requests_id_seq OWNED BY apexinvest.deposit_requests.id;


--
-- Name: investments; Type: TABLE; Schema: apexinvest; Owner: neondb_owner
--

CREATE TABLE apexinvest.investments (
    id integer NOT NULL,
    user_id integer,
    plan text NOT NULL,
    amount numeric(14,2) NOT NULL,
    status text DEFAULT 'pending'::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE apexinvest.investments OWNER TO neondb_owner;

--
-- Name: investments_id_seq; Type: SEQUENCE; Schema: apexinvest; Owner: neondb_owner
--

CREATE SEQUENCE apexinvest.investments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE apexinvest.investments_id_seq OWNER TO neondb_owner;

--
-- Name: investments_id_seq; Type: SEQUENCE OWNED BY; Schema: apexinvest; Owner: neondb_owner
--

ALTER SEQUENCE apexinvest.investments_id_seq OWNED BY apexinvest.investments.id;


--
-- Name: referrals; Type: TABLE; Schema: apexinvest; Owner: neondb_owner
--

CREATE TABLE apexinvest.referrals (
    id integer NOT NULL,
    referrer_id integer,
    referred_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE apexinvest.referrals OWNER TO neondb_owner;

--
-- Name: referrals_id_seq; Type: SEQUENCE; Schema: apexinvest; Owner: neondb_owner
--

CREATE SEQUENCE apexinvest.referrals_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE apexinvest.referrals_id_seq OWNER TO neondb_owner;

--
-- Name: referrals_id_seq; Type: SEQUENCE OWNED BY; Schema: apexinvest; Owner: neondb_owner
--

ALTER SEQUENCE apexinvest.referrals_id_seq OWNED BY apexinvest.referrals.id;


--
-- Name: transactions; Type: TABLE; Schema: apexinvest; Owner: neondb_owner
--

CREATE TABLE apexinvest.transactions (
    id integer NOT NULL,
    user_id integer,
    type text NOT NULL,
    amount numeric(14,2) NOT NULL,
    status text DEFAULT 'pending'::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE apexinvest.transactions OWNER TO neondb_owner;

--
-- Name: transactions_id_seq; Type: SEQUENCE; Schema: apexinvest; Owner: neondb_owner
--

CREATE SEQUENCE apexinvest.transactions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE apexinvest.transactions_id_seq OWNER TO neondb_owner;

--
-- Name: transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: apexinvest; Owner: neondb_owner
--

ALTER SEQUENCE apexinvest.transactions_id_seq OWNED BY apexinvest.transactions.id;


--
-- Name: users; Type: TABLE; Schema: apexinvest; Owner: neondb_owner
--

CREATE TABLE apexinvest.users (
    id integer NOT NULL,
    fullname text NOT NULL,
    email text NOT NULL,
    phone text NOT NULL,
    username text NOT NULL,
    password text NOT NULL,
    balance numeric(14,2) DEFAULT 0,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE apexinvest.users OWNER TO neondb_owner;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: apexinvest; Owner: neondb_owner
--

CREATE SEQUENCE apexinvest.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE apexinvest.users_id_seq OWNER TO neondb_owner;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: apexinvest; Owner: neondb_owner
--

ALTER SEQUENCE apexinvest.users_id_seq OWNED BY apexinvest.users.id;


--
-- Name: withdrawals; Type: TABLE; Schema: apexinvest; Owner: neondb_owner
--

CREATE TABLE apexinvest.withdrawals (
    id integer NOT NULL,
    user_id integer,
    bank_name text NOT NULL,
    account_name text NOT NULL,
    account_number text NOT NULL,
    amount numeric(14,2) NOT NULL,
    status text DEFAULT 'pending'::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE apexinvest.withdrawals OWNER TO neondb_owner;

--
-- Name: withdrawals_id_seq; Type: SEQUENCE; Schema: apexinvest; Owner: neondb_owner
--

CREATE SEQUENCE apexinvest.withdrawals_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE apexinvest.withdrawals_id_seq OWNER TO neondb_owner;

--
-- Name: withdrawals_id_seq; Type: SEQUENCE OWNED BY; Schema: apexinvest; Owner: neondb_owner
--

ALTER SEQUENCE apexinvest.withdrawals_id_seq OWNED BY apexinvest.withdrawals.id;


--
-- Name: browser_sessions; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.browser_sessions (
    id integer NOT NULL,
    user_id integer NOT NULL,
    session_token text NOT NULL,
    last_seen timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    ended_at timestamp without time zone
);


ALTER TABLE public.browser_sessions OWNER TO neondb_owner;

--
-- Name: browser_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.browser_sessions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.browser_sessions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: daily_rewards; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.daily_rewards (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    plan_transaction_id bigint NOT NULL,
    reward_date date NOT NULL,
    amount double precision NOT NULL,
    status text DEFAULT 'APPROVED'::text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.daily_rewards OWNER TO neondb_owner;

--
-- Name: daily_rewards_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.daily_rewards ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.daily_rewards_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: deposit; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.deposit (
    id integer NOT NULL,
    user_id integer NOT NULL,
    amount numeric(12,2) NOT NULL,
    tx_hash character varying(150) NOT NULL,
    network character varying(60) NOT NULL,
    status character varying(20) NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.deposit OWNER TO neondb_owner;

--
-- Name: deposit_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.deposit_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.deposit_id_seq OWNER TO neondb_owner;

--
-- Name: deposit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.deposit_id_seq OWNED BY public.deposit.id;


--
-- Name: deposit_requests; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.deposit_requests (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    sender_name text NOT NULL,
    amount integer NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    reviewed_at timestamp without time zone
);


ALTER TABLE public.deposit_requests OWNER TO neondb_owner;

--
-- Name: deposit_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.deposit_requests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.deposit_requests_id_seq OWNER TO neondb_owner;

--
-- Name: deposit_requests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.deposit_requests_id_seq OWNED BY public.deposit_requests.id;


--
-- Name: deposits; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.deposits (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    amount bigint NOT NULL,
    sender_name text DEFAULT ''::text NOT NULL,
    status text DEFAULT 'Pending'::text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    reviewed_at timestamp without time zone,
    reviewed_by text,
    CONSTRAINT deposits_amount_check CHECK ((amount > 0))
);


ALTER TABLE public.deposits OWNER TO neondb_owner;

--
-- Name: deposits_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.deposits ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.deposits_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: device_bindings; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.device_bindings (
    id integer NOT NULL,
    user_id integer NOT NULL,
    device_hash text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    last_seen timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.device_bindings OWNER TO neondb_owner;

--
-- Name: device_bindings_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.device_bindings ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.device_bindings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: device_registrations; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.device_registrations (
    id integer NOT NULL,
    device_hash text NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.device_registrations OWNER TO neondb_owner;

--
-- Name: device_registrations_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.device_registrations ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.device_registrations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: exchange; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.exchange (
    id integer NOT NULL,
    user_one_id integer NOT NULL,
    user_two_id integer NOT NULL,
    started_at timestamp without time zone,
    completed_at timestamp without time zone,
    status character varying(20)
);


ALTER TABLE public.exchange OWNER TO neondb_owner;

--
-- Name: exchange_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.exchange_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.exchange_id_seq OWNER TO neondb_owner;

--
-- Name: exchange_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.exchange_id_seq OWNED BY public.exchange.id;


--
-- Name: farm_activations; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.farm_activations (
    id integer NOT NULL,
    user_id integer NOT NULL,
    plan_name text NOT NULL,
    capital numeric(12,2) NOT NULL,
    daily_reward numeric(12,2) NOT NULL,
    days_paid integer DEFAULT 0 NOT NULL,
    activated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    next_reward_at timestamp without time zone NOT NULL,
    status text DEFAULT 'active'::text NOT NULL
);


ALTER TABLE public.farm_activations OWNER TO neondb_owner;

--
-- Name: farm_activations_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.farm_activations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.farm_activations_id_seq OWNER TO neondb_owner;

--
-- Name: farm_activations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.farm_activations_id_seq OWNED BY public.farm_activations.id;


--
-- Name: farm_transactions; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.farm_transactions (
    id integer NOT NULL,
    user_id integer NOT NULL,
    transaction_type text NOT NULL,
    amount numeric(12,2) NOT NULL,
    status text DEFAULT 'completed'::text NOT NULL,
    description text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.farm_transactions OWNER TO neondb_owner;

--
-- Name: farm_transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.farm_transactions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.farm_transactions_id_seq OWNER TO neondb_owner;

--
-- Name: farm_transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.farm_transactions_id_seq OWNED BY public.farm_transactions.id;


--
-- Name: game_sessions; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.game_sessions (
    id integer NOT NULL,
    user_id integer NOT NULL,
    entry_fee integer NOT NULL,
    prize integer NOT NULL,
    status text DEFAULT 'started'::text NOT NULL,
    result_verified integer DEFAULT 0 NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    settled_at timestamp without time zone
);


ALTER TABLE public.game_sessions OWNER TO neondb_owner;

--
-- Name: game_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.game_sessions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.game_sessions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: investment; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.investment (
    id integer NOT NULL,
    user_id integer NOT NULL,
    amount numeric(12,2) NOT NULL,
    daily_reward numeric(12,2) NOT NULL,
    status character varying(20) NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.investment OWNER TO neondb_owner;

--
-- Name: investment_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.investment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.investment_id_seq OWNER TO neondb_owner;

--
-- Name: investment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.investment_id_seq OWNED BY public.investment.id;


--
-- Name: investments; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.investments (
    id integer NOT NULL,
    user_id integer,
    plan text NOT NULL,
    amount numeric(14,2) NOT NULL,
    status text DEFAULT 'pending'::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.investments OWNER TO neondb_owner;

--
-- Name: investments_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.investments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.investments_id_seq OWNER TO neondb_owner;

--
-- Name: investments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.investments_id_seq OWNED BY public.investments.id;


--
-- Name: message; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.message (
    id integer NOT NULL,
    exchange_id integer NOT NULL,
    sender_id integer NOT NULL,
    body text NOT NULL,
    image_filename character varying(255),
    created_at timestamp without time zone
);


ALTER TABLE public.message OWNER TO neondb_owner;

--
-- Name: message_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.message_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.message_id_seq OWNER TO neondb_owner;

--
-- Name: message_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.message_id_seq OWNED BY public.message.id;


--
-- Name: message_read; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.message_read (
    id integer NOT NULL,
    user_id integer NOT NULL,
    exchange_id integer NOT NULL,
    last_read_at timestamp without time zone
);


ALTER TABLE public.message_read OWNER TO neondb_owner;

--
-- Name: message_read_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.message_read_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.message_read_id_seq OWNER TO neondb_owner;

--
-- Name: message_read_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.message_read_id_seq OWNED BY public.message_read.id;


--
-- Name: messages; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.messages (
    id integer NOT NULL,
    sender_id integer NOT NULL,
    receiver_id integer NOT NULL,
    message text,
    image_filename text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    read_at timestamp without time zone
);


ALTER TABLE public.messages OWNER TO neondb_owner;

--
-- Name: messages_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.messages ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.messages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: notifications; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.notifications (
    id integer NOT NULL,
    user_id integer NOT NULL,
    type text NOT NULL,
    message text NOT NULL,
    related_user_id integer,
    related_request_id integer,
    is_read integer DEFAULT 0,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.notifications OWNER TO neondb_owner;

--
-- Name: notifications_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.notifications ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.notifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: payment; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.payment (
    id integer NOT NULL,
    user_id integer NOT NULL,
    amount integer NOT NULL,
    method character varying(30),
    account_number character varying(30),
    account_name character varying(160),
    sender_name character varying(160) NOT NULL,
    proof_filename character varying(255),
    reference character varying(120) NOT NULL,
    status character varying(20),
    submitted_at timestamp without time zone,
    reviewed_at timestamp without time zone,
    access_started_at timestamp without time zone,
    access_expires_at timestamp without time zone,
    admin_note text
);


ALTER TABLE public.payment OWNER TO neondb_owner;

--
-- Name: payment_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.payment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_id_seq OWNER TO neondb_owner;

--
-- Name: payment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.payment_id_seq OWNED BY public.payment.id;


--
-- Name: payment_submissions; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.payment_submissions (
    id integer NOT NULL,
    user_id integer NOT NULL,
    sender_name text NOT NULL,
    amount integer NOT NULL,
    payment_method text NOT NULL,
    payment_account text NOT NULL,
    payment_account_name text NOT NULL,
    screenshot_filename text NOT NULL,
    status text DEFAULT 'pending'::text,
    rejection_reason text,
    submitted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    reviewed_at timestamp without time zone,
    reviewed_by text
);


ALTER TABLE public.payment_submissions OWNER TO neondb_owner;

--
-- Name: payment_submissions_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.payment_submissions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.payment_submissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: referral_access; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.referral_access (
    id integer NOT NULL,
    user_id integer NOT NULL,
    paid_until timestamp without time zone,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.referral_access OWNER TO neondb_owner;

--
-- Name: referral_access_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.referral_access ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.referral_access_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: referral_commissions; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.referral_commissions (
    id bigint NOT NULL,
    referred_user_id bigint NOT NULL,
    referrer_id bigint NOT NULL,
    plan_name text NOT NULL,
    activation_fee bigint NOT NULL,
    commission_amount bigint NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT referral_commissions_activation_fee_check CHECK ((activation_fee > 0)),
    CONSTRAINT referral_commissions_commission_amount_check CHECK ((commission_amount >= 0))
);


ALTER TABLE public.referral_commissions OWNER TO neondb_owner;

--
-- Name: referral_commissions_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.referral_commissions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.referral_commissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: referral_request; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.referral_request (
    id integer NOT NULL,
    requester_id integer NOT NULL,
    recipient_id integer NOT NULL,
    status character varying(20),
    created_at timestamp without time zone,
    responded_at timestamp without time zone
);


ALTER TABLE public.referral_request OWNER TO neondb_owner;

--
-- Name: referral_request_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.referral_request_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.referral_request_id_seq OWNER TO neondb_owner;

--
-- Name: referral_request_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.referral_request_id_seq OWNED BY public.referral_request.id;


--
-- Name: referral_requests; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.referral_requests (
    id integer NOT NULL,
    sender_id integer NOT NULL,
    receiver_id integer NOT NULL,
    status text DEFAULT 'pending'::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    accepted_at timestamp without time zone,
    started_at timestamp without time zone,
    completed_at timestamp without time zone
);


ALTER TABLE public.referral_requests OWNER TO neondb_owner;

--
-- Name: referral_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.referral_requests ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.referral_requests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: referral_rewards; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.referral_rewards (
    plan_transaction_id integer NOT NULL,
    inviter_user_id integer NOT NULL,
    referred_user_id integer NOT NULL,
    reward_amount double precision NOT NULL,
    transaction_id integer NOT NULL
);


ALTER TABLE public.referral_rewards OWNER TO neondb_owner;

--
-- Name: referrals; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.referrals (
    id integer NOT NULL,
    referrer_id integer,
    referred_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.referrals OWNER TO neondb_owner;

--
-- Name: referrals_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.referrals_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.referrals_id_seq OWNER TO neondb_owner;

--
-- Name: referrals_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.referrals_id_seq OWNED BY public.referrals.id;


--
-- Name: report; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.report (
    id integer NOT NULL,
    reporter_id integer NOT NULL,
    reported_user_id integer NOT NULL,
    exchange_id integer,
    reason character varying(120) NOT NULL,
    details text,
    status character varying(20),
    created_at timestamp without time zone
);


ALTER TABLE public.report OWNER TO neondb_owner;

--
-- Name: report_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.report_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.report_id_seq OWNER TO neondb_owner;

--
-- Name: report_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.report_id_seq OWNED BY public.report.id;


--
-- Name: reward_claim; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.reward_claim (
    id integer NOT NULL,
    user_id integer NOT NULL,
    investment_id integer NOT NULL,
    amount numeric(12,2) NOT NULL,
    status character varying(20) NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.reward_claim OWNER TO neondb_owner;

--
-- Name: reward_claim_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.reward_claim_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reward_claim_id_seq OWNER TO neondb_owner;

--
-- Name: reward_claim_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.reward_claim_id_seq OWNED BY public.reward_claim.id;


--
-- Name: reward_pool; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.reward_pool (
    id integer NOT NULL,
    balance numeric(12,2) NOT NULL
);


ALTER TABLE public.reward_pool OWNER TO neondb_owner;

--
-- Name: reward_pool_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.reward_pool_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reward_pool_id_seq OWNER TO neondb_owner;

--
-- Name: reward_pool_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.reward_pool_id_seq OWNED BY public.reward_pool.id;


--
-- Name: task_submissions; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.task_submissions (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    task_id bigint NOT NULL,
    submitted_username text NOT NULL,
    reward double precision NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.task_submissions OWNER TO neondb_owner;

--
-- Name: task_submissions_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.task_submissions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.task_submissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: tasks; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tasks (
    id bigint NOT NULL,
    title text NOT NULL,
    instructions text DEFAULT ''::text NOT NULL,
    reward double precision DEFAULT 0 NOT NULL,
    plan text DEFAULT 'All'::text NOT NULL,
    status text DEFAULT 'Active'::text NOT NULL,
    task_link text DEFAULT ''::text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.tasks OWNER TO neondb_owner;

--
-- Name: tasks_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tasks ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.tasks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: transactions; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.transactions (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    kind text NOT NULL,
    amount double precision NOT NULL,
    details text NOT NULL,
    status text DEFAULT 'PENDING'::text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.transactions OWNER TO neondb_owner;

--
-- Name: transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.transactions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.transactions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: user; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public."user" (
    id integer NOT NULL,
    full_name character varying(120) NOT NULL,
    email character varying(160) NOT NULL,
    username character varying(80) NOT NULL,
    password_hash character varying(255) NOT NULL,
    referral_code character varying(30) NOT NULL,
    referred_by character varying(30),
    referral_balance integer NOT NULL,
    is_admin boolean,
    is_banned boolean,
    last_seen timestamp without time zone,
    balance numeric(12,2) DEFAULT 0 NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public."user" OWNER TO neondb_owner;

--
-- Name: user_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_id_seq OWNER TO neondb_owner;

--
-- Name: user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.user_id_seq OWNED BY public."user".id;


--
-- Name: user_reports; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.user_reports (
    id integer NOT NULL,
    reporter_id integer NOT NULL,
    reported_user_id integer NOT NULL,
    exchange_id integer,
    reason text NOT NULL,
    details text,
    status text DEFAULT 'pending'::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.user_reports OWNER TO neondb_owner;

--
-- Name: user_reports_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.user_reports ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.user_reports_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name text NOT NULL,
    username text NOT NULL,
    email text NOT NULL,
    referral_code text,
    password text NOT NULL,
    invite_code text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    banned integer DEFAULT 0,
    last_seen timestamp without time zone,
    bonus_exchanges integer DEFAULT 0,
    referred_by integer,
    phone text,
    full_name text,
    device_token text,
    balance integer DEFAULT 0 NOT NULL,
    active_plan text,
    fullname character varying(120),
    password_hash text,
    is_admin boolean DEFAULT false NOT NULL,
    referral_reward_paid boolean DEFAULT false NOT NULL
);


ALTER TABLE public.users OWNER TO neondb_owner;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.users ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: welcome_bonuses; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.welcome_bonuses (
    user_id integer NOT NULL,
    transaction_id integer NOT NULL
);


ALTER TABLE public.welcome_bonuses OWNER TO neondb_owner;

--
-- Name: withdrawal; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.withdrawal (
    id integer NOT NULL,
    user_id integer NOT NULL,
    amount numeric(12,2) NOT NULL,
    wallet character varying(100) NOT NULL,
    network character varying(60) NOT NULL,
    status character varying(20) NOT NULL,
    payout_tx_hash character varying(150),
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.withdrawal OWNER TO neondb_owner;

--
-- Name: withdrawal_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.withdrawal_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.withdrawal_id_seq OWNER TO neondb_owner;

--
-- Name: withdrawal_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.withdrawal_id_seq OWNED BY public.withdrawal.id;


--
-- Name: withdrawal_requests; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.withdrawal_requests (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    bank_name text NOT NULL,
    account_name text NOT NULL,
    account_number text NOT NULL,
    amount integer NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    reviewed_at timestamp without time zone
);


ALTER TABLE public.withdrawal_requests OWNER TO neondb_owner;

--
-- Name: withdrawal_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.withdrawal_requests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.withdrawal_requests_id_seq OWNER TO neondb_owner;

--
-- Name: withdrawal_requests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.withdrawal_requests_id_seq OWNED BY public.withdrawal_requests.id;


--
-- Name: withdrawals; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.withdrawals (
    id integer NOT NULL,
    user_id integer NOT NULL,
    amount integer,
    method text,
    account_name text,
    account_number text,
    bank_name text,
    status text,
    rejection_reason text,
    submitted_at timestamp without time zone,
    reviewed_at timestamp without time zone,
    reviewed_by integer
);


ALTER TABLE public.withdrawals OWNER TO neondb_owner;

--
-- Name: withdrawals_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.withdrawals ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.withdrawals_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: daily_reward_claims id; Type: DEFAULT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.daily_reward_claims ALTER COLUMN id SET DEFAULT nextval('apexinvest.daily_reward_claims_id_seq'::regclass);


--
-- Name: deposit_requests id; Type: DEFAULT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.deposit_requests ALTER COLUMN id SET DEFAULT nextval('apexinvest.deposit_requests_id_seq'::regclass);


--
-- Name: investments id; Type: DEFAULT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.investments ALTER COLUMN id SET DEFAULT nextval('apexinvest.investments_id_seq'::regclass);


--
-- Name: referrals id; Type: DEFAULT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.referrals ALTER COLUMN id SET DEFAULT nextval('apexinvest.referrals_id_seq'::regclass);


--
-- Name: transactions id; Type: DEFAULT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.transactions ALTER COLUMN id SET DEFAULT nextval('apexinvest.transactions_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.users ALTER COLUMN id SET DEFAULT nextval('apexinvest.users_id_seq'::regclass);


--
-- Name: withdrawals id; Type: DEFAULT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.withdrawals ALTER COLUMN id SET DEFAULT nextval('apexinvest.withdrawals_id_seq'::regclass);


--
-- Name: deposit id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.deposit ALTER COLUMN id SET DEFAULT nextval('public.deposit_id_seq'::regclass);


--
-- Name: deposit_requests id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.deposit_requests ALTER COLUMN id SET DEFAULT nextval('public.deposit_requests_id_seq'::regclass);


--
-- Name: exchange id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.exchange ALTER COLUMN id SET DEFAULT nextval('public.exchange_id_seq'::regclass);


--
-- Name: farm_activations id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.farm_activations ALTER COLUMN id SET DEFAULT nextval('public.farm_activations_id_seq'::regclass);


--
-- Name: farm_transactions id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.farm_transactions ALTER COLUMN id SET DEFAULT nextval('public.farm_transactions_id_seq'::regclass);


--
-- Name: investment id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.investment ALTER COLUMN id SET DEFAULT nextval('public.investment_id_seq'::regclass);


--
-- Name: investments id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.investments ALTER COLUMN id SET DEFAULT nextval('public.investments_id_seq'::regclass);


--
-- Name: message id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.message ALTER COLUMN id SET DEFAULT nextval('public.message_id_seq'::regclass);


--
-- Name: message_read id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.message_read ALTER COLUMN id SET DEFAULT nextval('public.message_read_id_seq'::regclass);


--
-- Name: payment id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.payment ALTER COLUMN id SET DEFAULT nextval('public.payment_id_seq'::regclass);


--
-- Name: referral_request id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referral_request ALTER COLUMN id SET DEFAULT nextval('public.referral_request_id_seq'::regclass);


--
-- Name: referrals id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referrals ALTER COLUMN id SET DEFAULT nextval('public.referrals_id_seq'::regclass);


--
-- Name: report id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.report ALTER COLUMN id SET DEFAULT nextval('public.report_id_seq'::regclass);


--
-- Name: reward_claim id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.reward_claim ALTER COLUMN id SET DEFAULT nextval('public.reward_claim_id_seq'::regclass);


--
-- Name: reward_pool id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.reward_pool ALTER COLUMN id SET DEFAULT nextval('public.reward_pool_id_seq'::regclass);


--
-- Name: user id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public."user" ALTER COLUMN id SET DEFAULT nextval('public.user_id_seq'::regclass);


--
-- Name: withdrawal id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.withdrawal ALTER COLUMN id SET DEFAULT nextval('public.withdrawal_id_seq'::regclass);


--
-- Name: withdrawal_requests id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.withdrawal_requests ALTER COLUMN id SET DEFAULT nextval('public.withdrawal_requests_id_seq'::regclass);


--
-- Data for Name: daily_reward_claims; Type: TABLE DATA; Schema: apexinvest; Owner: neondb_owner
--

COPY apexinvest.daily_reward_claims (id, user_id, investment_id, amount, claim_date, status, created_at) FROM stdin;
1	1	1	200.00	2026-11-19	completed	2026-11-19 16:14:56.849144
\.


--
-- Data for Name: deposit_requests; Type: TABLE DATA; Schema: apexinvest; Owner: neondb_owner
--

COPY apexinvest.deposit_requests (id, user_id, sender_name, amount, status, created_at) FROM stdin;
1	1	Vikool Makama	5000.00	approved	2026-11-19 15:59:42.864107
\.


--
-- Data for Name: investments; Type: TABLE DATA; Schema: apexinvest; Owner: neondb_owner
--

COPY apexinvest.investments (id, user_id, plan, amount, status, created_at) FROM stdin;
1	1	VIP 1	3000.00	active	2026-11-19 16:14:36.420948
\.


--
-- Data for Name: referrals; Type: TABLE DATA; Schema: apexinvest; Owner: neondb_owner
--

COPY apexinvest.referrals (id, referrer_id, referred_id, created_at) FROM stdin;
\.


--
-- Data for Name: transactions; Type: TABLE DATA; Schema: apexinvest; Owner: neondb_owner
--

COPY apexinvest.transactions (id, user_id, type, amount, status, created_at) FROM stdin;
1	1	Deposit approved	5000.00	completed	2026-11-19 16:00:17.157722
2	1	Withdrawal approved	-1000.00	completed	2026-11-19 16:02:08.909928
3	1	Investment activation - VIP 1	-3000.00	completed	2026-11-19 16:14:36.420948
4	1	Daily reward - VIP 1	200.00	completed	2026-11-19 16:14:56.849144
5	2	Welcome Bonus	400.00	completed	2026-11-19 16:49:52.951663
6	3	Welcome Bonus	400.00	completed	2026-11-19 16:53:27.908323
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: apexinvest; Owner: neondb_owner
--

COPY apexinvest.users (id, fullname, email, phone, username, password, balance, created_at) FROM stdin;
1	Vikool Makama	jme54378@gmail.com	0801234567	mooto	scrypt:32768:8:1$ptgPfBsD501gqRDY$93ed31eb8c134ade1dfb88c701549b7f99a7ce58f83f21806cbae9b75d926abda5fe1f5fce5451ad7272b534ecabf10fde1981a0aef6dc3dc2855b4e844c90f5	500.00	2026-11-19 15:10:33.963565
2	Betto	taskwork@gmail.com	09034960760	betto	scrypt:32768:8:1$IeBEfSjORlNGeewy$f5125cd8e447c6a67e2b8036e6547afaa537cac2fb6ef4eb8eccd0f46ecbd034a5844b937dd377ec7a59b2820238eb898fd92994cecd3926b2664ae24520cf42	400.00	2026-11-19 16:49:52.951663
3	Bbbbbvv	a@gmail.com	12345678901	bbbbb	scrypt:32768:8:1$guQo5XwQX0BaEKyF$62510c2e668c3ed6af2b8ae03e55fe98cf7be3b9b3b892d245ae93defffe87bf7334b38639b2f8c34ae9bd1faf7ee52d7ea3a33c79cfc90f0433ff723b9ccb7a	400.00	2026-11-19 16:53:27.908323
\.


--
-- Data for Name: withdrawals; Type: TABLE DATA; Schema: apexinvest; Owner: neondb_owner
--

COPY apexinvest.withdrawals (id, user_id, bank_name, account_name, account_number, amount, status, created_at) FROM stdin;
1	1	Opay	Jimmy Makama	8131602095	1000.00	approved	2026-11-19 16:01:14.406443
2	1	Ip	Jimmy Makama	8131602095	700.00	pending	2026-11-19 16:14:20.551497
\.


--
-- Data for Name: browser_sessions; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.browser_sessions (id, user_id, session_token, last_seen, ended_at) FROM stdin;
1	2	c5JQTw1yn0u996QjobexOyQwYZDDBXJQsP68mn0pHnQ	2026-09-22 07:26:16	\N
2	2	cLEwL5cL55FLItwbyx-dfLkWyYk-JpP9dkoOWe_V4Yk	2026-09-22 07:27:08	\N
3	1	uZek3raca2717seLSPpavbFnYL7vnNl0m7npZnhVrtM	2026-09-22 07:33:59	2026-09-22 07:34:11
4	2	RNtMyKmEcVIDMUWL9cmxBqvPpScDCIxICn4P5uqYym8	2026-09-22 07:34:56	\N
5	2	fJyqvrY627cnDkMCqrrCFoLDzroamEDPfGZ8nNPZBNE	2026-09-22 07:43:54	2026-09-22 07:43:57
6	1	nAtdx9lCUusMyrCjBA7PEDusz6VzMUvoW43oKZwDUWg	2026-09-22 07:45:27	2026-09-22 07:45:33
7	2	2HDoPBD3eYqpnOX9_AaJka9IZE80sJgSz9utzlQ7l50	2026-09-22 07:54:21	2026-09-22 07:54:28
8	1	UYDj3dFja3OEDrrrjfkYuuHGMTbNt1KxsGthVzeyQ8E	2026-09-22 07:55:33	2026-09-22 07:55:36
9	2	Ix2J4QYO0X7fZRD9r9vZ-Trq1VY7U5oyN2Wrwfko39E	2026-09-22 07:59:29	\N
10	3	pPJuAjQnnkT689ncrxLUr4qR56lmNJnwWWAyI-m4RLE	2026-09-22 08:40:19	2026-09-22 08:40:29
11	2	Q4EDMSxF1fG4ZX-mhIPAUNih01Ju0EjJhoFoIFVZtOY	2026-09-22 08:40:44	\N
12	1	7KWqMAdMxaFzFheLbE7-CTyzjvxr4M_ws5vPL_SiZF0	2026-09-22 08:41:41	2026-09-22 08:41:50
13	2	H2f_P0FIhcwhBvEyq9EkWLq7mrTis80lSMtCvqEuZL8	2026-09-22 08:42:00	2026-09-22 08:42:32
14	3	CvDiHU1gghoyMNcS-v01QpZ7IyGPAnCE3ymAoor-VwM	2026-09-22 08:42:46	\N
15	2	jsgZtyHKu3RmEf1OWqfOsDn26q01CCWIMuogJFwY3Bc	2026-09-22 10:50:59	2026-09-22 10:51:09
16	1	5BrB7HYcxTHcLTHa2IxvbG_u3sjlQ0SrxG7kSRAFGL4	2026-09-22 10:51:23	2026-09-22 10:51:48
17	3	Z7LE1ah6y7CMhoEMJ5TPMriAY1mHamI1dQL-_pVbF60	2026-09-22 10:52:51	2026-09-22 10:52:53
18	1	2Zn5mU1yWUXdWiG5gziky1Uf8p-N65nNzzV9on3Kf3A	2026-09-22 10:53:04	2026-09-22 10:58:22
19	3	tSLTcI7YCqosrD_DjQxMN76h-6bLw5hU-Sf6vJOZ-cA	2026-09-22 11:01:33	2026-09-22 11:01:34
20	2	XvZyAKKMI0PIyOFlSDf821XjpoXyBYd96tcoNsCxpuE	2026-09-22 11:13:57	\N
21	2	3aj70hfSru6CDGmbUf4aFUsrhADetjBEgWSABvBI73E	2026-09-22 11:21:59	2026-09-22 11:22:07
22	2	xlcTHwdYtqCu7q8P7OW9V_i8988GHvsZaup9Aal3YXA	2026-09-22 11:25:36	\N
23	4	NQUe8T5y4j0m8_E3Tof0jumOYZVgYe4rDP_LjLwbA64	2026-09-22 11:59:01	2026-09-22 11:59:10
24	5	2kBC3_0HFFbJqWmJvD0qfvZ6z778IGYNRckKReJIIT8	2026-09-22 12:00:21	2026-09-22 12:00:29
25	4	KN0k4DkI47qPfSBc6RMZUNx1gC-m-vm0pDeOFa1MxRQ	2026-09-22 12:00:39	\N
26	4	dWt5jYXwLRc80fRvPQVuCistP7Lm_eGYLjTIwo7tSPM	2026-09-22 12:37:35	2026-09-22 12:37:47
27	2	cj-knQ6IbpOmFDBuq4bodH0ZIkNkDplxDs3dt0UUV7A	2026-09-22 12:38:06	2026-09-22 12:38:13
28	4	mUWvz1Ck8vxH2ivfcUotPd5WAacfu8Eh82GzHedqNp4	2026-09-22 12:39:22	\N
29	4	n0EajXfsX6c1B05TyNcjMADCzSkjgWuXBO3-6vLcdjE	2026-09-23 08:28:27	\N
30	4	Zx1j9aYEMnRZ0F456YRFZpQCODp94ocNHE3TMT7-piU	2026-09-23 09:06:30	\N
31	2	8BNaXZdG2pWGMUNXafB3brVkF7qN278kgqO-QkKtuLY	2026-09-23 09:07:25	\N
32	2	lz9toDfbBvYZdMMTny15XdnV5crm3LF_NRi9qjyUzzI	2026-09-23 10:15:51	2026-09-23 10:15:53
33	4	A0BX3j1-f0b76Appzz-v_3NBWRocoE5Ggsc5kpaS-YY	2026-09-23 10:21:18	2026-09-23 10:21:25
34	2	8C3xYnXLesfU7PueR3gYHWawh5IHedyWLNwb2q9-aQs	2026-09-23 10:21:30	\N
35	2	W-2HS0-yEJ5xHU-mX-BCEpQBIbCTXa2qxf5NaU95PKU	2026-09-23 10:27:57	2026-09-23 10:28:00
36	5	VOSi1bieyzucdHtnWn7-smBIIoAy_fZGj6eitC2MXy4	2026-09-23 10:28:06	\N
37	5	5VNKDI5uDtGMXyfPFHweYuxDP2oM4Kyu64noMUAL1ac	2026-09-23 10:34:58	2026-09-23 10:35:00
38	4	yPUm7VK7esu46gNZ3-W5mg93dMaBwuihTQ_NJSkDWGs	2026-09-23 10:35:33	2026-09-23 10:35:55
39	2	dVU1WRhYfydNPk280RpEuefyBmRnY5FS6LqJbPEC_e0	2026-09-23 10:36:01	\N
40	2	eW8wf_1u2m-QO4SejR_TueJYsIbHbsC64d9g0FHM3ZA	2026-09-23 10:42:02	2026-09-23 10:42:04
41	5	BXeF_fULvaUz_oOlpct6p1qWveqJdt9OLJFvnFs081Q	2026-09-23 10:42:10	2026-09-23 10:42:31
42	4	li96yn_dWC8Jti_BnB1V1qt2zRTeXr8ipomK_ZCYRAQ	2026-09-23 10:43:35	\N
43	5	jk8drPxqaS5fWNXWAxFfHoWkZVuVXtCINMhe3f9T9Es	2026-09-23 10:50:23	2026-09-23 10:50:25
44	4	OLdNNQ66V9-Lj2gqrb-VWtcg_24sr2mJ8-x-NtiN_kQ	2026-09-23 10:50:32	\N
45	4	YHpZOfC8ze8rYNC6tj2AccQM3cJAS7JP9JpgVxxgBlM	2026-09-23 11:07:20	2026-09-23 11:07:25
46	5	iyPfByfwgWJIaUoOV-DILidNeEPUIZVeWsTf9daSo8w	2026-09-23 11:09:01	2026-09-23 11:09:02
47	2	rAMa_3xzUfTk28WUUfggnCvsCZZ-iEP-JSQKBKhZpS4	2026-09-23 11:09:48	2026-09-23 11:09:50
48	5	SuBb2oTh0W3eViOY-i5ThSdQuynptJREl9NOah8JF7k	2026-09-23 11:14:07	\N
49	4	QXt9PTD5S93D-JqTHvENafbdE2oJiGVlsYIPCXN97Yc	2026-09-23 11:20:27	2026-09-23 11:20:33
50	5	FjD03K1hn2K-NG1nQm-cR16fkwymV-hQIZ6xdL1J_0Q	2026-09-23 11:21:03	2026-09-23 11:21:07
51	4	yPNlTFJsIXrMY0oGDDQsTBhL6BcedGiqhX2hVYztLqA	2026-09-23 11:29:46	2026-09-23 11:29:50
52	2	DVg2PIjn1EcGT3Cl_NacoLYf7TB1vtKhg4lEGHVaCHQ	2026-09-23 11:30:09	2026-09-23 11:30:13
53	4	OCICKnGN9BZPoLk4thQFdKaCCRcOhFCN1cuWP8xGdbE	2026-09-23 11:30:36	2026-09-23 11:30:44
54	2	nQB1UiFSQADvLY0l5_e6USyoxYKhrSXWY5PWiUTEHwc	2026-09-23 11:35:06	2026-09-23 11:35:09
55	4	_UKXzVnf7_g7-VIXGMduJTvNNgBoBh4p05HjkvGHjdM	2026-09-23 11:35:26	2026-09-23 11:35:30
56	5	m6PfGG6rKLVRmMs_aVkP7C-uouchwNFy0elUa_dxt0M	2026-09-23 11:36:05	2026-09-23 11:36:08
57	4	SIgqxk4noBx-Pxtb8SEXNTv7vQZ3Wir8JIGEjv8__YA	2026-09-23 11:36:12	\N
58	4	NfOhSDkM61bheyTanXRbws5EPPASNcy0cH2HpDr0XgM	2026-09-23 11:39:51	2026-09-23 11:41:20
59	2	yDc6tpJdFqitvO9jghvQHhepAoawPdAqsv9qdoDSMgw	2026-09-23 11:41:25	\N
60	4	Rw-xBoQCjBN5TL1aHJO-QzQhmXAG0L93w4vLexNEbv0	2026-09-23 14:19:05	2026-09-23 14:19:09
61	2	AgLVGmyEsvD8MyZMrkV1bwdXnJBAijWKDRAQ_sBySZo	2026-09-23 14:19:45	2026-09-23 14:19:47
62	4	MO7lBG-n34qL88pHBmaaP36I1cwNVjXgdK23YBIaTKY	2026-09-23 14:20:17	2026-09-23 14:20:21
63	5	8ik660GITAMvAmF8TLMx9swdP2jEQaL633-CcPhLb5o	2026-09-23 14:20:26	\N
64	4	UqSMo8upE74MESP0R1PMHA0Zx5n2_hHngYgttVLwD8c	2026-09-23 14:29:45	2026-09-23 14:29:47
65	5	bjAPaDmrnwadY96reFDuOshNvn_FEuRg3ctV3UCjXKo	2026-09-23 14:30:05	2026-09-23 14:30:07
66	2	M6XCBXIMBuXASwJeaSdf0cWmWUlJPIXfTPzwbZYp08s	2026-09-23 14:32:26	2026-09-23 14:32:27
67	4	Q0c9M1oEdFYEjhGfn_laX4o-1ysn7fsxcHDawk7vKcc	2026-09-23 14:32:44	2026-09-23 14:32:48
68	2	aqNVV9OFt7gbuJ7RqOxEcdYuGh0C1Dr3Mr_cMByFNkM	2026-09-23 14:32:53	2026-09-23 14:32:55
69	5	R7yL0Ku7s_yoBi8skUEIhBO2VW9LFaHfLJ25vANN_90	2026-09-23 14:35:37	2026-09-23 14:35:40
70	1	I2LgDha3-9VvqcsNt9QTdq6l3DxJfA8PWJUCFPxFeTI	2026-09-23 14:35:52	2026-09-23 14:35:56
71	4	7Zf6919hxot0BuwaSmSwzO3_ihWYYn0HNKZTaqMnO-0	2026-09-23 14:36:01	2026-09-23 14:36:04
72	4	fRj1GEMIClikEwxBchjp_brBBxqPKJaT3kgB0m1s8JM	2026-09-23 14:36:46	2026-09-23 14:36:48
73	2	yOkGbIC85GCR-WyhIvKidbn6FPYjFDPUH23cbbbTAGA	2026-09-23 14:39:47	2026-09-23 14:39:50
74	4	A9rgjcOZ3T7uR5Jk8nxPhK2cEPHsrEY2JYlPH44URNo	2026-09-23 14:44:25	2026-09-23 14:44:26
75	2	gmeByQ5WVShgnTuCZucZLWlcpzmhtXz2DdE37exJFdw	2026-09-23 14:44:32	2026-09-23 14:44:34
76	1	xXdyBN0k9nU3MCT1U_ZHxzDKnBVfx_LpO9Sj7EqB4mg	2026-09-23 14:44:47	2026-09-23 14:45:12
77	4	2uwqanQryUARM7YDLKCwSwgSMjDJj3Q2iY4f3QqUqI8	2026-09-23 14:47:53	2026-09-23 14:47:58
78	5	7JEIz5noAOzDhkfZdT_E_AtdZF8QASecrtbwNaKhAT8	2026-09-23 14:48:11	2026-09-23 14:48:12
79	2	Syq4FXfEHOmpEvST40cuTa4Yl7qx66WZVobTK5_1vZE	2026-09-23 14:48:28	\N
80	4	I__0ftg3CPuKEmm7I73dnX9GmDCbS2X98Dc0-J5eB2o	2026-09-23 15:20:39	2026-09-23 15:20:43
81	2	2NL2075KnjJrmFQsL5xNGgvmu-LatVUudQrKR1_82kI	2026-09-23 15:20:59	2026-09-23 15:21:00
82	5	MblbZGYSnYFAgKwmWnvqsWlMIpNRopfogc6VvYB1tRU	2026-09-23 15:21:26	2026-09-23 15:21:28
83	4	lRAoL9-Sy6nZfv4gGXmzyLshIH0EP28TXL4oHMG_eFk	2026-09-23 15:25:42	2026-09-23 15:25:43
84	5	BGU89ZHPo_l_tYP5cIV2HTGunGyRxdkmWijUxJLeQB0	2026-09-23 15:26:03	2026-09-23 15:26:05
85	4	n9ACPcIf6T_FtKjb0VSIlJBsJgMDIxadrpJCXxyvQYk	2026-09-23 15:26:10	\N
86	4	0y5Ks9uJdjokkHwgjec-zp8My1JHBe9TeGd4guahvqE	2026-09-23 15:34:25	2026-09-23 15:34:35
87	5	ncKfjEru4Mls2CuSyKBzPqYzlEEBa7HplDRo4Y8Cj7A	2026-09-23 15:34:44	2026-09-23 15:34:46
88	4	ocolk6lG7vaypjhKsIe8Q4HO9xJiear17gkThJRReDY	2026-09-23 15:34:51	\N
89	4	4EdQj6oPCzy32xPMzIr0kIne9kzfeoDZX-nt2r6dUP0	2026-09-23 16:21:05	2026-09-23 16:21:11
90	5	sw5VdCSId-6bvjhXzVoEmM6Hvy96yiaq_2GZ-HO33e8	2026-09-23 16:21:17	2026-09-23 16:21:19
91	4	DVAMww_2ksmzb7V2cvNvXGZc6HCZSSXem6I5YoYigBg	2026-09-23 16:24:27	2026-09-23 16:24:31
92	5	J91IvK_M0Elik7zgVtlPA-gnh6KuZi_ljmvVddaxl7w	2026-09-23 16:24:36	2026-09-23 16:24:38
93	4	X9IXhUu6We6Vk86hDlN419ShnBwOA2cae_BjCkYO3-E	2026-09-23 16:25:51	\N
94	4	hEAgpxAKhnzmn2tgO-iWgK1SC3zjDe4M_J9flbysILc	2026-09-23 16:35:25	2026-09-23 16:35:42
95	2	U6TKYDw8X5XZPJhU43S7Jj4HcwQjnqoE485dCVj4Bi0	2026-09-23 16:35:47	2026-09-23 16:35:49
96	4	hUBobjLg7GDu50JVqAD-GXkJQDUcxyXuDDxk5QFkL2g	2026-09-23 16:35:53	\N
97	4	paNws4sfbClbldZz3OPjXfgFJ-RLiCpySIF8GyhSw18	2026-09-23 16:43:24	\N
98	4	kcrvmiw1b5Pwp2_V5Ez_lbE6WUwjL3ljtKjSw1cb5Tk	2026-09-24 04:59:07	\N
99	4	vszN5QDBXl_sHHutKikrw2UUH1ANt961afGe6GQvBsk	2026-09-24 05:01:28	2026-09-24 05:01:45
100	4	K1MBxbIGIOayakWUnsWhtX4OebOYuzdpimqPFq7w2gQ	2026-09-24 05:02:01	2026-09-24 05:02:08
101	4	r9bsFAW9iWag6hswbQ6meKIowbusu4_Fmaxh54octjE	2026-09-24 05:05:52	2026-09-24 05:05:54
102	2	HQOzOJBxCZKcCL8S5Q-yMRrn27ercawbNCHeCp7vScI	2026-09-24 05:11:32	2026-09-24 05:11:37
103	4	mGK5fyYUm3w4ghLUiCNFfrndUGzFXm0cj46FqZGfK94	2026-09-24 05:11:41	\N
104	4	DIopYPSEhPEMJWb0vtTubxJenqojF8U-NNFqM5qNu1Y	2026-09-24 05:12:29	2026-09-24 05:12:30
105	2	9f15yipyN3n5aW2Y_DDARa0fPwRGWiB8PNRyAoBYcrU	2026-09-24 05:12:37	\N
106	2	SSfoyZ7jERoghe3zlxe3GnOwEk9xEBdfknHOukzfIUg	2026-09-24 05:43:09	2026-09-24 05:43:12
107	5	71UEvV7iE-IqeB4y-Yfav7JffggtgPCvt97W6gMWmrU	2026-09-24 05:43:17	\N
108	5	4exi1sG3355YF2qVHtgqBdX7ojEFw_sqLDUrAt4qVtI	2026-09-24 11:35:38.621437	\N
109	4	DV_UMNym0Uppc8gsGR2VjwZPT1lUe8FVOMPlif-_RZk	2026-09-24 11:49:30.214517	\N
110	2	Me_8JdIMC6DEWcA38VVUdfcYvCmGZPrCf3jOefMI7ls	2026-09-24 12:10:30.233244	\N
133	2	VQtFB3G0RgnTHlH98vWdDEd-CuIFRJulKgRO_BK3JZc	2026-09-26 07:09:26.43716	\N
111	1	nRJOAGdVz3So1m9etYMmHzBP9sa51oF0gQ5PxsSBnZ4	2026-09-24 21:19:56.319386	2026-09-24 21:20:06.687713
112	1	oW97SONK1U7_MthHD2Qun5sV6l2aKThmIwf-HjM1PfM	2026-09-24 21:20:27.203635	\N
134	2	7dDHtshmvjKy3rTEU3JNI6tbkCPQQqqwy1WdyH8TyCQ	2026-09-26 17:13:14.05372	\N
113	1	Vstj6tAi5v2XYONAkr5d5r-4_i2t2j3PfZfoaJsoElM	2026-09-25 05:23:25.337846	2026-09-25 05:23:39.126188
114	1	auJmVup0GJFeoTgXB4rQkQdEFUizQW4-q-TO7pTJ9FQ	2026-09-25 05:25:01.582558	2026-09-25 05:25:11.336823
115	2	jpXYxo6aG4yhQzscZwM-Y4_WjVS1W-2CWxk8ZNfThvM	2026-09-25 05:30:18.230029	\N
116	5	0voVTYfbaJhBukihdvqRbCRFoHsc_gYctyAO7seiL9w	2026-09-25 05:40:57.36115	\N
117	2	uYGoT8G13gYPRrsp7-p_qBTOR_iSwGTccjl_b9QZOqo	2026-09-26 06:19:00.151677	\N
118	2	aeszvyr2HAjFU8u7puQHJv5wq7Nvl1nqhizGr1zlYSw	2026-09-26 06:19:03.731738	\N
119	2	dSSZucCJ3MHtbMc58MtjqP-VrRY1zt4A38GeAr-TkEI	2026-09-26 06:19:23.010368	\N
120	2	zGisk_gRlIV62tLBxqPtSLpeVnlFsy2JzGTyBwN1dX0	2026-09-26 06:19:29.309828	\N
121	2	mWons4KkK2Xnh7bRiSUmAvTT8_xBA78pG23sOJ-Qd1I	2026-09-26 06:19:30.118583	\N
123	2	k6ZFurt7J3EtGYAzExpH4TeW-sVPY5aA_v50sP-93pA	2026-09-26 06:19:30.914388	\N
122	2	jYqqSI2yGCPPIMW6tMwbN6ja6HppSap62GRXBtFMcCg	2026-09-26 06:19:39.879493	\N
135	2	N5ML1HY67QBsTqeuxGYeK3Dh1ocTHMhFNvSWbGmiOS8	2026-09-26 17:13:18.912281	2026-09-26 17:13:25.652611
124	2	rdp93Rj7bVTRrQeFxJbceUewavqI0k4nc4SSvzheqoA	2026-09-26 06:34:28.180507	2026-09-26 06:34:50.994401
125	4	VNDRswVCGDwcd6iepyc09uT0I-tmfBmai2k-dlKPE7U	2026-09-26 06:35:12.384422	2026-09-26 06:35:34.488688
126	4	l7Jc0Y1i5H8qqhnkqwhFtUrMx-DXI6xOmGAIl1kHqMY	2026-09-26 06:35:45.852675	\N
127	5	EpFyTiZZvSCRenj7A9FgLIofUEHCwVP3kH-ll22w-qU	2026-09-26 06:48:16.054243	\N
128	5	utuGa4VuxsQtQGweNpFgMCHSzi5_Dq0_6ScSLA3qk0A	2026-09-26 06:58:56.90764	2026-09-26 06:59:04.608372
129	2	mZupo3bxCaiLMmt5ycM_YeWbrA2yIFx3Xj7Gwru27rM	2026-09-26 06:59:15.367772	\N
136	5	T3obMwjGgeTNgsfM1S2UVXNVydNA1qeXaIYU-3tzzn0	2026-09-26 17:13:35.687779	2026-09-26 17:14:33.206519
130	1	07eyfaciqSsiveed4mQX8y5ZKm2ALl7PNtu1xccEXCM	2026-09-26 07:04:10.763223	2026-09-26 07:04:21.403741
131	2	YVfXbRq8kTbFJuYS026sPyJYXftF17xxs7gBjALwk88	2026-09-26 07:04:40.207163	\N
132	1	n23mz0WlS65ZtyjkcrhC51ScIKHyyUUZmE4kURZFdkI	2026-09-26 07:07:18.098849	\N
137	4	-HL67uGNGG7gEHfef5iy0hOVGPLJ5ZGVmwxg6959QUk	2026-09-26 17:14:43.660366	\N
138	5	xPK6SGtczDOzZaboB6u4uu3CmnfbFTE3Z-8q-rTCdLo	2026-09-26 17:21:10.734597	2026-09-26 17:21:18.636823
139	2	-qM550_NnX6OqBI64dFKaRM4Rv2YrH6ME-T5aazaQyc	2026-09-26 17:21:28.616644	\N
\.


--
-- Data for Name: daily_rewards; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.daily_rewards (id, user_id, plan_transaction_id, reward_date, amount, status, created_at) FROM stdin;
\.


--
-- Data for Name: deposit; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.deposit (id, user_id, amount, tx_hash, network, status, created_at) FROM stdin;
\.


--
-- Data for Name: deposit_requests; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.deposit_requests (id, user_id, sender_name, amount, status, created_at, reviewed_at) FROM stdin;
\.


--
-- Data for Name: deposits; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.deposits (id, user_id, amount, sender_name, status, created_at, reviewed_at, reviewed_by) FROM stdin;
\.


--
-- Data for Name: device_bindings; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.device_bindings (id, user_id, device_hash, created_at, last_seen) FROM stdin;
1	4	a7e233c9f52a542af297733c989b2a250f118d788021b7fed92a630cdc2ebce4	2026-09-24 04:59:07	2026-09-24 05:02:44
\.


--
-- Data for Name: device_registrations; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.device_registrations (id, device_hash, user_id, created_at) FROM stdin;
\.


--
-- Data for Name: exchange; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.exchange (id, user_one_id, user_two_id, started_at, completed_at, status) FROM stdin;
\.


--
-- Data for Name: farm_activations; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.farm_activations (id, user_id, plan_name, capital, daily_reward, days_paid, activated_at, next_reward_at, status) FROM stdin;
1	28	STARTER	1000.00	200.00	0	2026-11-17 08:59:31.392315	2026-11-18 08:59:31.392315	active
\.


--
-- Data for Name: farm_transactions; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.farm_transactions (id, user_id, transaction_type, amount, status, description, created_at) FROM stdin;
1	28	deposit	1000.00	completed	Deposit from Vikool and	2026-11-17 08:33:01.977051
2	28	plan_activation	1000.00	completed	Activated STARTER	2026-11-17 08:59:31.392315
3	28	deposit	5000.00	completed	Deposit from Vikool and	2026-11-17 15:32:03.425554
4	28	withdrawal	1000.00	pending	Bank: cd ~/naija-funds python app.py; Account: 0812508756; Name: Elisha Makama	2026-11-17 15:33:38.133633
5	28	withdrawal	2000.00	pending	Bank: cd ~/naija-funds python app.py; Account: 0812508756; Name: Elisha Makama	2026-11-17 15:40:43.022673
\.


--
-- Data for Name: game_sessions; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.game_sessions (id, user_id, entry_fee, prize, status, result_verified, created_at, settled_at) FROM stdin;
1	32	50	85	started	0	2026-11-23 08:38:28.21805	\N
\.


--
-- Data for Name: investment; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.investment (id, user_id, amount, daily_reward, status, created_at) FROM stdin;
\.


--
-- Data for Name: investments; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.investments (id, user_id, plan, amount, status, created_at) FROM stdin;
\.


--
-- Data for Name: message; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.message (id, exchange_id, sender_id, body, image_filename, created_at) FROM stdin;
\.


--
-- Data for Name: message_read; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.message_read (id, user_id, exchange_id, last_read_at) FROM stdin;
\.


--
-- Data for Name: messages; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.messages (id, sender_id, receiver_id, message, image_filename, created_at, read_at) FROM stdin;
\.


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.notifications (id, user_id, type, message, related_user_id, related_request_id, is_read, created_at) FROM stdin;
16	4	referral_request	Jimmy Makama sent you a new referral request.	2	3	0	2026-09-23 10:21:33
17	2	referral_accepted	Jimmy Makama accepted your referral request. Your 8-minute exchange has started.	4	3	0	2026-09-23 10:35:22
19	2	referral_request	Kamina sent you a referral request.	5	4	0	2026-09-23 10:42:22
20	5	referral_request	Laraba sent you a referral request.	4	5	0	2026-09-23 10:50:39
21	5	referral_request	Laraba sent you a referral request.	4	6	0	2026-09-23 10:50:50
22	4	referral_request	Kamina sent you a referral request.	5	7	0	2026-09-23 11:07:32
23	4	referral_accepted	Laraba accepted your referral request. Your 8-minute exchange has started.	5	6	0	2026-09-23 11:07:43
25	4	referral_rejected	Kamina rejected your referral request.	5	5	0	2026-09-23 11:08:39
27	5	referral_request	Jimmy Makama sent you a referral request.	2	8	0	2026-09-23 11:09:12
28	5	referral_request	Jimmy Makama sent you a referral request.	2	9	0	2026-09-23 11:09:18
29	5	referral_accepted	Kamina accepted your referral request. Your 8-minute exchange has started.	2	4	0	2026-09-23 11:09:21
31	2	referral_rejected	Kamina rejected your referral request.	5	8	0	2026-09-23 11:11:18
32	2	referral_rejected	Kamina rejected your referral request.	5	9	0	2026-09-23 11:11:20
33	5	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	2	4	0	2026-09-23 11:20:18
34	2	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	5	4	0	2026-09-23 11:20:18
35	4	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	5	6	0	2026-09-23 11:20:18
36	5	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	4	6	0	2026-09-23 11:20:18
37	4	referral_accepted	Kamina started a new 8-minute referral exchange with you.	5	10	0	2026-09-23 11:20:43
40	5	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	4	10	0	2026-09-23 11:29:42
41	4	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	5	10	0	2026-09-23 11:29:42
42	4	referral_accepted	Jimmy Makama started a new 8-minute referral exchange with you.	2	11	0	2026-09-23 11:29:59
45	2	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	4	11	0	2026-09-23 11:39:39
46	4	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	2	11	0	2026-09-23 11:39:39
47	4	referral_accepted	Jimmy Makama started a new 8-minute referral exchange with you.	2	12	0	2026-09-23 11:41:29
48	2	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	4	12	0	2026-09-23 14:19:02
49	4	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	2	12	0	2026-09-23 14:19:02
50	4	referral_accepted	Jimmy Makama started a new 8-minute referral exchange with you.	2	13	0	2026-09-23 14:19:18
53	2	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	4	13	0	2026-09-23 14:29:37
54	4	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	2	13	0	2026-09-23 14:29:37
55	4	referral_accepted	Kamina started a new 8-minute referral exchange with you.	5	14	0	2026-09-23 14:29:58
57	1	referral_request	Laraba sent you a referral request.	4	15	0	2026-09-23 14:36:20
58	1	referral_request	Laraba sent you a referral request.	4	16	0	2026-09-23 14:36:37
59	1	referral_request	Laraba sent you a referral request.	4	17	0	2026-09-23 14:36:43
60	5	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	4	14	0	2026-09-23 14:39:39
61	4	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	5	14	0	2026-09-23 14:39:39
62	4	referral_accepted	Jimmy Makama started a new 8-minute referral exchange with you.	2	18	0	2026-09-23 14:39:39
64	4	referral_request	Vikool Makama sent you a referral request.	1	19	0	2026-09-23 14:44:51
65	4	referral_request	Vikool Makama sent you a referral request.	1	20	0	2026-09-23 14:44:57
66	4	referral_request	Vikool Makama sent you a referral request.	1	21	0	2026-09-23 14:45:08
67	1	referral_request	Laraba sent you a referral request.	4	22	0	2026-09-23 14:45:23
68	1	referral_request	Laraba sent you a referral request.	4	23	0	2026-09-23 14:45:39
69	2	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	4	18	0	2026-09-23 14:47:53
70	4	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	2	18	0	2026-09-23 14:47:53
71	4	referral_accepted	Kamina started a new 8-minute referral exchange with you.	5	24	0	2026-09-23 14:48:06
72	5	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	4	24	0	2026-09-23 15:20:32
73	4	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	5	24	0	2026-09-23 15:20:32
74	4	referral_accepted	Jimmy Makama started a new 8-minute referral exchange with you.	2	25	0	2026-09-23 15:20:53
76	4	referral_accepted	Kamina started a new 8-minute referral exchange with you.	5	26	0	2026-09-23 15:25:55
78	2	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	4	25	0	2026-09-23 15:34:08
79	4	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	2	25	0	2026-09-23 15:34:08
80	5	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	4	26	0	2026-09-23 15:34:08
81	4	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	5	26	0	2026-09-23 15:34:08
82	2	referral_accepted	Laraba started a new 8-minute referral exchange with you.	4	27	0	2026-09-23 16:37:23
83	4	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	2	27	0	2026-09-23 16:48:58
84	2	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	4	27	0	2026-09-23 16:48:58
85	2	referral_accepted	Laraba started a new 8-minute referral exchange with you.	4	28	0	2026-09-24 05:11:51
87	4	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	2	28	0	2026-09-24 05:19:53
88	2	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	4	28	0	2026-09-24 05:19:53
89	5	referral_accepted	Jimmy Makama started a new 8-minute referral exchange with you.	2	31	0	2026-09-26 06:59:34.465337
90	2	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	5	31	0	2026-09-26 07:07:36.174677
91	5	referral_completed	Your 8-minute referral exchange has completed. The chat has been cleared.	2	31	0	2026-09-26 07:07:36.174677
\.


--
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.payment (id, user_id, amount, method, account_number, account_name, sender_name, proof_filename, reference, status, submitted_at, reviewed_at, access_started_at, access_expires_at, admin_note) FROM stdin;
\.


--
-- Data for Name: payment_submissions; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.payment_submissions (id, user_id, sender_name, amount, payment_method, payment_account, payment_account_name, screenshot_filename, status, rejection_reason, submitted_at, reviewed_at, reviewed_by) FROM stdin;
1	4	Vikool Makama	200	OPay	8131602092	Elisha Makama Kamina	c736958b565d45be18e17a190c1d40af.jpg	approved	\N	2026-09-23 16:36:09	2026-09-23 16:36:56	admin
\.


--
-- Data for Name: referral_access; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.referral_access (id, user_id, paid_until, created_at, updated_at) FROM stdin;
1	4	2026-09-25 16:36:56	2026-09-23 16:36:56	2026-09-23 16:36:56
\.


--
-- Data for Name: referral_commissions; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.referral_commissions (id, referred_user_id, referrer_id, plan_name, activation_fee, commission_amount, created_at) FROM stdin;
\.


--
-- Data for Name: referral_request; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.referral_request (id, requester_id, recipient_id, status, created_at, responded_at) FROM stdin;
\.


--
-- Data for Name: referral_requests; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.referral_requests (id, sender_id, receiver_id, status, created_at, accepted_at, started_at, completed_at) FROM stdin;
3	2	4	completed	2026-09-23 10:21:33	2026-09-23 10:35:22	2026-09-23 10:35:22	2026-09-23 10:43:21
4	5	2	completed	2026-09-23 10:42:22	2026-09-23 11:09:21	2026-09-23 11:09:21	2026-09-23 11:20:18
5	4	5	rejected	2026-09-23 10:50:39	\N	\N	\N
6	4	5	completed	2026-09-23 10:50:50	2026-09-23 11:07:43	2026-09-23 11:07:43	2026-09-23 11:20:18
7	5	4	pending	2026-09-23 11:07:32	\N	\N	\N
8	2	5	rejected	2026-09-23 11:09:12	\N	\N	\N
9	2	5	rejected	2026-09-23 11:09:18	\N	\N	\N
10	5	4	completed	2026-09-23 11:20:43	2026-09-23 11:20:43	2026-09-23 11:20:43	2026-09-23 11:29:42
11	2	4	completed	2026-09-23 11:29:59	2026-09-23 11:29:59	2026-09-23 11:29:59	2026-09-23 11:39:39
12	2	4	completed	2026-09-23 11:41:29	2026-09-23 11:41:29	2026-09-23 11:41:29	2026-09-23 14:19:02
13	2	4	completed	2026-09-23 14:19:18	2026-09-23 14:19:18	2026-09-23 14:19:18	2026-09-23 14:29:37
14	5	4	completed	2026-09-23 14:29:58	2026-09-23 14:29:58	2026-09-23 14:29:58	2026-09-23 14:39:39
15	4	1	pending	2026-09-23 14:36:20	\N	\N	\N
16	4	1	pending	2026-09-23 14:36:37	\N	\N	\N
17	4	1	pending	2026-09-23 14:36:43	\N	\N	\N
18	2	4	completed	2026-09-23 14:39:39	2026-09-23 14:39:39	2026-09-23 14:39:39	2026-09-23 14:47:53
19	1	4	pending	2026-09-23 14:44:51	\N	\N	\N
20	1	4	pending	2026-09-23 14:44:57	\N	\N	\N
21	1	4	pending	2026-09-23 14:45:08	\N	\N	\N
22	4	1	pending	2026-09-23 14:45:23	\N	\N	\N
23	4	1	pending	2026-09-23 14:45:39	\N	\N	\N
24	5	4	completed	2026-09-23 14:48:06	2026-09-23 14:48:06	2026-09-23 14:48:06	2026-09-23 15:20:32
25	2	4	completed	2026-09-23 15:20:53	2026-09-23 15:20:53	2026-09-23 15:20:53	2026-09-23 15:34:08
26	5	4	completed	2026-09-23 15:25:55	2026-09-23 15:25:55	2026-09-23 15:25:55	2026-09-23 15:34:08
27	4	2	completed	2026-09-23 16:37:23	2026-09-23 16:37:23	2026-09-23 16:37:23	2026-09-23 16:48:58
28	4	2	completed	2026-09-24 05:11:51	2026-09-24 05:11:51	2026-09-24 05:11:51	2026-09-24 05:19:53
31	2	5	completed	2026-09-26 06:59:34.465337	2026-09-26 06:59:34.465337	2026-09-26 06:59:34.465337	2026-09-26 07:07:36.174677
\.


--
-- Data for Name: referral_rewards; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.referral_rewards (plan_transaction_id, inviter_user_id, referred_user_id, reward_amount, transaction_id) FROM stdin;
\.


--
-- Data for Name: referrals; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.referrals (id, referrer_id, referred_id, created_at) FROM stdin;
\.


--
-- Data for Name: report; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.report (id, reporter_id, reported_user_id, exchange_id, reason, details, status, created_at) FROM stdin;
\.


--
-- Data for Name: reward_claim; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.reward_claim (id, user_id, investment_id, amount, status, created_at) FROM stdin;
\.


--
-- Data for Name: reward_pool; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.reward_pool (id, balance) FROM stdin;
1	0.00
\.


--
-- Data for Name: task_submissions; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.task_submissions (id, user_id, task_id, submitted_username, reward, created_at) FROM stdin;
\.


--
-- Data for Name: tasks; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tasks (id, title, instructions, reward, plan, status, task_link, created_at) FROM stdin;
\.


--
-- Data for Name: transactions; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.transactions (id, user_id, kind, amount, details, status, created_at) FROM stdin;
1	9	DEPOSIT	500	₦500 new-user welcome bonus	APPROVED	2026-10-17 16:23:56.350591
2	32	welcome_bonus	80	₦80 welcome bonus	Approved	2026-11-23 08:34:54.803142
3	32	game_entry	50	Whot game entry #1	Approved	2026-11-23 08:38:28.21805
\.


--
-- Data for Name: user; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public."user" (id, full_name, email, username, password_hash, referral_code, referred_by, referral_balance, is_admin, is_banned, last_seen, balance, created_at) FROM stdin;
\.


--
-- Data for Name: user_reports; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.user_reports (id, reporter_id, reported_user_id, exchange_id, reason, details, status, created_at) FROM stdin;
1	2	4	28	Did not complete referral		resolved	2026-09-24 05:17:40
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.users (id, name, username, email, referral_code, password, invite_code, created_at, banned, last_seen, bonus_exchanges, referred_by, phone, full_name, device_token, balance, active_plan, fullname, password_hash, is_admin, referral_reward_paid) FROM stdin;
32	Spot	vikool	a@gmail.com	2D868E0B	scrypt:32768:8:1$mbwBsk8dFwkMe9nR$d9b6bd36f03fe81b85418023ed06fd5ada3d93259972693c11a384c5da1a9be34731913a0036b0b7b9fbdbcae080619f9f4374ae96364d304c136ec1ec04bfc1	\N	2026-11-23 08:34:54.803142	0	\N	0	\N	\N	Spot	\N	30	\N	Spot	\N	f	f
28	Jimmy Makama	jimmy	jimmymakama130@gmail.com	\N	scrypt:32768:8:1$wdPkIwucsJYJxPtq$9c23afae215b06687c9fc5c69a3b8f7f6e906b4044cafd6ab184395183c0aa24fb2fbd5d0d2489fac7748ce795b713f3773311671ac7514eaf5bc0d896a935cc	\N	2026-11-17 08:20:05.814059	0	\N	0	\N	\N	Jimmy Makama	\N	3000	STARTER	Jimmy Makama	scrypt:32768:8:1$wdPkIwucsJYJxPtq$9c23afae215b06687c9fc5c69a3b8f7f6e906b4044cafd6ab184395183c0aa24fb2fbd5d0d2489fac7748ce795b713f3773311671ac7514eaf5bc0d896a935cc	f	f
27	Kellie	kellie@gmail.com	kellie@gmail.com	\N	scrypt:32768:8:1$16w8KOkIQ9TUGeqL$107288489864a21af45575cd4d4f321dfef52c364e6b34fba1b96424481e7cc0a1fc4462bc04eeb697ad983c13332446ea4df2d9c85c7241e18853176e2a2158	\N	2026-11-17 07:18:08.925224	0	\N	0	\N	\N	Kellie	\N	0	\N	Kellie	scrypt:32768:8:1$16w8KOkIQ9TUGeqL$107288489864a21af45575cd4d4f321dfef52c364e6b34fba1b96424481e7cc0a1fc4462bc04eeb697ad983c13332446ea4df2d9c85c7241e18853176e2a2158	t	f
\.


--
-- Data for Name: welcome_bonuses; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.welcome_bonuses (user_id, transaction_id) FROM stdin;
9	1
\.


--
-- Data for Name: withdrawal; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.withdrawal (id, user_id, amount, wallet, network, status, payout_tx_hash, created_at) FROM stdin;
\.


--
-- Data for Name: withdrawal_requests; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.withdrawal_requests (id, user_id, bank_name, account_name, account_number, amount, status, created_at, reviewed_at) FROM stdin;
\.


--
-- Data for Name: withdrawals; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.withdrawals (id, user_id, amount, method, account_name, account_number, bank_name, status, rejection_reason, submitted_at, reviewed_at, reviewed_by) FROM stdin;
\.


--
-- Name: daily_reward_claims_id_seq; Type: SEQUENCE SET; Schema: apexinvest; Owner: neondb_owner
--

SELECT pg_catalog.setval('apexinvest.daily_reward_claims_id_seq', 1, true);


--
-- Name: deposit_requests_id_seq; Type: SEQUENCE SET; Schema: apexinvest; Owner: neondb_owner
--

SELECT pg_catalog.setval('apexinvest.deposit_requests_id_seq', 1, true);


--
-- Name: investments_id_seq; Type: SEQUENCE SET; Schema: apexinvest; Owner: neondb_owner
--

SELECT pg_catalog.setval('apexinvest.investments_id_seq', 1, true);


--
-- Name: referrals_id_seq; Type: SEQUENCE SET; Schema: apexinvest; Owner: neondb_owner
--

SELECT pg_catalog.setval('apexinvest.referrals_id_seq', 1, false);


--
-- Name: transactions_id_seq; Type: SEQUENCE SET; Schema: apexinvest; Owner: neondb_owner
--

SELECT pg_catalog.setval('apexinvest.transactions_id_seq', 6, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: apexinvest; Owner: neondb_owner
--

SELECT pg_catalog.setval('apexinvest.users_id_seq', 3, true);


--
-- Name: withdrawals_id_seq; Type: SEQUENCE SET; Schema: apexinvest; Owner: neondb_owner
--

SELECT pg_catalog.setval('apexinvest.withdrawals_id_seq', 2, true);


--
-- Name: browser_sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.browser_sessions_id_seq', 139, true);


--
-- Name: daily_rewards_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.daily_rewards_id_seq', 1, false);


--
-- Name: deposit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.deposit_id_seq', 1, false);


--
-- Name: deposit_requests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.deposit_requests_id_seq', 1, false);


--
-- Name: deposits_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.deposits_id_seq', 1, false);


--
-- Name: device_bindings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.device_bindings_id_seq', 1, true);


--
-- Name: device_registrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.device_registrations_id_seq', 1, false);


--
-- Name: exchange_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.exchange_id_seq', 1, false);


--
-- Name: farm_activations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.farm_activations_id_seq', 1, true);


--
-- Name: farm_transactions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.farm_transactions_id_seq', 5, true);


--
-- Name: game_sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.game_sessions_id_seq', 1, true);


--
-- Name: investment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.investment_id_seq', 1, false);


--
-- Name: investments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.investments_id_seq', 1, false);


--
-- Name: message_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.message_id_seq', 1, false);


--
-- Name: message_read_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.message_read_id_seq', 1, false);


--
-- Name: messages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.messages_id_seq', 1, false);


--
-- Name: notifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.notifications_id_seq', 91, true);


--
-- Name: payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.payment_id_seq', 1, false);


--
-- Name: payment_submissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.payment_submissions_id_seq', 1, true);


--
-- Name: referral_access_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.referral_access_id_seq', 1, true);


--
-- Name: referral_commissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.referral_commissions_id_seq', 1, false);


--
-- Name: referral_request_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.referral_request_id_seq', 1, false);


--
-- Name: referral_requests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.referral_requests_id_seq', 32, true);


--
-- Name: referrals_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.referrals_id_seq', 1, false);


--
-- Name: report_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.report_id_seq', 1, false);


--
-- Name: reward_claim_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.reward_claim_id_seq', 1, false);


--
-- Name: reward_pool_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.reward_pool_id_seq', 1, false);


--
-- Name: task_submissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.task_submissions_id_seq', 1, false);


--
-- Name: tasks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tasks_id_seq', 1, false);


--
-- Name: transactions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.transactions_id_seq', 3, true);


--
-- Name: user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.user_id_seq', 1, false);


--
-- Name: user_reports_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.user_reports_id_seq', 1, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.users_id_seq', 32, true);


--
-- Name: withdrawal_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.withdrawal_id_seq', 1, false);


--
-- Name: withdrawal_requests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.withdrawal_requests_id_seq', 1, false);


--
-- Name: withdrawals_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.withdrawals_id_seq', 1, false);


--
-- Name: daily_reward_claims daily_reward_claims_investment_id_claim_date_key; Type: CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.daily_reward_claims
    ADD CONSTRAINT daily_reward_claims_investment_id_claim_date_key UNIQUE (investment_id, claim_date);


--
-- Name: daily_reward_claims daily_reward_claims_pkey; Type: CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.daily_reward_claims
    ADD CONSTRAINT daily_reward_claims_pkey PRIMARY KEY (id);


--
-- Name: deposit_requests deposit_requests_pkey; Type: CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.deposit_requests
    ADD CONSTRAINT deposit_requests_pkey PRIMARY KEY (id);


--
-- Name: investments investments_pkey; Type: CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.investments
    ADD CONSTRAINT investments_pkey PRIMARY KEY (id);


--
-- Name: referrals referrals_pkey; Type: CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.referrals
    ADD CONSTRAINT referrals_pkey PRIMARY KEY (id);


--
-- Name: referrals referrals_referred_id_key; Type: CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.referrals
    ADD CONSTRAINT referrals_referred_id_key UNIQUE (referred_id);


--
-- Name: transactions transactions_pkey; Type: CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.transactions
    ADD CONSTRAINT transactions_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: withdrawals withdrawals_pkey; Type: CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.withdrawals
    ADD CONSTRAINT withdrawals_pkey PRIMARY KEY (id);


--
-- Name: browser_sessions browser_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.browser_sessions
    ADD CONSTRAINT browser_sessions_pkey PRIMARY KEY (id);


--
-- Name: browser_sessions browser_sessions_session_token_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.browser_sessions
    ADD CONSTRAINT browser_sessions_session_token_key UNIQUE (session_token);


--
-- Name: daily_rewards daily_rewards_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.daily_rewards
    ADD CONSTRAINT daily_rewards_pkey PRIMARY KEY (id);


--
-- Name: daily_rewards daily_rewards_plan_transaction_id_reward_date_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.daily_rewards
    ADD CONSTRAINT daily_rewards_plan_transaction_id_reward_date_key UNIQUE (plan_transaction_id, reward_date);


--
-- Name: deposit deposit_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.deposit
    ADD CONSTRAINT deposit_pkey PRIMARY KEY (id);


--
-- Name: deposit_requests deposit_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.deposit_requests
    ADD CONSTRAINT deposit_requests_pkey PRIMARY KEY (id);


--
-- Name: deposit deposit_tx_hash_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.deposit
    ADD CONSTRAINT deposit_tx_hash_key UNIQUE (tx_hash);


--
-- Name: deposits deposits_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.deposits
    ADD CONSTRAINT deposits_pkey PRIMARY KEY (id);


--
-- Name: device_bindings device_bindings_device_hash_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.device_bindings
    ADD CONSTRAINT device_bindings_device_hash_key UNIQUE (device_hash);


--
-- Name: device_bindings device_bindings_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.device_bindings
    ADD CONSTRAINT device_bindings_pkey PRIMARY KEY (id);


--
-- Name: device_bindings device_bindings_user_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.device_bindings
    ADD CONSTRAINT device_bindings_user_id_key UNIQUE (user_id);


--
-- Name: device_registrations device_registrations_device_hash_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.device_registrations
    ADD CONSTRAINT device_registrations_device_hash_key UNIQUE (device_hash);


--
-- Name: device_registrations device_registrations_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.device_registrations
    ADD CONSTRAINT device_registrations_pkey PRIMARY KEY (id);


--
-- Name: exchange exchange_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.exchange
    ADD CONSTRAINT exchange_pkey PRIMARY KEY (id);


--
-- Name: farm_activations farm_activations_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.farm_activations
    ADD CONSTRAINT farm_activations_pkey PRIMARY KEY (id);


--
-- Name: farm_transactions farm_transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.farm_transactions
    ADD CONSTRAINT farm_transactions_pkey PRIMARY KEY (id);


--
-- Name: game_sessions game_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.game_sessions
    ADD CONSTRAINT game_sessions_pkey PRIMARY KEY (id);


--
-- Name: investment investment_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.investment
    ADD CONSTRAINT investment_pkey PRIMARY KEY (id);


--
-- Name: investments investments_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.investments
    ADD CONSTRAINT investments_pkey PRIMARY KEY (id);


--
-- Name: message message_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.message
    ADD CONSTRAINT message_pkey PRIMARY KEY (id);


--
-- Name: message_read message_read_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.message_read
    ADD CONSTRAINT message_read_pkey PRIMARY KEY (id);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY (id);


--
-- Name: payment_submissions payment_submissions_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.payment_submissions
    ADD CONSTRAINT payment_submissions_pkey PRIMARY KEY (id);


--
-- Name: referral_access referral_access_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referral_access
    ADD CONSTRAINT referral_access_pkey PRIMARY KEY (id);


--
-- Name: referral_access referral_access_user_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referral_access
    ADD CONSTRAINT referral_access_user_id_key UNIQUE (user_id);


--
-- Name: referral_commissions referral_commissions_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referral_commissions
    ADD CONSTRAINT referral_commissions_pkey PRIMARY KEY (id);


--
-- Name: referral_commissions referral_commissions_referred_user_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referral_commissions
    ADD CONSTRAINT referral_commissions_referred_user_id_key UNIQUE (referred_user_id);


--
-- Name: referral_request referral_request_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referral_request
    ADD CONSTRAINT referral_request_pkey PRIMARY KEY (id);


--
-- Name: referral_requests referral_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referral_requests
    ADD CONSTRAINT referral_requests_pkey PRIMARY KEY (id);


--
-- Name: referral_rewards referral_rewards_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referral_rewards
    ADD CONSTRAINT referral_rewards_pkey PRIMARY KEY (plan_transaction_id);


--
-- Name: referral_rewards referral_rewards_transaction_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referral_rewards
    ADD CONSTRAINT referral_rewards_transaction_id_key UNIQUE (transaction_id);


--
-- Name: referrals referrals_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referrals
    ADD CONSTRAINT referrals_pkey PRIMARY KEY (id);


--
-- Name: referrals referrals_referred_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referrals
    ADD CONSTRAINT referrals_referred_id_key UNIQUE (referred_id);


--
-- Name: report report_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.report
    ADD CONSTRAINT report_pkey PRIMARY KEY (id);


--
-- Name: reward_claim reward_claim_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.reward_claim
    ADD CONSTRAINT reward_claim_pkey PRIMARY KEY (id);


--
-- Name: reward_pool reward_pool_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.reward_pool
    ADD CONSTRAINT reward_pool_pkey PRIMARY KEY (id);


--
-- Name: task_submissions task_submissions_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.task_submissions
    ADD CONSTRAINT task_submissions_pkey PRIMARY KEY (id);


--
-- Name: task_submissions task_submissions_user_id_task_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.task_submissions
    ADD CONSTRAINT task_submissions_user_id_task_id_key UNIQUE (user_id, task_id);


--
-- Name: tasks tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_pkey PRIMARY KEY (id);


--
-- Name: transactions transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.transactions
    ADD CONSTRAINT transactions_pkey PRIMARY KEY (id);


--
-- Name: user user_email_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_email_key UNIQUE (email);


--
-- Name: user user_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_pkey PRIMARY KEY (id);


--
-- Name: user user_referral_code_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_referral_code_key UNIQUE (referral_code);


--
-- Name: user_reports user_reports_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.user_reports
    ADD CONSTRAINT user_reports_pkey PRIMARY KEY (id);


--
-- Name: user user_username_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_username_key UNIQUE (username);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_invite_code_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_invite_code_key UNIQUE (invite_code);


--
-- Name: users users_phone_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_phone_key UNIQUE (phone);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: welcome_bonuses welcome_bonuses_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.welcome_bonuses
    ADD CONSTRAINT welcome_bonuses_pkey PRIMARY KEY (user_id);


--
-- Name: welcome_bonuses welcome_bonuses_transaction_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.welcome_bonuses
    ADD CONSTRAINT welcome_bonuses_transaction_id_key UNIQUE (transaction_id);


--
-- Name: withdrawal withdrawal_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.withdrawal
    ADD CONSTRAINT withdrawal_pkey PRIMARY KEY (id);


--
-- Name: withdrawal_requests withdrawal_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.withdrawal_requests
    ADD CONSTRAINT withdrawal_requests_pkey PRIMARY KEY (id);


--
-- Name: withdrawals withdrawals_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.withdrawals
    ADD CONSTRAINT withdrawals_pkey PRIMARY KEY (id);


--
-- Name: farm_activations_user_idx; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX farm_activations_user_idx ON public.farm_activations USING btree (user_id);


--
-- Name: farm_transactions_user_idx; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX farm_transactions_user_idx ON public.farm_transactions USING btree (user_id);


--
-- Name: users_email_idx; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX users_email_idx ON public.users USING btree (email);


--
-- Name: users_email_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX users_email_unique ON public.users USING btree (email) WHERE (email IS NOT NULL);


--
-- Name: users_referral_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX users_referral_unique ON public.users USING btree (referral_code) WHERE (referral_code IS NOT NULL);


--
-- Name: users_username_lower_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX users_username_lower_unique ON public.users USING btree (lower(username));


--
-- Name: users_username_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX users_username_unique ON public.users USING btree (username) WHERE (username IS NOT NULL);


--
-- Name: daily_reward_claims daily_reward_claims_investment_id_fkey; Type: FK CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.daily_reward_claims
    ADD CONSTRAINT daily_reward_claims_investment_id_fkey FOREIGN KEY (investment_id) REFERENCES apexinvest.investments(id);


--
-- Name: daily_reward_claims daily_reward_claims_user_id_fkey; Type: FK CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.daily_reward_claims
    ADD CONSTRAINT daily_reward_claims_user_id_fkey FOREIGN KEY (user_id) REFERENCES apexinvest.users(id);


--
-- Name: deposit_requests deposit_requests_user_id_fkey; Type: FK CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.deposit_requests
    ADD CONSTRAINT deposit_requests_user_id_fkey FOREIGN KEY (user_id) REFERENCES apexinvest.users(id);


--
-- Name: investments investments_user_id_fkey; Type: FK CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.investments
    ADD CONSTRAINT investments_user_id_fkey FOREIGN KEY (user_id) REFERENCES apexinvest.users(id);


--
-- Name: referrals referrals_referred_id_fkey; Type: FK CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.referrals
    ADD CONSTRAINT referrals_referred_id_fkey FOREIGN KEY (referred_id) REFERENCES apexinvest.users(id);


--
-- Name: referrals referrals_referrer_id_fkey; Type: FK CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.referrals
    ADD CONSTRAINT referrals_referrer_id_fkey FOREIGN KEY (referrer_id) REFERENCES apexinvest.users(id);


--
-- Name: transactions transactions_user_id_fkey; Type: FK CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.transactions
    ADD CONSTRAINT transactions_user_id_fkey FOREIGN KEY (user_id) REFERENCES apexinvest.users(id);


--
-- Name: withdrawals withdrawals_user_id_fkey; Type: FK CONSTRAINT; Schema: apexinvest; Owner: neondb_owner
--

ALTER TABLE ONLY apexinvest.withdrawals
    ADD CONSTRAINT withdrawals_user_id_fkey FOREIGN KEY (user_id) REFERENCES apexinvest.users(id);


--
-- Name: deposit_requests deposit_requests_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.deposit_requests
    ADD CONSTRAINT deposit_requests_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: deposit deposit_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.deposit
    ADD CONSTRAINT deposit_user_id_fkey FOREIGN KEY (user_id) REFERENCES public."user"(id);


--
-- Name: deposits deposits_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.deposits
    ADD CONSTRAINT deposits_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: farm_activations farm_activations_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.farm_activations
    ADD CONSTRAINT farm_activations_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: farm_transactions farm_transactions_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.farm_transactions
    ADD CONSTRAINT farm_transactions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: game_sessions game_sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.game_sessions
    ADD CONSTRAINT game_sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: investment investment_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.investment
    ADD CONSTRAINT investment_user_id_fkey FOREIGN KEY (user_id) REFERENCES public."user"(id);


--
-- Name: investments investments_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.investments
    ADD CONSTRAINT investments_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: referral_commissions referral_commissions_referred_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referral_commissions
    ADD CONSTRAINT referral_commissions_referred_user_id_fkey FOREIGN KEY (referred_user_id) REFERENCES public.users(id);


--
-- Name: referral_commissions referral_commissions_referrer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referral_commissions
    ADD CONSTRAINT referral_commissions_referrer_id_fkey FOREIGN KEY (referrer_id) REFERENCES public.users(id);


--
-- Name: referrals referrals_referred_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referrals
    ADD CONSTRAINT referrals_referred_id_fkey FOREIGN KEY (referred_id) REFERENCES public.users(id);


--
-- Name: referrals referrals_referrer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.referrals
    ADD CONSTRAINT referrals_referrer_id_fkey FOREIGN KEY (referrer_id) REFERENCES public.users(id);


--
-- Name: reward_claim reward_claim_investment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.reward_claim
    ADD CONSTRAINT reward_claim_investment_id_fkey FOREIGN KEY (investment_id) REFERENCES public.investment(id);


--
-- Name: reward_claim reward_claim_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.reward_claim
    ADD CONSTRAINT reward_claim_user_id_fkey FOREIGN KEY (user_id) REFERENCES public."user"(id);


--
-- Name: task_submissions task_submissions_task_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.task_submissions
    ADD CONSTRAINT task_submissions_task_id_fkey FOREIGN KEY (task_id) REFERENCES public.tasks(id);


--
-- Name: task_submissions task_submissions_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.task_submissions
    ADD CONSTRAINT task_submissions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: withdrawal_requests withdrawal_requests_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.withdrawal_requests
    ADD CONSTRAINT withdrawal_requests_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: withdrawal withdrawal_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.withdrawal
    ADD CONSTRAINT withdrawal_user_id_fkey FOREIGN KEY (user_id) REFERENCES public."user"(id);


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: cloud_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE cloud_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO neon_superuser WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: cloud_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE cloud_admin IN SCHEMA public GRANT ALL ON TABLES TO neon_superuser WITH GRANT OPTION;


--
-- PostgreSQL database dump complete
--

\unrestrict iegMp4eBFsmn95YH6peggXEKtNLBccyaJpv7aEg6QbNzz5pA4UfSPxihO6Vjx6z

