-- ============================================================
-- SECCIÓN 1: CREACIÓN DEL ESQUEMA Y TABLAS
-- ============================================================

-- Creación del esquema principal del proyecto
CREATE SCHEMA gamehub;


-- ============================================================
-- TABLA: players
-- ============================================================
CREATE TABLE gamehub.players
(
    id INT IDENTITY(1,1) PRIMARY KEY
    ,
    firstname NVARCHAR(100) NOT NULL 
    ,
    lastname NVARCHAR(100) NOT NULL
    ,
    nickname NVARCHAR(100) NOT NULL UNIQUE
    ,
    email NVARCHAR(100) NOT NULL UNIQUE
    ,
    birth_date DATE NOT NULL
);


-- ============================================================
-- TABLA: categories
-- ============================================================
CREATE TABLE gamehub.categories
(
    id INT IDENTITY(1,1) PRIMARY KEY
    ,
    name NVARCHAR(100) NOT NULL UNIQUE
    ,
    description NVARCHAR(300) NOT NULL
);


-- ============================================================
-- TABLA: games
-- ============================================================
CREATE TABLE gamehub.games
(
    id INT IDENTITY(1,1) PRIMARY KEY
    ,
    categories_id INT NOT NULL 
    ,
    title NVARCHAR(100) NOT NULL
    ,
    release_date DATE NOT NULL
);


-- ============================================================
-- TABLA: players_games
-- ============================================================
CREATE TABLE gamehub.players_games
(
    player_id INT NOT NULL
    ,
    game_id INT NOT NULL
    ,
    started_at DATETIME NOT NULL
    ,
    last_played_at DATETIME NOT NULL
    ,
    hours_played DECIMAL(5,2) DEFAULT 0 CHECK (hours_played >= 0)
);


-- ============================================================
-- TABLA: platforms
-- ============================================================
CREATE TABLE gamehub.platforms
(
    id INT IDENTITY(1,1) PRIMARY KEY
    ,
    name NVARCHAR(100) NOT NULL
    ,
    release_date DATE NOT NULL
    ,
    type NVARCHAR(50)
);


-- ============================================================
-- TABLA: games_platforms
-- ============================================================
CREATE TABLE gamehub.games_platforms
(
    games_id INT NOT NULL
    ,
    platforms_id INT NOT NULL
    ,
    edition NVARCHAR(50)
    ,
    active BIT DEFAULT 1
);



-- ============================================================
-- SECCIÓN 2: CONSTRAINTS (LLAVES PRIMARIAS, FORÁNEAS Y CHECKS)
-- ============================================================


-- ------------------------------------------------------------
-- Tabla: games
-- ------------------------------------------------------------
ALTER TABLE gamehub.games
ADD CONSTRAINT FK_Games_Categories
FOREIGN KEY (categories_id) REFERENCES gamehub.categories(id);

ALTER TABLE gamehub.games
ADD CONSTRAINT UQ_Games_Title_ReleaseDate UNIQUE (title, release_date);

-- ------------------------------------------------------------
-- Tabla: platforms
-- ------------------------------------------------------------
ALTER TABLE gamehub.platforms
ADD CONSTRAINT UQ_Platforms_Name UNIQUE(name);

-- ------------------------------------------------------------
-- Tabla: players_games
-- ------------------------------------------------------------
ALTER TABLE gamehub.players_games
ADD CONSTRAINT PK_PG PRIMARY KEY (player_id, game_id);

ALTER TABLE gamehub.players_games
ADD CONSTRAINT FK_PG_P 
FOREIGN KEY (player_id) REFERENCES gamehub.players(id);

ALTER TABLE gamehub.players_games
ADD CONSTRAINT FK_PG_G
FOREIGN KEY (game_id) REFERENCES gamehub.games(id);

--DROP COLUMN
ALTER TABLE gamehub.players_games DROP COLUMN started_at;
ALTER TABLE gamehub.players_games DROP COLUMN last_played_at;

ALTER TABLE gamehub.players_games DROP CONSTRAINT DF__players_g__hours__44CA3770;
ALTER TABLE gamehub.players_games DROP CONSTRAINT CK__players_g__hours__45BE5BA9;
ALTER TABLE gamehub.players_games DROP COLUMN hours_played;

--ADD COLUMN
ALTER TABLE gamehub.players_games ADD registered_date DATETIME NOT NULL;


-- ------------------------------------------------------------
-- Tabla: games_platforms
-- ------------------------------------------------------------
ALTER TABLE gamehub.games_platforms
ADD CONSTRAINT PK_GP PRIMARY KEY (games_id, platforms_id);

ALTER TABLE gamehub.games_platforms
ADD CONSTRAINT FK_GP_G
FOREIGN KEY (games_id) REFERENCES gamehub.games(id);

ALTER TABLE gamehub.games_platforms
ADD CONSTRAINT FK_GP_P
FOREIGN KEY (platforms_id) REFERENCES gamehub.platforms(id);

--DROP COLUMN
ALTER TABLE gamehub.games_platforms DROP COLUMN edition;


-- ------------------------------------------------------------
-- Tabla: platforms
-- ------------------------------------------------------------
ALTER TABLE gamehub.platforms DROP COLUMN type;