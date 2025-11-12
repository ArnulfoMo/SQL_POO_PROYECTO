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