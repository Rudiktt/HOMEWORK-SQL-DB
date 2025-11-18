select title, duration
from tracks
order by duration desc
limit 1;

select title
from tracks
where duration >= 210;

select title
from Compilations
where release_year between 2018 and 2020;

select name
from Artists
where name not like '% %';

select title
from Tracks
where lower(title) like '%мой%' or lower(title) like '%my%';

select g.name as genre_name, count(ag.artist_id) as artist_count
from Genres g
left join  ArtistGenres ag on g.genre_id  = ag.genre_id
group by g.name
order by artist_count desc;

select count(t.track_id) as track_count
from Tracks t
join Albums a on t.album_id = t.album_id
where a.release_year between 2019 and 2020;

select a.title as album_title, round(avg(t.duration), 2) as avg_duration_seconds
from albums a
join Tracks t on a.album_id = t.album_id 
group by a.title 
order by avg_duration_seconds desc;
--4
select distinct ar.name as artist_name
from Artists ar
where ar.artist_id not in(
	select distinct aa.artist_id
	from AlbumArtists aa
	join Albums al on aa.album_id = al.album_id
	where al.release_year = 2020
);
--5
select distinct c.title as compilation_title
from Compilations c
join CompilationTracks ct on c.compilation_id = ct.compilation_id 
join Tracks t on ct.track_id = t.track_id
join Albums a on t.album_id = a.album_id
join AlbumArtists aa on a.album_id = aa.album_id
join Artists ar on aa.artist_id = ar.artist_id
where ar.name = 'Taylor Swift';
