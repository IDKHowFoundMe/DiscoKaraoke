-- database: identifier.sqlite

DROP TABLE IF EXISTS Cancion;
DROP TABLE IF EXISTS Album;
DROP TABLE IF EXISTS Ano;
DROP TABLE IF EXISTS Cantante;
DROP TABLE IF EXISTS Genero;

DROP TABLE IF EXISTS CancionCantante;
-- TABLA ALBUM (1)
CREATE TABLE Album (
    IdAlbum INTEGER PRIMARY KEY AUTOINCREMENT,
    NombreAlbum VARCHAR(30) DEFAULT (''),
    FechaCreacion DATE DEFAULT ('18-01-2025'),
    FechaModificacion DATE DEFAULT (CURRENT_DATE),
    Estado VARCHAR(1) NOT NULL
);

-- TABLA CANCION (N) - TIENE LA FK A ALBUM
CREATE TABLE Cancion (
    IdCancion INTEGER PRIMARY KEY AUTOINCREMENT,
    IdAlbum INTEGER NOT NULL REFERENCES Album(IdAlbum),
    NombreCancion  VARCHAR(30) DEFAULT (''),
    FechaCreacion DATE DEFAULT ('18-01-2025'),
    FechaModificacion DATE DEFAULT (CURRENT_DATE),
    Estado VARCHAR(1) NOT NULL
);

-- TABLA AÑO (depende del álbum)
CREATE TABLE Ano(
    IdAno INTEGER PRIMARY KEY AUTOINCREMENT,
    IdAlbum INTEGER NOT NULL REFERENCES Album(IdAlbum),
    NumeroAno INTEGER,
    FechaCreacion DATE DEFAULT ('18-01-2025'),
    FechaModificacion DATE DEFAULT (CURRENT_DATE),
    Estado VARCHAR(1) NOT NULL
);

-- TABLA CANTANTE
CREATE TABLE Cantante(
    IdCantante INTEGER PRIMARY KEY AUTOINCREMENT,
    NombreCantante VARCHAR(30) DEFAULT (''),
    FechaCreacion DATE DEFAULT ('18-01-2025'),
    FechaModificacion DATE DEFAULT (CURRENT_DATE),
    Estado VARCHAR(1) NOT NULL
);

-- TABLA GENERO (depende del cantante)
CREATE TABLE Genero(
    IdGenero INTEGER PRIMARY KEY AUTOINCREMENT,
    IdCantante INTEGER NOT NULL REFERENCES Cantante(IdCantante),
    TipoGenero VARCHAR(30) DEFAULT (''),
    FechaCreacion DATE DEFAULT ('18-01-2025'),
    FechaModificacion DATE DEFAULT (CURRENT_DATE),
    Estado VARCHAR(1) NOT NULL
);

-- RELACIÓN N : N ENTRE CANCION Y CANTANTE
CREATE TABLE CancionCantante (
    IdCancion INTEGER NOT NULL REFERENCES Cancion(IdCancion),
    IdCantante INTEGER NOT NULL REFERENCES Cantante(IdCantante),
    PRIMARY KEY (IdCancion, IdCantante)
);
