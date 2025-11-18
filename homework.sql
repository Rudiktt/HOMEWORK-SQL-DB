DROP TABLE IF EXISTS CompilationTracks;
DROP TABLE IF EXISTS AlbumArtists;
DROP TABLE IF EXISTS ArtistGenres;
DROP TABLE IF EXISTS Tracks;
DROP TABLE IF EXISTS Compilations;
DROP TABLE IF EXISTS Albums;
DROP TABLE IF EXISTS Artists;
DROP TABLE IF EXISTS Genres;


CREATE TABLE Genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Artists (
    artist_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE Albums (
    album_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    release_year INTEGER NOT NULL CHECK (release_year >= 1900)
);

CREATE TABLE Tracks (
    track_id SERIAL PRIMARY KEY,
    album_id INTEGER NOT NULL REFERENCES Albums(album_id),
    title VARCHAR(200) NOT NULL,
    duration INTEGER NOT NULL CHECK (duration > 0)
);

CREATE TABLE Compilations (
    compilation_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    release_year INTEGER NOT NULL CHECK (release_year >= 1900)
);

CREATE TABLE ArtistGenres (
    artist_id INTEGER NOT NULL REFERENCES Artists(artist_id),
    genre_id INTEGER NOT NULL REFERENCES Genres(genre_id),
    PRIMARY KEY (artist_id, genre_id)
);

CREATE TABLE AlbumArtists (
    album_id INTEGER NOT NULL REFERENCES Albums(album_id),
    artist_id INTEGER NOT NULL REFERENCES Artists(artist_id),
    PRIMARY KEY (album_id, artist_id)
);

CREATE TABLE CompilationTracks (
    compilation_id INTEGER NOT NULL REFERENCES Compilations(compilation_id),
    track_id INTEGER NOT NULL REFERENCES Tracks(track_id),
    PRIMARY KEY (compilation_id, track_id)
);

SELECT 'Все таблицы созданы успешно!' as status;
