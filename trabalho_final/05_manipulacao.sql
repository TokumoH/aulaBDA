\c hibiki

select * from genero where id = 5;
update genero set nome = 'Euro Beat' where id = 5;
select * from genero where id = 5;

select id, nome, cover from musicas where cover is null;
update musicas set cover ='capas/padrao.jpeg' where cover is null;
select id, nome, cover from musicas where cover = 'capas/padrao.jpeg';

select id, nome, duration from musicas where id_album = 2;
update musicas set duration = duration + interval '10 seconds' where id_album = 2;
select id, nome, duration from musicas where id_album = 2;

select * from genero where nome = 'Indie';
delete from genero where nome = 'Indie';
select * from genero where nome = 'Indie';

select * from reproducao where data_hora >= (current_timestamp - interval '2 months');
delete from reproducao where data_hora >= (current_timestamp - interval '2 months');
select * from reproducao where data_hora >= (current_timestamp - interval '2 months');

select * from users where id = 4;
select * from playlists where id_user = 4;
select * from musica_playlist where id_playlist = 5;
select * from reproducao where id_user = 4;
delete from users where id = 4;
select * from users where id = 4;
select * from playlists where id_user = 4;
select * from musica_playlist where id_playlist = 5;
select * from reproducao where id_user = 4;
