create schema gamehub

create table gamehub.players
(
    id int IDENTITY(1,1) PRIMARY KEY
    ,
    firstname nvarchar(100) not null 
    ,
    lastname nvarchar(100) not null
    ,
    nickname NVARCHAR(100) not null UNIQUE
    ,
    email nvarchar(100) not null UNIQUE
    ,
    birth_date DATE NOT NULL
)

create table gamehub.categories
(
    id int IDENTITY(1,1) PRIMARY KEY
    ,
    name nvarchar(100) not null UNIQUE
    ,
    description nvarchar(300) not null
)

create table gamehub.games
(
    id int IDENTITY(1,1) PRIMARY KEY
    ,
    categories_id int not null 
    ,
    title nvarchar(100) not null
    ,
    release_date date not null
)

ALTER TABLE gamehub.games
ADD CONSTRAINT FK_Games_Categories
FOREIGN KEY (categories_id) REFERENCES gamehub.categories(id);

create table gamehub.players_games
(
    player_id int NOT NULL
    ,
    game_id int not null
    ,
    started_at DATETIME NOT NULL
    ,
    last_played_at DATETIME NOT NULL
    ,
    hours_played DECIMAL(5,2) DEFAULT 0 CHECK (hours_played >= 0)
)

alter TABLE gamehub.players_games
add CONSTRAINT PK_PG PRIMARY KEY (player_id, game_id)

alter table gamehub.players_games
add CONSTRAINT FK_PG_P 
FOREIGN key (player_id) REFERENCES gamehub.players(id)

alter table gamehub.players_games
add CONSTRAINT FK_PG_G
FOREIGN key (game_id) REFERENCES gamehub.games(id)


