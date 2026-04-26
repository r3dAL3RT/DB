SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;


DROP DATABASE IF EXISTS "IAMTHEMUSIC";


CREATE DATABASE "IAMTHEMUSIC" WITH TEMPLATE = template0 ENCODING = 'UTF8';


 
\connect "IAMTHEMUSIC"

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;



--ТАБЛИЦЫ

CREATE TABLE public.albums (
    album_name character varying(100) NOT NULL,
    duration time without time zone,
    genre character varying(20),
    album_id integer NOT NULL,
    artist_id integer,
    year_rel integer
);

CREATE TABLE public.artists (
    artist_name character varying(100),
    borned date,
    died date,
    artist_id integer NOT NULL,
    country character varying(50),
    CONSTRAINT artists_check CHECK ((borned > '1890-01-01'::date))
);

CREATE TABLE public.history_listening (
    history_id integer NOT NULL,
    user_id integer,
    song_id integer,
    listen_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.songs (
    song_name character varying(50) NOT NULL,
    artist_name character varying(100) NOT NULL,
    duration time without time zone,
    auditions bigint,
    song_id integer NOT NULL,
    album_id integer,
    CONSTRAINT songs_duration_check CHECK ((duration > '00:00:00'::time without time zone))
);

CREATE TABLE public.user_favorites (
    user_id integer NOT NULL,
    song_id integer NOT NULL,
    added_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.users (
    user_nickname character varying(50) NOT NULL,
    registration_date date NOT NULL,
    email character varying(100),
    subscription_type character varying(20) DEFAULT 'free'::character varying,
    country character varying(50),
    user_id_serial integer NOT NULL
);




--ОЧЕРЕДИ

CREATE SEQUENCE public.albums_album_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.albums_album_id_seq OWNED BY public.albums.album_id;

CREATE SEQUENCE public.artists_artist_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.artists_artist_id_seq OWNED BY public.artists.artist_id;

CREATE SEQUENCE public.history_listening_history_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.history_listening_history_id_seq OWNED BY public.history_listening.history_id;

CREATE SEQUENCE public.songs_song_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.songs_song_id_seq OWNED BY public.songs.song_id;

CREATE SEQUENCE public.users_user_id_serial_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.users_user_id_serial_seq OWNED BY public.users.user_id_serial;



ALTER TABLE ONLY public.albums ALTER COLUMN album_id SET DEFAULT nextval('public.albums_album_id_seq'::regclass);
ALTER TABLE ONLY public.artists ALTER COLUMN artist_id SET DEFAULT nextval('public.artists_artist_id_seq'::regclass);
ALTER TABLE ONLY public.history_listening ALTER COLUMN history_id SET DEFAULT nextval('public.history_listening_history_id_seq'::regclass);
ALTER TABLE ONLY public.songs ALTER COLUMN song_id SET DEFAULT nextval('public.songs_song_id_seq'::regclass);
ALTER TABLE ONLY public.users ALTER COLUMN user_id_serial SET DEFAULT nextval('public.users_user_id_serial_seq'::regclass);
ALTER TABLE public.users
ADD CONSTRAINT users_lower_nickname_exclude
EXCLUDE (lower(user_nickname) WITH =);



--НАПОЛНЕНИЕ
--АЛЬБОМЫ
INSERT INTO public.albums VALUES ('The Money Store', '00:41:22', 'rap', 1, 3, 2012);
INSERT INTO public.albums VALUES ('Gamma', '00:27:10', 'techno', 2, 4, 2024);
INSERT INTO public.albums VALUES ('The Eminem Show', '01:17:30', 'rap', 3, 5, 2002);
INSERT INTO public.albums VALUES ('Smells Like Children', '00:50:54', 'rock', 4, 6, 1995);
INSERT INTO public.albums VALUES ('Avtoportrety', '00:24:57', 'rap', 5, 7, 2015);
INSERT INTO public.albums VALUES ('Russia34', '00:48:40', 'rap', 6, 8, 2024);
INSERT INTO public.albums VALUES ('Mutter', '00:45:00', 'rock', 7, 9, 2001);
INSERT INTO public.albums VALUES ('kensshi', '00:30:48', 'rap', 8, 10, 2019);
INSERT INTO public.albums VALUES ('Dummy', '00:49:03', 'trip-hop', 9, 11, 1994);
INSERT INTO public.albums VALUES ('Vechny zhid', '00:41:33', 'rap', 11, 13, 2011);
INSERT INTO public.albums VALUES ('EUSEXUA', '00:42:58', 'techno', 12, 14, 2025);
INSERT INTO public.albums VALUES ('Slipknot', '00:50:00', 'new metal', 13, 15, 1999);
INSERT INTO public.albums VALUES ('Gruppa krovi', '00:47:16', 'rock', 14, 16, 1988);
INSERT INTO public.albums VALUES ('MM...Food', '00:48:54', 'rap', 15, 17, 2004);
INSERT INTO public.albums VALUES ('Doggystyle', '00:52:29', 'rap', 16, 18, 1993);
INSERT INTO public.albums VALUES ('The Chronic', '01:00:02', 'rap', 17, 19, 1992);
INSERT INTO public.albums VALUES ('KROK', '00:28:00', 'art-pop', 10, 12, 2025);

--ИСПОЛНИТЕЛИ
INSERT INTO public.artists VALUES ('Death Grips', '1980-01-01', NULL, 3, 'USA');
INSERT INTO public.artists VALUES ('Eminem', '1972-10-17', NULL, 5, 'USA');
INSERT INTO public.artists VALUES ('Marilyn Manson', '1969-01-05', NULL, 6, 'USA');
INSERT INTO public.artists VALUES ('Slipknot', '1995-09-01', NULL, 15, 'USA');
INSERT INTO public.artists VALUES ('Snoop Dogg', '1971-10-20', NULL, 18, 'USA');
INSERT INTO public.artists VALUES ('Dr.Dre', '1965-02-18', NULL, 19, 'USA');
INSERT INTO public.artists VALUES ('Portishead', '1991-01-01', NULL, 11, 'UK');
INSERT INTO public.artists VALUES ('FKA twigs', '1988-01-16', NULL, 14, 'UK');
INSERT INTO public.artists VALUES ('Haski', '1993-02-10', NULL, 7, 'Russia');
INSERT INTO public.artists VALUES ('Slava KPSS', '1990-05-09', NULL, 8, 'Russia');
INSERT INTO public.artists VALUES ('Oxxxymiron', '1985-01-31', NULL, 13, 'Russia');
INSERT INTO public.artists VALUES ('SOUZ', '1992-01-01', NULL, 12, 'Belarus');
INSERT INTO public.artists VALUES ('Kino', '1981-06-01', '1990-08-15', 16, 'Russia, USSR');
INSERT INTO public.artists VALUES ('maslo chernogo tmina', '2015-01-01', NULL, 10, 'Kazakhstan');
INSERT INTO public.artists VALUES ('Rammstein', '1994-01-01', NULL, 9, 'Germany');
INSERT INTO public.artists VALUES ('Gesaffelstein', '1987-05-15', NULL, 4, 'France');
INSERT INTO public.artists VALUES ('MF DOOM', '1971-07-13', '2020-10-31', 17, 'USA, UK');


--ПЕСНИ
INSERT INTO public.songs VALUES ('Eastern Mordor', 'Oxxxymiron', '00:02:49', 3081682, 6, 11);
INSERT INTO public.songs VALUES ('Tentakli', 'Oxxxymiron', '00:03:41', 6595482, 7, 11);
INSERT INTO public.songs VALUES ('Spontannoe samovozgoranie', 'Oxxxymiron', '00:02:32', 2861924, 8, 11);
INSERT INTO public.songs VALUES ('CCTV', 'Oxxxymiron', '00:02:17', 1840789, 9, 11);
INSERT INTO public.songs VALUES ('Still MC', 'Oxxxymiron', '00:03:24', 959983, 10, 11);
INSERT INTO public.songs VALUES ('Vechny zhid', 'Oxxxymiron', '00:02:33', 920752, 12, 11);
INSERT INTO public.songs VALUES ('V bulbulyatore', 'Oxxxymiron', '00:02:47', 803916, 13, 11);
INSERT INTO public.songs VALUES ('Numbers and Colours', 'Oxxxymiron', '00:02:41', 1007553, 15, 11);
INSERT INTO public.songs VALUES ('Russky Cockney', 'Oxxxymiron', '00:02:37', 1151837, 16, 11);
INSERT INTO public.songs VALUES ('In shit', 'Oxxxymiron', '00:02:30', 3286352, 17, 11);
INSERT INTO public.songs VALUES ('Krokodilovy slezy', 'Oxxxymiron', '00:02:41', 2439517, 18, 11);
INSERT INTO public.songs VALUES ('Zhuk v muraveynike', 'Oxxxymiron', '00:04:00', 1599751, 19, 11);
INSERT INTO public.songs VALUES ('Beef Rap', 'MF DOOM', '00:04:39', 29610301, 20, 15);
INSERT INTO public.songs VALUES ('Hoe Cakes', 'MF DOOM', '00:03:54', 209580235, 21, 15);
INSERT INTO public.songs VALUES ('Potholderz', 'MF DOOM', '00:03:20', 59270742, 22, 15);
INSERT INTO public.songs VALUES ('One Beer', 'MF DOOM', '00:04:18', 248203450, 23, 15);
INSERT INTO public.songs VALUES ('Deep Fried Frenz', 'MF DOOM', '00:04:59', 48896277, 24, 15);
INSERT INTO public.songs VALUES ('Poo-Putt Platter', 'MF DOOM', '00:01:13', 12870670, 25, 15);
INSERT INTO public.songs VALUES ('Fillet-O-Rapper', 'MF DOOM', '00:01:03', 10902714, 26, 15);
INSERT INTO public.songs VALUES ('Gumbo', 'MF DOOM', '00:00:49', 10501288, 27, 15);
INSERT INTO public.songs VALUES ('Fig Leaf Bi-Carbonate', 'MF DOOM', '00:03:19', 10711239, 28, 15);
INSERT INTO public.songs VALUES ('Kon Karne', 'MF DOOM', '00:02:51', 21343052, 29, 15);
INSERT INTO public.songs VALUES ('Guinnesses', 'MF DOOM', '00:04:41', 20626552, 30, 15);
INSERT INTO public.songs VALUES ('Kon Queso', 'MF DOOM', '00:04:00', 27434397, 31, 15);
INSERT INTO public.songs VALUES ('Rapp Snitch Knishes', 'MF DOOM', '00:02:52', 419186479, 32, 15);
INSERT INTO public.songs VALUES ('Vomitspit', 'MF DOOM', '00:02:48', 55609914, 33, 15);
INSERT INTO public.songs VALUES ('Kookies', 'MF DOOM', '00:04:01', 21880579, 34, 15);
INSERT INTO public.songs VALUES ('Mein Herz brennt', 'Rammstein', '00:04:39', 257114942, 35, 7);
INSERT INTO public.songs VALUES ('Links 2 3 4', 'Rammstein', '00:03:36', 167354422, 36, 7);
INSERT INTO public.songs VALUES ('Sonne', 'Rammstein', '00:04:32', 751931119, 37, 7);
INSERT INTO public.songs VALUES ('Ich will', 'Rammstein', '00:03:37', 308127431, 38, 7);
INSERT INTO public.songs VALUES ('Feuer frei', 'Rammstein', '00:03:08', 313959027, 39, 7);
INSERT INTO public.songs VALUES ('Mutter', 'Rammstein', '00:04:28', 114133769, 40, 7);
INSERT INTO public.songs VALUES ('Spieluhr', 'Rammstein', '00:04:46', 64386345, 41, 7);
INSERT INTO public.songs VALUES ('Zwitter', 'Rammstein', '00:04:17', 39109406, 42, 7);
INSERT INTO public.songs VALUES ('Rein raus', 'Rammstein', '00:03:09', 92267884, 43, 7);
INSERT INTO public.songs VALUES ('Adios', 'Rammstein', '00:03:48', 36747883, 44, 7);
INSERT INTO public.songs VALUES ('Nebel', 'Rammstein', '00:04:54', 24494486, 45, 7);
INSERT INTO public.songs VALUES ('Mysterons', 'Portishead', '00:05:05', 34804260, 46, 9);
INSERT INTO public.songs VALUES ('Sour Times', 'Portishead', '00:04:12', 102081799, 47, 9);
INSERT INTO public.songs VALUES ('Strangers', 'Portishead', '00:03:57', 29470371, 48, 9);
INSERT INTO public.songs VALUES ('It Could Be Sweet', 'Portishead', '00:04:17', 33798134, 49, 9);
INSERT INTO public.songs VALUES ('Wandering Star', 'Portishead', '00:04:53', 47502242, 50, 9);
INSERT INTO public.songs VALUES ('It''s A Fire', 'Portishead', '00:03:46', 17558612, 51, 9);
INSERT INTO public.songs VALUES ('Numb', 'Portishead', '00:03:55', 36305174, 52, 9);
INSERT INTO public.songs VALUES ('Roads', 'Portishead', '00:05:03', 134189605, 53, 9);
INSERT INTO public.songs VALUES ('Pedestal', 'Portishead', '00:03:40', 13765135, 54, 9);
INSERT INTO public.songs VALUES ('Biscuit', 'Portishead', '00:05:02', 15041274, 55, 9);
INSERT INTO public.songs VALUES ('Glory Box', 'Portishead', '00:05:08', 357900622, 56, 9);
INSERT INTO public.songs VALUES ('Kpok / Krok', 'SOUZ', '00:03:06', 186262, 57, 10);
INSERT INTO public.songs VALUES ('Lingua Do Mundo', 'SOUZ, Tim Bernardes', '00:03:54', 100088, 58, 10);
INSERT INTO public.songs VALUES ('Hiti / Nici', 'SOUZ', '00:02:57', 97283, 59, 10);
INSERT INTO public.songs VALUES ('Kali ty zapytajes', 'SOUZ', '00:02:55', 50018, 60, 10);
INSERT INTO public.songs VALUES ('Cichi Karahod', 'SOUZ', '00:02:49', 49307, 61, 10);
INSERT INTO public.songs VALUES ('P7 Blues', 'SOUZ', '00:03:00', 91928, 62, 10);
INSERT INTO public.songs VALUES ('Voo Livre', 'SOUZ', '00:03:45', 48498, 63, 10);
INSERT INTO public.songs VALUES ('VCB', 'SOUZ', '00:02:45', 38584, 64, 10);
INSERT INTO public.songs VALUES ('Smak zyccia', 'SOUZ', '00:02:44', 52664, 65, 10);
INSERT INTO public.songs VALUES ('Eusexua', 'FKA twigs', '00:04:23', 27727133, 66, 12);
INSERT INTO public.songs VALUES ('Girl Feels Good', 'FKA twigs', '00:03:56', 11873628, 67, 12);
INSERT INTO public.songs VALUES ('Perfect Stranger', 'FKA twigs', '00:03:17', 20457237, 68, 12);
INSERT INTO public.songs VALUES ('Drums of Death', 'FKA twigs, Koreless', '00:03:11', 15388705, 69, 12);
INSERT INTO public.songs VALUES ('Room Of Fools', 'FKA twigs', '00:04:25', 8058802, 70, 12);
INSERT INTO public.songs VALUES ('Sticky', 'FKA twigs', '00:02:57', 8346529, 71, 12);
INSERT INTO public.songs VALUES ('Keep It, Hold It', 'FKA twigs', '00:04:32', 5423654, 72, 12);
INSERT INTO public.songs VALUES ('Childlike Things', 'FKA twigs, North West', '00:02:30', 20543867, 73, 12);
INSERT INTO public.songs VALUES ('Striptease', 'FKA twigs', '00:04:43', 12563948, 74, 12);
INSERT INTO public.songs VALUES ('24hr Dog', 'FKA twigs', '00:04:41', 5348651, 75, 12);
INSERT INTO public.songs VALUES ('Wanderlust', 'FKA twigs', '00:04:17', 4030822, 76, 12);
INSERT INTO public.songs VALUES ('clip', 'maslo chernogo tmina', '00:02:00', 3402422, 77, 8);
INSERT INTO public.songs VALUES ('oobatz', 'maslo chernogo tmina', '00:01:53', 1135835, 78, 8);
INSERT INTO public.songs VALUES ('magiya', 'maslo chernogo tmina', '00:01:51', 2568819, 79, 8);
INSERT INTO public.songs VALUES ('moy brat zasypayet na rassvete', 'maslo chernogo tmina', '00:02:57', 814501, 80, 8);
INSERT INTO public.songs VALUES ('v''yuga menya zamela', 'maslo chernogo tmina', '00:02:50', 818728, 81, 8);
INSERT INTO public.songs VALUES ('spi, chelovek', 'maslo chernogo tmina', '00:02:13', 659927, 82, 8);
INSERT INTO public.songs VALUES ('SAJH', 'maslo chernogo tmina', '00:03:06', 605280, 83, 8);
INSERT INTO public.songs VALUES ('slishkom', 'maslo chernogo tmina', '00:03:10', 1179823, 84, 8);
INSERT INTO public.songs VALUES ('tak za kogo zhe bolet na etoy zemle', 'maslo chernogo tmina', '00:02:37', 1299901, 85, 8);
INSERT INTO public.songs VALUES ('bolshe/menshe', 'maslo chernogo tmina', '00:02:28', 806735, 86, 8);
INSERT INTO public.songs VALUES ('sagyndym', 'maslo chernogo tmina', '00:01:48', 488084, 87, 8);
INSERT INTO public.songs VALUES ('bez nazvaniya', 'maslo chernogo tmina', '00:02:18', 2421190, 88, 8);
INSERT INTO public.songs VALUES ('Privet so dna', 'Oxxxymiron, domiNo', '00:05:05', 2431833, 11, 11);
INSERT INTO public.songs VALUES ('lam', 'maslo chernogo tmina', '00:01:31', 371880, 89, 8);
INSERT INTO public.songs VALUES ('Get Got', 'Death Grips', '00:02:51', 58198622, 90, 1);
INSERT INTO public.songs VALUES ('The Fever (Aye Aye)', 'Death Grips', '00:03:06', 23563677, 91, 1);
INSERT INTO public.songs VALUES ('Lost Boys', 'Death Grips', '00:03:06', 11721628, 92, 1);
INSERT INTO public.songs VALUES ('Blackjack', 'Death Grips', '00:02:22', 11004020, 93, 1);
INSERT INTO public.songs VALUES ('Hustle Bones', 'Death Grips', '00:03:12', 20592181, 94, 1);
INSERT INTO public.songs VALUES ('I''ve Seen Footage', 'Death Grips', '00:03:22', 56345462, 95, 1);
INSERT INTO public.songs VALUES ('Double Helix', 'Death Grips', '00:02:40', 10083859, 96, 1);
INSERT INTO public.songs VALUES ('System Blower', 'Death Grips', '00:03:48', 10501415, 97, 1);
INSERT INTO public.songs VALUES ('The Cage', 'Death Grips', '00:03:31', 8780933, 98, 1);
INSERT INTO public.songs VALUES ('Punk Weight', 'Death Grips', '00:03:24', 11451697, 99, 1);
INSERT INTO public.songs VALUES ('Fuck That', 'Death Grips', '00:02:24', 5708129, 100, 1);
INSERT INTO public.songs VALUES ('Bitch Please', 'Death Grips', '00:02:56', 8837573, 101, 1);
INSERT INTO public.songs VALUES ('Hacker', 'Death Grips', '00:04:35', 36721567, 102, 1);
INSERT INTO public.songs VALUES ('Digital Slaves', 'Gesaffelstein', '00:01:54', 1634626, 103, 2);
INSERT INTO public.songs VALUES ('Hard Dreams', 'Gesaffelstein, Yan Wagner', '00:02:50', 4381783, 104, 2);
INSERT INTO public.songs VALUES ('Your Share Of The Night', 'Gesaffelstein', '00:03:09', 1051621, 105, 2);
INSERT INTO public.songs VALUES ('Hysteria', 'Gesaffelstein', '00:01:55', 842086, 106, 2);
INSERT INTO public.songs VALUES ('The Urge', 'Gesaffelstein', '00:02:24', 781031, 107, 2);
INSERT INTO public.songs VALUES ('Mania', 'Gesaffelstein', '00:02:35', 569443, 108, 2);
INSERT INTO public.songs VALUES ('Lost Love', 'Gesaffelstein', '00:02:33', 401468, 109, 2);
INSERT INTO public.songs VALUES ('The Perfect', 'Gesaffelstein', '00:02:24', 1031307, 110, 2);
INSERT INTO public.songs VALUES ('Psycho', 'Gesaffelstein', '00:02:04', 506624, 111, 2);
INSERT INTO public.songs VALUES ('Tyranny', 'Gesaffelstein', '00:02:38', 523943, 112, 2);
INSERT INTO public.songs VALUES ('Emet', 'Gesaffelstein', '00:02:40', 284877, 113, 2);
INSERT INTO public.songs VALUES ('Curtains Up - Skit', 'Eminem', '00:00:29', 435477, 114, 3);
INSERT INTO public.songs VALUES ('White America', 'Eminem', '00:05:24', 196298539, 115, 3);
INSERT INTO public.songs VALUES ('Business', 'Eminem', '00:04:11', 259602652, 116, 3);
INSERT INTO public.songs VALUES ('Cleanin Out My Closet', 'Eminem', '00:04:57', 505756421, 117, 3);
INSERT INTO public.songs VALUES ('Square Dance', 'Eminem', '00:05:23', 94554418, 118, 3);
INSERT INTO public.songs VALUES ('The Kiss - Skit', 'Eminem', '00:01:15', 28388432, 119, 3);
INSERT INTO public.songs VALUES ('Soldier', 'Eminem', '00:03:46', 144086551, 120, 3);
INSERT INTO public.songs VALUES ('Say Goodbye Hollywood', 'Eminem', '00:04:32', 71768288, 121, 3);
INSERT INTO public.songs VALUES ('Drips', 'Eminem, Obie Trice', '00:04:45', 52007714, 122, 3);
INSERT INTO public.songs VALUES ('Without Me', 'Eminem', '00:04:50', 2870679355, 123, 3);
INSERT INTO public.songs VALUES ('Paul Rosenberg - Skit', 'Eminem', '00:00:22', 71352, 124, 3);
INSERT INTO public.songs VALUES ('Sing For The Moment', 'Eminem', '00:05:39', 662724103, 125, 3);
INSERT INTO public.songs VALUES ('Superman', 'Eminem, Dina Rae', '00:05:50', 1270318011, 126, 3);
INSERT INTO public.songs VALUES ('Hailie''s Song', 'Eminem', '00:05:20', 161344021, 127, 3);
INSERT INTO public.songs VALUES ('Steve Berman - Skit', 'Eminem', '00:00:33', 23073820, 128, 3);
INSERT INTO public.songs VALUES ('When The Music Stops', 'Eminem, D12', '00:04:29', 96452980, 129, 3);
INSERT INTO public.songs VALUES ('Say What You Say', 'Eminem, Dr. Dre', '00:05:09', 57635473, 130, 3);
INSERT INTO public.songs VALUES ('Till I Collapse', 'Eminem, Nate Dogg', '00:04:57', 2370730421, 131, 3);
INSERT INTO public.songs VALUES ('My Dad''s Gone Crazy', 'Eminem, Hailie Jade', '00:04:27', 107318305, 132, 3);
INSERT INTO public.songs VALUES ('Curtains Close', 'Eminem', '00:01:01', 21561221, 133, 3);
INSERT INTO public.songs VALUES ('The Hands Of Small Children', 'Marilyn Manson', '00:01:34', 1250294, 134, 4);
INSERT INTO public.songs VALUES ('Diary Of A Dope Fiend', 'Marilyn Manson', '00:05:55', 1963698, 135, 4);
INSERT INTO public.songs VALUES ('Shitty Chicken Gang Bang - Edit Version', 'Marilyn Manson', '00:01:19', 974626, 136, 4);
INSERT INTO public.songs VALUES ('Sympathy For The Parents', 'Marilyn Manson', '00:01:00', 979648, 138, 4);
INSERT INTO public.songs VALUES ('Sweet Dreams (Are Made Of This)', 'Marilyn Manson', '00:04:53', 461927597, 139, 4);
INSERT INTO public.songs VALUES ('Everlasting Cocksucker - Remix Version', 'Marilyn Manson, Charlie Clouser', '00:05:13', 1584902, 140, 4);
INSERT INTO public.songs VALUES ('Fuck Frankie', 'Marilyn Manson', '00:01:48', 838414, 141, 4);
INSERT INTO public.songs VALUES ('I Put A Spell On You', 'Marilyn Manson', '00:03:36', 16754417, 142, 4);
INSERT INTO public.songs VALUES ('May Cause Discoloration Of The Urine Or Feces', 'Marilyn Manson', '00:03:59', 772696, 143, 4);
INSERT INTO public.songs VALUES ('Scabs, Guns and Peanut Butter', 'Marilyn Manson', '00:01:01', 834013, 144, 4);
INSERT INTO public.songs VALUES ('White Trash - Remix Version', 'Marilyn Manson', '00:02:47', 1230312, 146, 4);
INSERT INTO public.songs VALUES ('Dancing With The One Legged...', 'Marilyn Manson', '00:00:46', 691789, 147, 4);
INSERT INTO public.songs VALUES ('Rock N Roll Nigger', 'Marilyn Manson', '00:03:31', 4265334, 148, 4);
INSERT INTO public.songs VALUES ('Shitty Chicken Gang Bang', 'Marilyn Manson', '00:04:22', 171142, 149, 4);
INSERT INTO public.songs VALUES ('Durachok', 'Haski', '00:03:46', 831217, 150, 5);
INSERT INTO public.songs VALUES ('Tarakaniy bog', 'Haski, RICH', '00:04:56', 591275, 151, 5);
INSERT INTO public.songs VALUES ('Gospodin sobaka', 'Haski', '00:04:26', 361990, 152, 5);
INSERT INTO public.songs VALUES ('Krot', 'Haski', '00:03:23', 385418, 153, 5);
INSERT INTO public.songs VALUES ('Otoplenie', 'Haski', '00:04:31', 3139898, 154, 5);
INSERT INTO public.songs VALUES ('Beng beng', 'Haski', '00:03:52', 852993, 155, 5);
INSERT INTO public.songs VALUES ('IntroFreestyle2024', 'Slava KPSS', '00:02:59', 573634, 156, 6);
INSERT INTO public.songs VALUES ('Kogda ty sloman', 'Slava KPSS, ЮГ 404', '00:01:53', 432432, 157, 6);
INSERT INTO public.songs VALUES ('Strana-Gangster', 'Slava KPSS', '00:02:20', 285357, 158, 6);
INSERT INTO public.songs VALUES ('812', 'Slava KPSS', '00:03:40', 324841, 159, 6);
INSERT INTO public.songs VALUES ('Ya ostayus', 'Slava KPSS', '00:02:38', 434986, 160, 6);
INSERT INTO public.songs VALUES ('Moi patsany', 'Slava KPSS', '00:03:43', 195610, 161, 6);
INSERT INTO public.songs VALUES ('Elizium', 'Slava KPSS', '00:02:37', 267501, 162, 6);
INSERT INTO public.songs VALUES ('Blesk i nishcheta', 'Slava KPSS', '00:03:00', 258521, 163, 6);
INSERT INTO public.songs VALUES ('Mne stydno zhit', 'Slava KPSS', '00:03:10', 652440, 164, 6);
INSERT INTO public.songs VALUES ('Dengi i Bog', 'Slava KPSS', '00:05:00', 267147, 165, 6);
INSERT INTO public.songs VALUES ('Ya lyublyu tebya, devochka', 'Slava KPSS', '00:02:44', 198629, 166, 6);
INSERT INTO public.songs VALUES ('Crystal Kay', 'Slava KPSS, Masha Hima', '00:02:31', 248641, 167, 6);
INSERT INTO public.songs VALUES ('Vse lyubyat mertvykh', 'Slava KPSS', '00:03:35', 189831, 168, 6);
INSERT INTO public.songs VALUES ('Heath Ledger', 'Slava KPSS', '00:03:01', 181632, 169, 6);
INSERT INTO public.songs VALUES ('Nas delayut travmy', 'Slava KPSS', '00:02:50', 304828, 170, 6);
INSERT INTO public.songs VALUES ('Ya ne veryu v smert', 'Slava KPSS', '00:02:55', 222822, 171, 6);
INSERT INTO public.songs VALUES ('742617000027', 'Slipknot', '00:00:36', 21942173, 172, 13);
INSERT INTO public.songs VALUES ('(sic)', 'Slipknot', '00:03:19', 183511678, 173, 13);
INSERT INTO public.songs VALUES ('Eyeless', 'Slipknot', '00:03:56', 227598844, 174, 13);
INSERT INTO public.songs VALUES ('Wait and Bleed', 'Slipknot', '00:02:27', 594874903, 175, 13);
INSERT INTO public.songs VALUES ('Surfacing', 'Slipknot', '00:03:38', 125776714, 176, 13);
INSERT INTO public.songs VALUES ('Spit It Out', 'Slipknot', '00:02:39', 258215812, 177, 13);
INSERT INTO public.songs VALUES ('Tattered & Torn', 'Slipknot', '00:02:53', 25097043, 178, 13);
INSERT INTO public.songs VALUES ('Me Inside', 'Slipknot', '00:02:39', 25413488, 179, 13);
INSERT INTO public.songs VALUES ('Liberate', 'Slipknot', '00:03:04', 60696446, 180, 13);
INSERT INTO public.songs VALUES ('Prosthetics', 'Slipknot', '00:04:58', 27245888, 181, 13);
INSERT INTO public.songs VALUES ('No Life', 'Slipknot', '00:02:47', 33286061, 182, 13);
INSERT INTO public.songs VALUES ('Diluted', 'Slipknot', '00:03:23', 26910327, 183, 13);
INSERT INTO public.songs VALUES ('Only One', 'Slipknot', '00:02:24', 24900944, 184, 13);
INSERT INTO public.songs VALUES ('Scissors', 'Slipknot', '00:08:23', 24665723, 185, 13);
INSERT INTO public.songs VALUES ('Eeyore', 'Slipknot', '00:02:47', 24141144, 186, 13);
INSERT INTO public.songs VALUES ('Gruppa krovi', 'Kino', '00:04:44', 30644633, 187, 14);
INSERT INTO public.songs VALUES ('Zakroy za mnoy dver, ya ukhozhu', 'Kino', '00:04:16', 11731942, 188, 14);
INSERT INTO public.songs VALUES ('War', 'Kino', '00:04:04', 4148313, 189, 14);
INSERT INTO public.songs VALUES ('Spokoinaya noch', 'Kino', '00:06:04', 11169666, 190, 14);
INSERT INTO public.songs VALUES ('Mama, my vse soshli s uma', 'Kino', '00:04:07', 6453965, 191, 14);
INSERT INTO public.songs VALUES ('Boshetunmay', 'Kino', '00:04:07', 2328593, 192, 14);
INSERT INTO public.songs VALUES ('V nashikh glazakh', 'Kino', '00:03:34', 7892666, 193, 14);
INSERT INTO public.songs VALUES ('Poprobuy spet vmeste so mnoy', 'Kino', '00:04:35', 3281534, 194, 14);
INSERT INTO public.songs VALUES ('Prokhozhii', 'Kino', '00:03:38', 1211634, 195, 14);
INSERT INTO public.songs VALUES ('Dalshe deystvovat budem my', 'Kino', '00:03:56', 4257213, 196, 14);
INSERT INTO public.songs VALUES ('Legenda', 'Kino', '00:04:08', 2297524, 197, 14);
INSERT INTO public.songs VALUES ('Bathtub', 'Snoop Dogg', '00:01:50', 9980750, 198, 16);
INSERT INTO public.songs VALUES ('G Funk Intro', 'Snoop Dogg', '00:02:24', 26500256, 199, 16);
INSERT INTO public.songs VALUES ('Gin and Juice', 'Snoop Dogg', '00:03:31', 524949122, 200, 16);
INSERT INTO public.songs VALUES ('Tha Shiznit', 'Snoop Dogg', '00:04:40', 56113127, 201, 16);
INSERT INTO public.songs VALUES ('Lodi Dodi', 'Snoop Dogg', '00:05:01', 39522981, 202, 16);
INSERT INTO public.songs VALUES ('Murder Was The Case', 'Snoop Dogg', '00:03:38', 67394900, 203, 16);
INSERT INTO public.songs VALUES ('Serial Killa', 'Snoop Dogg, D.O.C., RBX, Tha Dogg Pound', '00:03:33', 8134621, 204, 16);
INSERT INTO public.songs VALUES ('Who Am I (Whats My Name)?', 'Snoop Dogg', '00:04:06', 340391016, 205, 16);
INSERT INTO public.songs VALUES ('For All My Niggaz & Bitches', 'Snoop Dogg, The Lady Of Rage, Tha Dogg Pound', '00:04:43', 17704008, 206, 16);
INSERT INTO public.songs VALUES ('Aint No Fun (If The Homies Cant Have None)', 'Snoop Dogg, Nate Dogg, Warren G, Kurupt', '00:04:06', 163628512, 207, 16);
INSERT INTO public.songs VALUES ('Doggy Dogg World', 'Snoop Dogg, Tha Dogg Pound, The Dramatics', '00:05:38', 31606865, 208, 16);
INSERT INTO public.songs VALUES ('Gz and Hustlas', 'Snoop Dogg', '00:04:35', 50255671, 209, 16);
INSERT INTO public.songs VALUES ('Pump Pump', 'Snoop Dogg', '00:04:39', 21224982, 210, 16);
INSERT INTO public.songs VALUES ('The Chronic (Intro)', 'Dr. Dre, Snoop Dogg', '00:01:57', 12552062, 211, 17);
INSERT INTO public.songs VALUES ('Fuck Wit Dre Day (And Everybodys Celebratin)', 'Dr. Dre, Snoop Dogg, RBX, Jewell', '00:04:51', 93459215, 212, 17);
INSERT INTO public.songs VALUES ('Let Me Ride', 'Dr. Dre, Snoop Dogg, RBX, Jewell', '00:04:20', 67125456, 213, 17);
INSERT INTO public.songs VALUES ('The Day The Niggaz Took Over', 'Dr. Dre, Daz, Snoop Dogg, RBX', '00:04:33', 10698788, 214, 17);
INSERT INTO public.songs VALUES ('Nuthin But A "G" Thang', 'Dr. Dre, Snoop Dogg', '00:03:57', 554553614, 215, 17);
INSERT INTO public.songs VALUES ('Deeez Nuunts', 'Dr. Dre, Warren G, Snoop Dogg, Nate Dogg, Daz', '00:05:06', 13183122, 216, 17);
INSERT INTO public.songs VALUES ('Lil Ghetto Boy', 'Dr. Dre, Daz, Snoop Dogg', '00:05:24', 15727908, 217, 17);
INSERT INTO public.songs VALUES ('A Nigga Witta Gun', 'Dr. Dre', '00:03:51', 7252514, 218, 17);
INSERT INTO public.songs VALUES ('Rat-Tat-Tat-Tat', 'Dr. Dre, RBX, Snoop Dogg, BJ', '00:03:47', 6826761, 219, 17);
INSERT INTO public.songs VALUES ('The $20 Sack Pyramid', 'Dr. Dre, DOC', '00:02:52', 3351077, 220, 17);
INSERT INTO public.songs VALUES ('Lyrical Gangbang', 'Dr. Dre', '00:04:04', 6129456, 221, 17);
INSERT INTO public.songs VALUES ('High Powered', 'Dr. Dre, The Lady Of Rage, RBX, Daz', '00:02:43', 5723124, 222, 17);
INSERT INTO public.songs VALUES ('The Doctors Office', 'Dr. Dre, Jewell, The Lady Of Rage, Snoop Dogg, RBX', '00:01:03', 2375589, 223, 17);
INSERT INTO public.songs VALUES ('Stranded On Death Row', 'Dr. Dre, Kurupt, RBX, The Lady Of Rage', '00:04:46', 6710655, 224, 17);
INSERT INTO public.songs VALUES ('The Roach (The Chronic Outro)', 'Dr. Dre', '00:04:35', 3422679, 225, 17);
INSERT INTO public.songs VALUES ('Bitches Aint Shit', 'Dr. Dre, Snoop Dogg, Daz, Kurupt, Jewell', '00:04:48', 31104467, 226, 17);
INSERT INTO public.songs VALUES ('Kiddie Grinder - Remix Version', 'Marilyn Manson, Dave Ogilvie, Joe Bishara, Anthony Valcic', '00:04:23', 1462015, 137, 4);
INSERT INTO public.songs VALUES ('Dance Of The Dope Hats - Remix Version', 'Marilyn Manson, Dave Ogilvie, Joe Bishara, Anthony Valcic', '00:04:39', 1148507, 145, 4);
INSERT INTO public.songs VALUES ('Sudba moralista', 'Oxxxymiron', '00:01:53', 813304, 14, 11);


--ЛЮБИМОЕ
INSERT INTO public.user_favorites VALUES (3, 28, '2023-02-14 10:22:18');
INSERT INTO public.user_favorites VALUES (18, 199, '2023-03-08 16:45:33');
INSERT INTO public.user_favorites VALUES (9, 77, '2023-04-05 08:30:47');
INSERT INTO public.user_favorites VALUES (22, 154, '2023-05-19 13:15:29');
INSERT INTO public.user_favorites VALUES (6, 41, '2023-06-12 19:40:55');
INSERT INTO public.user_favorites VALUES (14, 168, '2023-07-03 11:25:16');
INSERT INTO public.user_favorites VALUES (27, 92, '2023-08-22 14:50:42');
INSERT INTO public.user_favorites VALUES (11, 135, '2023-09-17 20:35:24');
INSERT INTO public.user_favorites VALUES (25, 63, '2023-10-11 09:10:38');
INSERT INTO public.user_favorites VALUES (2, 187, '2023-11-30 17:55:51');
INSERT INTO public.user_favorites VALUES (16, 106, '2023-12-24 12:40:13');
INSERT INTO public.user_favorites VALUES (29, 49, '2024-01-06 15:20:37');
INSERT INTO public.user_favorites VALUES (8, 172, '2024-01-09 18:45:22');
INSERT INTO public.user_favorites VALUES (20, 81, '2024-01-13 10:30:45');
INSERT INTO public.user_favorites VALUES (13, 144, '2024-01-16 14:15:58');
INSERT INTO public.user_favorites VALUES (5, 205, '2024-01-18 16:50:31');
INSERT INTO public.user_favorites VALUES (24, 57, '2024-01-22 11:25:44');
INSERT INTO public.user_favorites VALUES (30, 119, '2024-01-24 13:40:19');
INSERT INTO public.user_favorites VALUES (7, 96, '2024-01-30 19:20:53');
INSERT INTO public.user_favorites VALUES (19, 131, '2023-05-03 08:45:27');
INSERT INTO public.user_favorites VALUES (4, 170, '2023-06-28 15:30:11');
INSERT INTO public.user_favorites VALUES (12, 74, '2023-08-14 10:55:36');
INSERT INTO public.user_favorites VALUES (26, 157, '2023-09-21 17:40:48');
INSERT INTO public.user_favorites VALUES (10, 39, '2023-10-30 14:25:59');
INSERT INTO public.user_favorites VALUES (23, 182, '2023-11-27 09:50:22');
INSERT INTO public.user_favorites VALUES (15, 108, '2023-12-19 12:15:43');
INSERT INTO public.user_favorites VALUES (28, 53, '2024-01-08 16:30:17');
INSERT INTO public.user_favorites VALUES (1, 195, '2024-01-12 20:45:39');
INSERT INTO public.user_favorites VALUES (17, 86, '2024-01-14 11:20:54');
INSERT INTO public.user_favorites VALUES (21, 127, '2024-01-17 13:55:28');
INSERT INTO public.user_favorites VALUES (3, 160, '2024-01-19 15:40:12');
INSERT INTO public.user_favorites VALUES (9, 72, '2024-01-21 18:25:46');
INSERT INTO public.user_favorites VALUES (14, 139, '2024-01-23 10:10:33');
INSERT INTO public.user_favorites VALUES (22, 191, '2024-01-25 14:35:57');
INSERT INTO public.user_favorites VALUES (6, 101, '2024-01-26 12:50:21');
INSERT INTO public.user_favorites VALUES (11, 164, '2024-01-27 16:15:48');
INSERT INTO public.user_favorites VALUES (25, 47, '2024-01-28 09:40:15');
INSERT INTO public.user_favorites VALUES (2, 132, '2024-01-29 19:25:39');
INSERT INTO public.user_favorites VALUES (16, 75, '2024-01-31 08:30:52');
INSERT INTO public.user_favorites VALUES (29, 189, '2023-07-12 14:45:26');
INSERT INTO public.user_favorites VALUES (8, 117, '2023-08-25 11:20:41');
INSERT INTO public.user_favorites VALUES (20, 153, '2023-09-14 17:55:34');
INSERT INTO public.user_favorites VALUES (13, 66, '2023-10-22 10:40:18');
INSERT INTO public.user_favorites VALUES (5, 179, '2023-11-09 15:25:47');
INSERT INTO public.user_favorites VALUES (24, 124, '2023-12-03 13:50:29');
INSERT INTO public.user_favorites VALUES (30, 93, '2023-12-28 18:35:12');
INSERT INTO public.user_favorites VALUES (7, 146, '2024-01-02 09:20:45');
INSERT INTO public.user_favorites VALUES (19, 59, '2024-01-03 16:55:38');
INSERT INTO public.user_favorites VALUES (4, 200, '2024-01-05 14:30:21');
INSERT INTO public.user_favorites VALUES (12, 83, '2024-01-07 11:45:57');
INSERT INTO public.user_favorites VALUES (3, 45, '2023-06-15 14:30:22');
INSERT INTO public.user_favorites VALUES (7, 128, '2023-07-21 09:15:45');
INSERT INTO public.user_favorites VALUES (12, 89, '2023-08-03 18:42:10');
INSERT INTO public.user_favorites VALUES (5, 156, '2023-09-11 21:05:33');
INSERT INTO public.user_favorites VALUES (19, 32, '2023-10-28 11:20:17');
INSERT INTO public.user_favorites VALUES (8, 201, '2023-11-05 16:55:08');
INSERT INTO public.user_favorites VALUES (14, 67, '2023-12-12 08:30:59');
INSERT INTO public.user_favorites VALUES (22, 145, '2024-01-08 13:45:21');
INSERT INTO public.user_favorites VALUES (25, 98, '2024-01-19 20:10:44');
INSERT INTO public.user_favorites VALUES (2, 178, '2024-01-25 17:25:36');
INSERT INTO public.user_favorites VALUES (11, 55, '2024-01-30 10:40:12');
INSERT INTO public.user_favorites VALUES (27, 122, '2023-05-14 15:18:27');
INSERT INTO public.user_favorites VALUES (6, 199, '2023-04-22 19:33:51');
INSERT INTO public.user_favorites VALUES (16, 77, '2023-08-17 12:05:03');
INSERT INTO public.user_favorites VALUES (9, 134, '2023-10-05 14:50:29');
INSERT INTO public.user_favorites VALUES (21, 43, '2023-11-29 09:25:47');
INSERT INTO public.user_favorites VALUES (4, 188, '2023-12-07 22:15:38');
INSERT INTO public.user_favorites VALUES (13, 91, '2024-01-02 11:30:55');
INSERT INTO public.user_favorites VALUES (28, 116, '2024-01-10 16:20:41');
INSERT INTO public.user_favorites VALUES (1, 162, '2024-01-15 13:45:19');
INSERT INTO public.user_favorites VALUES (17, 38, '2023-07-08 10:10:10');
INSERT INTO public.user_favorites VALUES (24, 105, '2023-09-25 18:35:24');
INSERT INTO public.user_favorites VALUES (10, 152, '2023-11-18 20:55:16');
INSERT INTO public.user_favorites VALUES (20, 61, '2023-12-25 08:15:32');
INSERT INTO public.user_favorites VALUES (15, 193, '2024-01-05 14:25:48');
INSERT INTO public.user_favorites VALUES (29, 84, '2024-01-12 17:40:53');
INSERT INTO public.user_favorites VALUES (23, 126, '2024-01-20 09:50:37');
INSERT INTO public.user_favorites VALUES (26, 71, '2023-06-30 12:30:15');
INSERT INTO public.user_favorites VALUES (18, 149, '2023-08-09 19:45:28');
INSERT INTO public.user_favorites VALUES (30, 52, '2023-10-15 15:20:09');
INSERT INTO public.user_favorites VALUES (3, 112, '2023-11-22 11:55:42');
INSERT INTO public.user_favorites VALUES (7, 165, '2023-12-28 16:10:34');
INSERT INTO public.user_favorites VALUES (12, 79, '2024-01-03 10:35:26');
INSERT INTO public.user_favorites VALUES (5, 141, '2024-01-07 13:15:18');
INSERT INTO public.user_favorites VALUES (19, 95, '2024-01-11 18:40:57');
INSERT INTO public.user_favorites VALUES (8, 203, '2024-01-14 14:50:23');
INSERT INTO public.user_favorites VALUES (14, 58, '2024-01-17 20:25:39');
INSERT INTO public.user_favorites VALUES (22, 136, '2024-01-21 12:30:44');
INSERT INTO public.user_favorites VALUES (25, 184, '2024-01-23 09:45:51');
INSERT INTO public.user_favorites VALUES (2, 69, '2024-01-26 17:20:13');
INSERT INTO public.user_favorites VALUES (11, 121, '2024-01-27 15:35:27');
INSERT INTO public.user_favorites VALUES (27, 48, '2024-01-28 11:40:32');
INSERT INTO public.user_favorites VALUES (6, 155, '2024-01-29 19:55:46');
INSERT INTO public.user_favorites VALUES (16, 102, '2024-01-31 08:25:59');
INSERT INTO public.user_favorites VALUES (9, 176, '2023-07-14 14:30:21');
INSERT INTO public.user_favorites VALUES (21, 87, '2023-09-03 16:45:33');
INSERT INTO public.user_favorites VALUES (4, 130, '2023-10-19 10:20:47');
INSERT INTO public.user_favorites VALUES (13, 196, '2023-12-14 13:55:58');
INSERT INTO public.user_favorites VALUES (28, 64, '2024-01-01 18:10:12');
INSERT INTO public.user_favorites VALUES (1, 143, '2024-01-04 20:40:25');


--ПОЛЬЗОВАТЕЛИ
INSERT INTO public.users VALUES ('sound_explorer', '2023-02-01', 'sound.explorer@mail.com', 'premium', 'USA', 1);
INSERT INTO public.users VALUES ('melody_hunter', '2023-03-12', 'melody.hunter@mail.com', 'free', 'Canada', 2);
INSERT INTO public.users VALUES ('beat_maker', '2023-01-08', 'beat.maker@mail.com', 'premium', 'Germany', 3);
INSERT INTO public.users VALUES ('rhythm_queen', '2023-04-05', 'rhythm.queen@mail.com', 'family', 'France', 4);
INSERT INTO public.users VALUES ('tune_seeker', '2023-02-20', 'tune.seeker@mail.com', 'free', 'UK', 5);
INSERT INTO public.users VALUES ('note_collector', '2023-03-25', 'note.collector@mail.com', 'premium', 'Italy', 6);
INSERT INTO public.users VALUES ('chord_master', '2023-01-15', 'chord.master@mail.com', 'premium', 'Spain', 7);
INSERT INTO public.users VALUES ('harmony_finder', '2023-04-18', 'harmony.finder@mail.com', 'free', 'Netherlands', 8);
INSERT INTO public.users VALUES ('audio_artist', '2023-02-28', 'audio.artist@mail.com', 'family', 'Sweden', 9);
INSERT INTO public.users VALUES ('music_voyager', '2023-03-07', 'music.voyager@mail.com', 'premium', 'USA', 10);
INSERT INTO public.users VALUES ('song_traveler', '2023-01-22', 'song.traveler@mail.com', 'free', 'Australia', 11);
INSERT INTO public.users VALUES ('track_digger', '2023-04-12', 'track.digger@mail.com', 'premium', 'Japan', 12);
INSERT INTO public.users VALUES ('playlist_creator', '2023-02-14', 'playlist.creator@mail.com', 'family', 'Brazil', 13);
INSERT INTO public.users VALUES ('genre_explorer', '2023-03-30', 'genre.explorer@mail.com', 'premium', 'Mexico', 14);
INSERT INTO public.users VALUES ('vinyl_collector', '2023-01-05', 'vinyl.collector@mail.com', 'free', 'USA', 15);
INSERT INTO public.users VALUES ('john_doe', '2024-01-15', 'john@example.com', 'premium', 'USA', 16);
INSERT INTO public.users VALUES ('jane_smith', '2024-01-14', 'jane@example.com', 'free', 'UK', 17);
INSERT INTO public.users VALUES ('alex_brown', '2024-01-13', 'alex@example.com', 'premium', 'Canada', 18);
INSERT INTO public.users VALUES ('lisa_wang', '2024-01-12', 'lisa@example.com', 'free', 'China', 19);
INSERT INTO public.users VALUES ('mike_jones', '2024-01-11', 'mike@example.com', 'premium', 'Australia', 20);
INSERT INTO public.users VALUES ('sara_miller', '2024-01-10', 'sara@example.com', 'free', 'Germany', 21);
INSERT INTO public.users VALUES ('tom_clark', '2024-01-09', 'tom@example.com', 'premium', 'France', 22);
INSERT INTO public.users VALUES ('emily_taylor', '2024-01-08', 'emily@example.com', 'free', 'Spain', 23);
INSERT INTO public.users VALUES ('david_lee', '2024-01-07', 'david@example.com', 'premium', 'South Korea', 24);
INSERT INTO public.users VALUES ('olivia_wilson', '2024-01-06', 'olivia@example.com', 'free', 'Japan', 25);
INSERT INTO public.users VALUES ('james_martin', '2024-01-05', 'james@example.com', 'premium', 'Brazil', 26);
INSERT INTO public.users VALUES ('sophia_white', '2024-01-04', 'sophia@example.com', 'free', 'Italy', 27);
INSERT INTO public.users VALUES ('robert_garcia', '2024-01-03', 'robert@example.com', 'premium', 'Mexico', 28);
INSERT INTO public.users VALUES ('mia_rodriguez', '2024-01-02', 'mia@example.com', 'free', 'Argentina', 29);
INSERT INTO public.users VALUES ('william_thomas', '2024-01-01', 'william@example.com', 'premium', 'Netherlands', 30);


-- Заполнение таблицы history_listening
INSERT INTO public.history_listening (user_id, song_id, listen_date)
VALUES
-- Пользователь 1 (sound_explorer) - прослушал 12 песен
(1, 123, '2024-01-10 08:15:23'),
(1, 187, '2024-01-11 14:30:45'),
(1, 195, '2024-01-12 19:20:12'),
(1, 123, '2024-01-13 11:45:33'),
(1, 162, '2024-01-14 16:55:21'),
(1, 143, '2024-01-15 09:10:47'),
(1, 195, '2024-01-15 22:30:15'),
(1, 123, '2024-01-16 13:25:42'),
(1, 187, '2024-01-17 17:40:18'),
(1, 195, '2024-01-18 20:15:36'),
(1, 162, '2024-01-19 10:50:29'),
(1, 143, '2024-01-20 15:35:54'),

-- Пользователь 2 (melody_hunter) - прослушал 10 песен
(2, 187, '2024-01-09 12:20:33'),
(2, 132, '2024-01-10 18:45:11'),
(2, 178, '2024-01-11 21:30:25'),
(2, 187, '2024-01-12 14:15:42'),
(2, 132, '2024-01-13 09:40:17'),
(2, 178, '2024-01-14 16:25:39'),
(2, 187, '2024-01-15 11:50:23'),
(2, 132, '2024-01-16 19:35:48'),
(2, 178, '2024-01-17 13:20:15'),
(2, 187, '2024-01-18 17:45:32'),

-- Пользователь 3 (beat_maker) - прослушал 15 песен
(3, 28, '2024-01-08 10:25:14'),
(3, 45, '2024-01-09 15:40:27'),
(3, 160, '2024-01-10 20:15:43'),
(3, 112, '2024-01-11 11:30:19'),
(3, 28, '2024-01-12 14:55:36'),
(3, 45, '2024-01-13 09:20:52'),
(3, 160, '2024-01-14 18:45:24'),
(3, 112, '2024-01-15 13:10:38'),
(3, 28, '2024-01-16 16:35:47'),
(3, 45, '2024-01-17 21:50:13'),
(3, 160, '2024-01-18 12:05:29'),
(3, 112, '2024-01-19 15:30:42'),
(3, 28, '2024-01-20 19:45:58'),
(3, 45, '2024-01-21 08:20:34'),
(3, 160, '2024-01-22 17:35:46'),

-- Пользователь 4 (rhythm_queen) - прослушал 8 песен
(4, 170, '2024-01-10 13:45:21'),
(4, 130, '2024-01-11 16:20:37'),
(4, 188, '2024-01-12 19:55:42'),
(4, 200, '2024-01-13 11:30:18'),
(4, 170, '2024-01-14 14:45:33'),
(4, 130, '2024-01-15 17:20:49'),
(4, 188, '2024-01-16 20:55:14'),
(4, 200, '2024-01-17 12:30:27'),

-- Пользователь 5 (tune_seeker) - прослушал 12 песен
(5, 205, '2024-01-09 09:15:28'),
(5, 179, '2024-01-10 12:40:43'),
(5, 156, '2024-01-11 15:25:57'),
(5, 141, '2024-01-12 18:50:32'),
(5, 205, '2024-01-13 10:35:46'),
(5, 179, '2024-01-14 13:20:19'),
(5, 156, '2024-01-15 16:45:34'),
(5, 141, '2024-01-16 19:30:48'),
(5, 205, '2024-01-17 11:15:23'),
(5, 179, '2024-01-18 14:40:37'),
(5, 156, '2024-01-19 17:25:52'),
(5, 141, '2024-01-20 20:50:16'),

-- Пользователь 6 (note_collector) - прослушал 10 песен
(6, 41, '2024-01-10 14:30:25'),
(6, 199, '2024-01-11 17:45:39'),
(6, 155, '2024-01-12 20:20:54'),
(6, 101, '2024-01-13 12:35:18'),
(6, 41, '2024-01-14 15:50:32'),
(6, 199, '2024-01-15 18:25:47'),
(6, 155, '2024-01-16 21:10:23'),
(6, 101, '2024-01-17 13:45:36'),
(6, 41, '2024-01-18 16:30:49'),
(6, 199, '2024-01-19 19:15:54'),

-- Пользователь 7 (chord_master) - прослушал 14 песен
(7, 96, '2024-01-08 11:20:34'),
(7, 128, '2024-01-09 14:45:48'),
(7, 146, '2024-01-10 17:30:12'),
(7, 165, '2024-01-11 20:15:27'),
(7, 96, '2024-01-12 12:40:43'),
(7, 128, '2024-01-13 15:25:57'),
(7, 146, '2024-01-14 18:10:32'),
(7, 165, '2024-01-15 21:35:46'),
(7, 96, '2024-01-16 13:20:19'),
(7, 128, '2024-01-17 16:45:34'),
(7, 146, '2024-01-18 19:30:48'),
(7, 165, '2024-01-19 11:15:23'),
(7, 96, '2024-01-20 14:40:37'),
(7, 128, '2024-01-21 17:25:52'),

-- Пользователь 8 (harmony_finder) - прослушал 13 песен
(8, 172, '2024-01-09 10:15:28'),
(8, 117, '2024-01-10 13:40:43'),
(8, 201, '2024-01-11 16:25:57'),
(8, 203, '2024-01-12 19:50:32'),
(8, 172, '2024-01-13 11:35:46'),
(8, 117, '2024-01-14 14:20:19'),
(8, 201, '2024-01-15 17:45:34'),
(8, 203, '2024-01-16 20:30:48'),
(8, 172, '2024-01-17 12:15:23'),
(8, 117, '2024-01-18 15:40:37'),
(8, 201, '2024-01-19 18:25:52'),
(8, 203, '2024-01-20 21:10:16'),
(8, 172, '2024-01-21 13:45:31'),

-- Пользователь 9 (audio_artist) - прослушал 11 песен
(9, 77, '2024-01-10 08:30:25'),
(9, 134, '2024-01-11 11:45:39'),
(9, 72, '2024-01-12 14:20:54'),
(9, 176, '2024-01-13 16:35:18'),
(9, 77, '2024-01-14 19:50:32'),
(9, 134, '2024-01-15 12:25:47'),
(9, 72, '2024-01-16 15:10:23'),
(9, 176, '2024-01-17 18:45:36'),
(9, 77, '2024-01-18 21:30:49'),
(9, 134, '2024-01-19 14:15:54'),
(9, 72, '2024-01-20 17:40:28'),

-- Пользователь 10 (music_voyager) - прослушал 9 песен
(10, 39, '2024-01-11 09:25:34'),
(10, 152, '2024-01-12 12:40:48'),
(10, 39, '2024-01-13 15:30:12'),
(10, 152, '2024-01-14 18:15:27'),
(10, 39, '2024-01-15 20:40:43'),
(10, 152, '2024-01-16 13:25:57'),
(10, 39, '2024-01-17 16:10:32'),
(10, 152, '2024-01-18 19:35:46'),
(10, 39, '2024-01-19 11:20:19'),

-- Пользователь 11 (song_traveler) - прослушал 10 песен
(11, 135, '2024-01-10 14:20:28'),
(11, 164, '2024-01-11 17:35:43'),
(11, 55, '2024-01-12 20:20:57'),
(11, 121, '2024-01-13 12:45:32'),
(11, 135, '2024-01-14 15:30:46'),
(11, 164, '2024-01-15 18:15:19'),
(11, 55, '2024-01-16 21:40:34'),
(11, 121, '2024-01-17 14:25:48'),
(11, 135, '2024-01-18 17:10:23'),
(11, 164, '2024-01-19 20:35:37'),

-- Пользователь 12 (track_digger) - прослушал 8 песен
(12, 74, '2024-01-11 10:15:28'),
(12, 89, '2024-01-12 13:30:43'),
(12, 83, '2024-01-13 16:25:57'),
(12, 79, '2024-01-14 19:10:32'),
(12, 74, '2024-01-15 11:45:46'),
(12, 89, '2024-01-16 14:30:19'),
(12, 83, '2024-01-17 17:55:34'),
(12, 79, '2024-01-18 20:40:48'),

-- Пользователь 13 (playlist_creator) - прослушал 12 песен
(13, 144, '2024-01-09 09:20:34'),
(13, 66, '2024-01-10 12:45:48'),
(13, 91, '2024-01-11 15:30:12'),
(13, 196, '2024-01-12 18:15:27'),
(13, 144, '2024-01-13 20:40:43'),
(13, 66, '2024-01-14 13:25:57'),
(13, 91, '2024-01-15 16:10:32'),
(13, 196, '2024-01-16 19:35:46'),
(13, 144, '2024-01-17 11:20:19'),
(13, 66, '2024-01-18 14:45:34'),
(13, 91, '2024-01-19 17:30:48'),
(13, 196, '2024-01-20 20:15:23'),

-- Пользователь 14 (genre_explorer) - прослушал 10 песен
(14, 168, '2024-01-10 11:25:28'),
(14, 67, '2024-01-11 14:40:43'),
(14, 139, '2024-01-12 17:25:57'),
(14, 58, '2024-01-13 20:10:32'),
(14, 168, '2024-01-14 12:45:46'),
(14, 67, '2024-01-15 15:30:19'),
(14, 139, '2024-01-16 18:55:34'),
(14, 58, '2024-01-17 21:40:48'),
(14, 168, '2024-01-18 13:25:23'),
(14, 67, '2024-01-19 16:40:37'),

-- Пользователь 15 (vinyl_collector) - прослушал 8 песен
(15, 108, '2024-01-11 08:30:25'),
(15, 193, '2024-01-12 11:45:39'),
(15, 108, '2024-01-13 14:20:54'),
(15, 193, '2024-01-14 16:35:18'),
(15, 108, '2024-01-15 19:50:32'),
(15, 193, '2024-01-16 12:25:47'),
(15, 108, '2024-01-17 15:10:23'),
(15, 193, '2024-01-18 18:45:36'),

-- Пользователь 16 (john_doe) - прослушал 7 песен
(16, 106, '2024-01-12 09:15:28'),
(16, 75, '2024-01-13 12:30:43'),
(16, 102, '2024-01-14 15:25:57'),
(16, 106, '2024-01-15 18:10:32'),
(16, 75, '2024-01-16 20:45:46'),
(16, 102, '2024-01-17 13:30:19'),
(16, 106, '2024-01-18 16:55:34'),

-- Пользователь 17 (jane_smith) - прослушал 6 песен
(17, 86, '2024-01-13 10:20:34'),
(17, 38, '2024-01-14 13:45:48'),
(17, 86, '2024-01-15 16:30:12'),
(17, 38, '2024-01-16 19:15:27'),
(17, 86, '2024-01-17 11:40:43'),
(17, 38, '2024-01-18 14:25:57'),

-- Пользователь 18 (alex_brown) - прослушал 9 песен
(18, 199, '2024-01-12 08:15:28'),
(18, 149, '2024-01-13 11:40:43'),
(18, 199, '2024-01-14 14:25:57'),
(18, 149, '2024-01-15 17:10:32'),
(18, 199, '2024-01-16 20:35:46'),
(18, 149, '2024-01-17 12:20:19'),
(18, 199, '2024-01-18 15:45:34'),
(18, 149, '2024-01-19 18:30:48'),
(18, 199, '2024-01-20 21:15:23'),

-- Пользователь 19 (lisa_wang) - прослушал 11 песен
(19, 131, '2024-01-11 09:25:34'),
(19, 32, '2024-01-12 12:40:48'),
(19, 95, '2024-01-13 15:30:12'),
(19, 59, '2024-01-14 18:15:27'),
(19, 131, '2024-01-15 20:40:43'),
(19, 32, '2024-01-16 13:25:57'),
(19, 95, '2024-01-17 16:10:32'),
(19, 59, '2024-01-18 19:35:46'),
(19, 131, '2024-01-19 11:20:19'),
(19, 32, '2024-01-20 14:45:34'),
(19, 95, '2024-01-21 17:30:48'),

-- Пользователь 20 (mike_jones) - прослушал 10 песен
(20, 81, '2024-01-12 10:15:28'),
(20, 153, '2024-01-13 13:30:43'),
(20, 61, '2024-01-14 16:25:57'),
(20, 81, '2024-01-15 19:10:32'),
(20, 153, '2024-01-16 11:45:46'),
(20, 61, '2024-01-17 14:30:19'),
(20, 81, '2024-01-18 17:55:34'),
(20, 153, '2024-01-19 20:40:48'),
(20, 61, '2024-01-20 13:25:23'),
(20, 81, '2024-01-21 16:40:37'),

-- Пользователь 21 (sara_miller) - прослушал 8 песен
(21, 127, '2024-01-13 08:20:34'),
(21, 43, '2024-01-14 11:45:48'),
(21, 87, '2024-01-15 14:30:12'),
(21, 127, '2024-01-16 17:15:27'),
(21, 43, '2024-01-17 20:40:43'),
(21, 87, '2024-01-18 12:25:57'),
(21, 127, '2024-01-19 15:10:32'),
(21, 43, '2024-01-20 18:35:46'),

-- Пользователь 22 (tom_clark) - прослушал 12 песен
(22, 154, '2024-01-11 09:15:28'),
(22, 145, '2024-01-12 12:40:43'),
(22, 191, '2024-01-13 15:25:57'),
(22, 136, '2024-01-14 18:10:32'),
(22, 154, '2024-01-15 20:45:46'),
(22, 145, '2024-01-16 13:30:19'),
(22, 191, '2024-01-17 16:55:34'),
(22, 136, '2024-01-18 19:40:48'),
(22, 154, '2024-01-19 11:25:23'),
(22, 145, '2024-01-20 14:40:37'),
(22, 191, '2024-01-21 17:55:52'),
(22, 136, '2024-01-22 20:30:16'),

-- Пользователь 23 (emily_taylor) - прослушал 7 песен
(23, 182, '2024-01-12 10:20:34'),
(23, 126, '2024-01-13 13:45:48'),
(23, 182, '2024-01-14 16:30:12'),
(23, 126, '2024-01-15 19:15:27'),
(23, 182, '2024-01-16 11:40:43'),
(23, 126, '2024-01-17 14:25:57'),
(23, 182, '2024-01-18 17:10:32'),

-- Пользователь 24 (david_lee) - прослушал 9 песен
(24, 57, '2024-01-11 08:15:28'),
(24, 124, '2024-01-12 11:40:43'),
(24, 105, '2024-01-13 14:25:57'),
(24, 184, '2024-01-14 17:10:32'),
(24, 57, '2024-01-15 20:35:46'),
(24, 124, '2024-01-16 12:20:19'),
(24, 105, '2024-01-17 15:45:34'),
(24, 184, '2024-01-18 18:30:48'),
(24, 57, '2024-01-19 21:15:23'),

-- Пользователь 25 (olivia_wilson) - прослушал 11 песен
(25, 63, '2024-01-10 09:25:34'),
(25, 98, '2024-01-11 12:40:48'),
(25, 47, '2024-01-12 15:30:12'),
(25, 184, '2024-01-13 18:15:27'),
(25, 63, '2024-01-14 20:40:43'),
(25, 98, '2024-01-15 13:25:57'),
(25, 47, '2024-01-16 16:10:32'),
(25, 184, '2024-01-17 19:35:46'),
(25, 63, '2024-01-18 11:20:19'),
(25, 98, '2024-01-19 14:45:34'),
(25, 47, '2024-01-20 17:30:48'),

-- Пользователь 26 (james_martin) - прослушал 6 песен
(26, 157, '2024-01-12 10:15:28'),
(26, 71, '2024-01-13 13:30:43'),
(26, 157, '2024-01-14 16:25:57'),
(26, 71, '2024-01-15 19:10:32'),
(26, 157, '2024-01-16 11:45:46'),
(26, 71, '2024-01-17 14:30:19'),

-- Пользователь 27 (sophia_white) - прослушал 8 песен
(27, 92, '2024-01-11 08:20:34'),
(27, 122, '2024-01-12 11:45:48'),
(27, 48, '2024-01-13 14:30:12'),
(27, 92, '2024-01-14 17:15:27'),
(27, 122, '2024-01-15 20:40:43'),
(27, 48, '2024-01-16 12:25:57'),
(27, 92, '2024-01-17 15:10:32'),
(27, 122, '2024-01-18 18:35:46'),

-- Пользователь 28 (robert_garcia) - прослушал 9 песен
(28, 53, '2024-01-10 09:15:28'),
(28, 116, '2024-01-11 12:40:43'),
(28, 64, '2024-01-12 15:25:57'),
(28, 53, '2024-01-13 18:10:32'),
(28, 116, '2024-01-14 20:45:46'),
(28, 64, '2024-01-15 13:30:19'),
(28, 53, '2024-01-16 16:55:34'),
(28, 116, '2024-01-17 19:40:48'),
(28, 64, '2024-01-18 11:25:23'),

-- Пользователь 29 (mia_rodriguez) - прослушал 10 песен
(29, 49, '2024-01-09 08:20:34'),
(29, 189, '2024-01-10 11:45:48'),
(29, 84, '2024-01-11 14:30:12'),
(29, 52, '2024-01-12 17:15:27'),
(29, 49, '2024-01-13 20:40:43'),
(29, 189, '2024-01-14 12:25:57'),
(29, 84, '2024-01-15 15:10:32'),
(29, 52, '2024-01-16 18:35:46'),
(29, 49, '2024-01-17 21:20:19'),
(29, 189, '2024-01-18 13:45:34'),

-- Пользователь 30 (william_thomas) - прослушал 11 песен
(30, 119, '2024-01-10 09:25:34'),
(30, 93, '2024-01-11 12:40:48'),
(30, 119, '2024-01-12 15:30:12'),
(30, 93, '2024-01-13 18:15:27'),
(30, 119, '2024-01-14 20:40:43'),
(30, 93, '2024-01-15 13:25:57'),
(30, 119, '2024-01-16 16:10:32'),
(30, 93, '2024-01-17 19:35:46'),
(30, 119, '2024-01-18 11:20:19'),
(30, 93, '2024-01-19 14:45:34'),
(30, 119, '2024-01-20 17:30:48');





ALTER TABLE ONLY public.albums
    ADD CONSTRAINT albums_pkey PRIMARY KEY (album_id);
ALTER TABLE ONLY public.artists
    ADD CONSTRAINT artists_artist_name_key UNIQUE (artist_name);
ALTER TABLE ONLY public.artists
    ADD CONSTRAINT artists_pkey PRIMARY KEY (artist_id);
ALTER TABLE ONLY public.history_listening
    ADD CONSTRAINT history_listening_pkey PRIMARY KEY (history_id);
ALTER TABLE ONLY public.songs
    ADD CONSTRAINT songs_pkey PRIMARY KEY (song_id);
ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT user_favorites_pkey PRIMARY KEY (user_id, song_id);
ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);
ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_user_id_serial_user_nickname_key UNIQUE (email, user_id_serial, user_nickname);
ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id_serial);
ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_user_nickname_key UNIQUE (user_nickname);

ALTER TABLE ONLY public.albums
    ADD CONSTRAINT fk_albums_artists FOREIGN KEY (artist_id) REFERENCES public.artists(artist_id);
ALTER TABLE ONLY public.songs
    ADD CONSTRAINT fk_songs_album FOREIGN KEY (album_id) REFERENCES public.albums(album_id) ON DELETE CASCADE;
ALTER TABLE ONLY public.history_listening
    ADD CONSTRAINT history_listening_song_id_fkey FOREIGN KEY (song_id) REFERENCES public.songs(song_id);
ALTER TABLE ONLY public.history_listening
    ADD CONSTRAINT history_listening_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id_serial);
ALTER TABLE ONLY public.songs
    ADD CONSTRAINT songs_album_id_fkey FOREIGN KEY (album_id) REFERENCES public.albums(album_id);
ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT user_favorites_song_id_fkey FOREIGN KEY (song_id) REFERENCES public.songs(song_id);
ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT user_favorites_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id_serial);






--ИНДЕКСЫ
CREATE INDEX idx_albums_artist_id ON public.albums USING btree (artist_id);
CREATE INDEX idx_albums_genre ON public.albums USING btree (genre);
CREATE INDEX idx_albums_year_rel ON public.albums USING btree (year_rel);
CREATE INDEX idx_artists_borned ON public.artists USING btree (borned);
CREATE INDEX idx_artists_country ON public.artists USING btree (country);
CREATE INDEX idx_favorites_added_date ON public.user_favorites USING btree (added_date);
CREATE INDEX idx_favorites_song_id ON public.user_favorites USING btree (song_id);
CREATE INDEX idx_favorites_user_id ON public.user_favorites USING btree (user_id);
CREATE INDEX idx_history_listen_date ON public.history_listening USING btree (listen_date);
CREATE INDEX idx_history_song_id ON public.history_listening USING btree (song_id);
CREATE INDEX idx_history_user_id ON public.history_listening USING btree (user_id);
CREATE INDEX idx_history_user_song_date ON public.history_listening USING btree (user_id, song_id, listen_date);
CREATE INDEX idx_songs_album_id ON public.songs USING btree (album_id);
CREATE INDEX idx_songs_artist_name ON public.songs USING btree (artist_name);
CREATE INDEX idx_songs_auditions ON public.songs USING btree (auditions DESC);
CREATE INDEX idx_songs_name_artist ON public.songs USING btree (song_name, artist_name);
CREATE INDEX idx_users_country ON public.users USING btree (country);
CREATE INDEX idx_users_country_subscription ON public.users USING btree (country, subscription_type);
CREATE INDEX idx_users_email ON public.users USING btree (email);
CREATE INDEX idx_users_registration_date ON public.users USING btree (registration_date);
CREATE INDEX idx_users_subscription_type ON public.users USING btree (subscription_type);


