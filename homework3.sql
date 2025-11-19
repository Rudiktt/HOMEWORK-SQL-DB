TRUNCATE TABLE 
    CompilationTracks, 
    AlbumArtists, 
    ArtistGenres, 
    Tracks, 
    Compilations, 
    Albums, 
    Artists, 
    Genres 
RESTART IDENTITY CASCADE;

INSERT INTO Genres (name) VALUES
('Rock'),
('Pop'),
('Hip-Hop'),
('Jazz'),
('Electronic');

INSERT INTO Artists (name) VALUES
('The Beatles'),
('Taylor Swift'),
('Eminem'),
('Drake'),
('Queen');

INSERT INTO Albums (title, release_year) VALUES
('Abbey Road', 1969),
('1989', 2014),
('The Marshall Mathers LP', 2000),
('When We All Fall Asleep', 2019),
('A Night at the Opera', 1975),
('Scorpion', 2018),
('Folklore', 2020);

INSERT INTO Tracks (album_id, title, duration)
SELECT album_id, 'Come Together', 259 FROM Albums WHERE title = 'Abbey Road'
UNION ALL
SELECT album_id, 'Something', 182 FROM Albums WHERE title = 'Abbey Road'
UNION ALL
SELECT album_id, 'Shake It Off', 219 FROM Albums WHERE title = '1989'
UNION ALL
SELECT album_id, 'Blank Space', 231 FROM Albums WHERE title = '1989'
UNION ALL
SELECT album_id, 'The Real Slim Shady', 284 FROM Albums WHERE title = 'The Marshall Mathers LP'
UNION ALL
SELECT album_id, 'Stan', 404 FROM Albums WHERE title = 'The Marshall Mathers LP'
UNION ALL
SELECT album_id, 'Bad Guy', 194 FROM Albums WHERE title = 'When We All Fall Asleep'
UNION ALL
SELECT album_id, 'everything i wanted', 278 FROM Albums WHERE title = 'When We All Fall Asleep'
UNION ALL
SELECT album_id, 'Bohemian Rhapsody', 354 FROM Albums WHERE title = 'A Night at the Opera'
UNION ALL
SELECT album_id, 'Love of My Life', 221 FROM Albums WHERE title = 'A Night at the Opera'
UNION ALL
SELECT album_id, 'In My Feelings', 217 FROM Albums WHERE title = 'Scorpion'
UNION ALL
SELECT album_id, 'Gods Plan', 198 FROM Albums WHERE title = 'Scorpion'
UNION ALL
SELECT album_id, 'Cardigan', 239 FROM Albums WHERE title = 'Folklore'
UNION ALL
SELECT album_id, 'exile', 285 FROM Albums WHERE title = 'Folklore';


INSERT INTO Compilations (title, release_year) VALUES
('Best of 2010s', 2019),
('Rock Classics', 2018),
('Hip-Hop Hits', 2020),
('Pop Anthems', 2021),
('Chill Vibes', 2022);

INSERT INTO ArtistGenres (artist_id, genre_id)
SELECT a.artist_id, g.genre_id
FROM (VALUES
    ('The Beatles', 'Rock'),
    ('Taylor Swift', 'Pop'),
    ('Eminem', 'Hip-Hop'),
    ('Drake', 'Hip-Hop'),
    ('Drake', 'Pop'),
    ('Queen', 'Rock')
) AS data(artist_name, genre_name)
JOIN Artists a ON a.name = data.artist_name
JOIN Genres g ON g.name = data.genre_name;

INSERT INTO AlbumArtists (album_id, artist_id)
SELECT a.album_id, ar.artist_id
FROM (VALUES
    ('Abbey Road', 'The Beatles'),
    ('1989', 'Taylor Swift'),
    ('The Marshall Mathers LP', 'Eminem'),
    ('When We All Fall Asleep', 'Drake'),
    ('A Night at the Opera', 'Queen'),
    ('Scorpion', 'Drake'),
    ('Folklore', 'Taylor Swift')
) AS data(album_title, artist_name)
JOIN Albums a ON a.title = data.album_title
JOIN Artists ar ON ar.name = data.artist_name;

INSERT INTO CompilationTracks (compilation_id, track_id)
SELECT c.compilation_id, t.track_id
FROM (VALUES
    ('Best of 2010s', 'Bad Guy'),
    ('Best of 2010s', 'everything i wanted'),
    ('Best of 2010s', 'In My Feelings'),
    ('Rock Classics', 'Come Together'),
    ('Rock Classics', 'Bohemian Rhapsody'),
    ('Hip-Hop Hits', 'The Real Slim Shady'),
    ('Hip-Hop Hits', 'Gods Plan'),
    ('Pop Anthems', 'Shake It Off'),
    ('Pop Anthems', 'Blank Space'),
    ('Pop Anthems', 'In My Feelings'),
    ('Chill Vibes', 'everything i wanted'),
    ('Chill Vibes', 'Cardigan'),
    ('Chill Vibes', 'exile')
) AS data(compilation_title, track_title)
JOIN Compilations c ON c.title = data.compilation_title
JOIN Tracks t ON t.title = data.track_title;

-- SELECT запросы
-- 1.
SELECT title, duration
FROM tracks
ORDER BY duration DESC
LIMIT 1;

-- 2.
SELECT title
FROM tracks
WHERE duration >= 210;

-- 3.
SELECT title
FROM Compilations
WHERE release_year BETWEEN 2018 AND 2020;

-- 4.
SELECT name
FROM Artists
WHERE name NOT LIKE '% %';

-- 5.
SELECT title
FROM Tracks
WHERE title ~* '\y(my|мой)\y';

-- 6.
SELECT g.name as genre_name, count(ag.artist_id) as artist_count
FROM Genres g
LEFT JOIN ArtistGenres ag ON g.genre_id = ag.genre_id
GROUP BY g.name
ORDER BY artist_count DESC;

-- 7.
SELECT count(t.track_id) as track_count
FROM Tracks t
JOIN Albums a ON t.album_id = a.album_id
WHERE a.release_year BETWEEN 2019 AND 2020;

-- 8.
SELECT a.title as album_title, round(avg(t.duration), 2) as avg_duration_seconds
FROM albums a
JOIN Tracks t ON a.album_id = t.album_id 
GROUP BY a.title 
ORDER BY avg_duration_seconds DESC;

-- 9.
SELECT DISTINCT ar.name as artist_name
FROM Artists ar
WHERE ar.artist_id NOT IN(
    SELECT DISTINCT aa.artist_id
    FROM AlbumArtists aa
    JOIN Albums al ON aa.album_id = al.album_id
    WHERE al.release_year = 2020
);

-- 10.
SELECT DISTINCT c.title as compilation_title
FROM Compilations c
JOIN CompilationTracks ct ON c.compilation_id = ct.compilation_id 
JOIN Tracks t ON ct.track_id = t.track_id
JOIN Albums a ON t.album_id = a.album_id
JOIN AlbumArtists aa ON a.album_id = aa.album_id
JOIN Artists ar ON aa.artist_id = ar.artist_id
WHERE ar.name = 'Taylor Swift';
