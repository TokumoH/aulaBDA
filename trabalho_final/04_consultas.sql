\c hibiki

-- Q01 - Quais músicas têm mais de 4 minutos e foram lançadas a partir de 2021?
select nome, duration, data_criacao from musicas where duration > interval '4 minutes' and data_criacao >= '2021-01-01';

-- Q02 - Quais músicas têm "lua" ou "neon" no nome?
select nome from musicas where nome ilike '%lua%' or nome ilike '%neon%';

-- Q03 - Quais músicas estão sem capa?
select nome, cover from musicas where cover is null;

-- Q04 - Quais reproduções os usuários 1 e 2 fizeram em outubro de 2026?
select * from reproducao where id_user in (1, 2) and data_hora between '2026-10-01 00:00:00' and '2026-10-31 23:59:59';

-- Q05 - Quais são as 10 músicas mais reproduzidas entre outubro e novembro de 2026?
select m.nome, count(*) as reproducoes from (reproducao as r join musicas as m on r.id_musica = m.id)
where r.data_hora between '2026-10-01 00:00:00' and '2026-11-30 23:59:59'
group by m.nome order by reproducoes desc, m.nome asc limit 10;

-- Q06 - Quais músicas compõem a playlist "Favoritas da Ana", em ordem, com o artista principal e a duração total da playlist?
select mp.posicao, m.nome as musica, a.nome as artista, m.duration,
(select sum(m2.duration) from (musica_playlist as mp2 join musicas as m2 on mp2.id_musica = m2.id) where mp2.id_playlist = p.id) as duracao_total
from musica_playlist as mp join playlists as p on mp.id_playlist = p.id
join musicas as m on mp.id_musica = m.id
join artista as a on m.id_artista_principal = a.id
where p.nome = 'Favoritas da Ana' order by mp.posicao asc;

-- Q07 - Quais são os álbuns e o artista de cada um?
select al.nome as album, ar.nome as artista from (album as al join artista as ar on al.id_artista = ar.id) order by ar.nome asc, al.nome asc;

-- Q08 - Quais são as playlists de cada usuário, incluindo usuários sem nenhuma playlist?
select u.nome as usuario, p.nome as playlist from (users as u left join playlists as p on p.id_user = u.id) order by u.nome asc;

-- Q09 - Quantas músicas e qual a duração total de cada álbum?
select al.nome as album, count(m.id) as quantidade_musicas, sum(m.duration) as duracao_total
from (album as al join musicas as m on m.id_album = al.id) group by al.nome order by al.nome asc;

-- Q10 - Quais artistas têm mais ouvintes distintos?
select a.nome, count(distinct r.id_user) as ouvintes from reproducao as r
join musicas as m on r.id_musica = m.id
join artista as a on m.id_artista_principal = a.id
group by a.nome order by ouvintes desc, a.nome asc;

-- Q11 - Quais músicas a usuária Ana Souza ouviu mais de uma vez?
select m.nome, count(*) as reproducoes from reproducao as r
join musicas as m on r.id_musica = m.id
join users as u on r.id_user = u.id
where u.nome = 'Ana Souza'
group by m.nome having count(*) > 1 order by reproducoes desc;

-- Q12 - Qual é o gênero mais ouvido por cada usuário?
select u.nome as usuario, g.nome as genero, count(*) as reproducoes from reproducao as r
join users as u on r.id_user = u.id
join musica_genero as mg on r.id_musica = mg.id_musica
join genero as g on mg.id_genero = g.id
group by u.id, u.nome, g.nome
having count(*) = (select max(t.total) from (select count(*) as total from (reproducao as r2 join musica_genero as mg2 on r2.id_musica = mg2.id_musica)
where r2.id_user = u.id group by mg2.id_genero) as t)
order by u.nome asc, g.nome asc;
