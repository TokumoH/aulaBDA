-- ATENÇÃO: script DESTRUTIVO e opcional. Exclui todas as tabelas do banco hibiki. Executar somente no ambiente de testes.

\c hibiki

drop table reproducao;

drop table musica_playlist;

drop table musica_featured;

drop table musica_genero;

drop table album_genero;

drop table artista_genero;

drop table playlists;

drop table musicas;

drop table album;

drop table users;

drop table artista;

drop table genero;
