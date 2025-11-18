insert into Genres (name) values
('Rock'),
('Pop'),
('Hip-Hop'),
('Jazz'),
('Electronic');

insert into Artists (name) values
('The Beatles'),
('Taylor Swift'),
('Eminem'),
('Drake'),
('Queen');

insert into Albums (title, release_year) values
('Abbey Road', 1969),
('1989', 2014),
('The Marshall Mathers LP', 2000),
('When We All Fall Asleep', 2019),
('A Night at the Opera', 1975),
('Scorpion', 2018),
('Folklore', 2020);

insert into Tracks (album_id, title, duration) values
(190, 'Come Together', 259),
(190, 'Something', 182),
(191, 'Shake It Off', 219),
(191, 'Blank Space', 231),
(192, 'The Real Slim Shady', 284),
(192, 'Stan', 404),
(193, 'Bad Guy', 194),
(193, 'everything i wanted', 278),
(194, 'Bohemian Rhapsody', 354),
(194, 'Love of My Life', 221),
(195, 'In My Feelings', 217),
(195, 'Gods Plan', 198),
(196, 'Cardigan', 239),
(196, 'exile', 285);

insert into Compilations (title, release_year) values
('Best of 2010s', 2019),
('Rock Classics', 2018),
('Hip-Hop Hits', 2020),
('Pop Anthems', 2021),
('Chill Vibes', 2022);

insert into ArtistGenres (artist_id, genre_id) values 
(126, 125),
(127, 126),
(128, 127),
(129, 127),
(129, 126),
(130, 125);

insert into CompilationTracks (compilation_id, track_id) values
(36, 309),
(36, 312),
(36, 315),
(37, 309),
(37, 317),
(38, 313),
(38, 319),
(39, 311),
(39, 312),
(39, 315),
(40, 316),
(40, 321),
(40, 322);

insert into AlbumArtists (album_id, artist_id) values 
(190, 126),
(191, 127),
(192, 128),
(193, 129),
(194, 130),
(195, 129),
(196, 127);
