\c hibiki

insert into users (email, nome, senha) values
    ('ana.souza@exemplo.com', 'Ana Souza', '$2b$12$hashficticio0000000000000000000000000000000000001'),
    ('bruno.lima@exemplo.com', 'Bruno Lima', '$2b$12$hashficticio0000000000000000000000000000000000002'),
    ('carla.mendes@exemplo.com', 'Carla Mendes', '$2b$12$hashficticio0000000000000000000000000000000000003'),
    ('diego.alves@exemplo.com', 'Diego Alves', '$2b$12$hashficticio0000000000000000000000000000000000004'),
    ('elisa.rocha@exemplo.com', 'Elisa Rocha', '$2b$12$hashficticio0000000000000000000000000000000000005'),
    ('fabio.nunes@exemplo.com', 'Fábio Nunes', '$2b$12$hashficticio0000000000000000000000000000000000006');

insert into artista (nome) values
    ('Aurora Boreal'),
    ('Os Andarilhos'),
    ('Luna Vega'),
    ('DJ Pulsar'),
    ('Trio Maré'),
    ('Caio Brasa'),
    ('Banda Nova Era');

insert into genero (nome) values
    ('Rock'),
    ('Pop'),
    ('MPB'),
    ('Eletrônica'),
    ('Samba'),
    ('Jazz'),
    ('Indie');

insert into album (id_artista, nome, cover) values
    (1, 'Céu de Neon', 'capas/ceu_de_neon.jpg'),
    (2, 'Estrada Aberta', 'capas/estrada_aberta.jpg'),
    (3, 'Lua Cheia', 'capas/lua_cheia.jpg'),
    (4, 'Frequência', 'capas/frequencia.jpg'),
    (5, 'Maré Alta', null),
    (6, 'Brasa Viva', 'capas/brasa_viva.jpg'),
    (1, 'Ondas de um Sentimento', 'capas/ondas_de_um_sentimento.jpg');

insert into musicas (nome, cover, duration, arquivo, data_criacao, id_artista_principal, id_album) values
    ('Luzes da Cidade', 'capas/ceu_de_neon.jpg', interval '3 minutes 45 seconds', 'audio/luzes_da_cidade.mp3', '2021-03-10', 1, 1),
    ('Neon Azul', 'capas/ceu_de_neon.jpg', interval '4 minutes 12 seconds', 'audio/neon_azul.mp3', '2021-03-10', 1, 1),
    ('Pé na Estrada', 'capas/estrada_aberta.jpg', interval '3 minutes 30 seconds', 'audio/pe_na_estrada.mp3', '2019-08-22', 2, 2),
    ('Poeira e Sol', 'capas/estrada_aberta.jpg', interval '5 minutes 1 second', 'audio/poeira_e_sol.mp3', '2019-08-22', 2, 2),
    ('Noite de Lua', 'capas/lua_cheia.jpg', interval '4 minutes 5 seconds', 'audio/noite_de_lua.mp3', '2022-11-05', 3, 3),
    ('Sereno', null, interval '3 minutes 18 seconds', 'audio/sereno.mp3', '2022-11-05', 3, 3),
    ('Pulso', 'capas/frequencia.jpg', interval '6 minutes 20 seconds', 'audio/pulso.mp3', '2023-06-30', 4, 4),
    ('Sinal Verde', 'capas/frequencia.jpg', interval '5 minutes 45 seconds', 'audio/sinal_verde.mp3', '2023-06-30', 4, 4),
    ('Onda Forte', null, interval '3 minutes 55 seconds', 'audio/onda_forte.mp3', '2020-01-17', 5, 5),
    ('Ponto do Porto', null, interval '4 minutes 40 seconds', 'audio/ponto_do_porto.mp3', '2020-01-17', 5, 5),
    ('Fogo Lento', 'capas/brasa_viva.jpg', interval '3 minutes 25 seconds', 'audio/fogo_lento.mp3', '2024-09-12', 6, 6),
    ('Ondas de um Sentimento', 'capas/ondas_de_um_sentimento.jpg', interval '2 minutes 58 seconds', 'audio/ondas_de_um_sentimento.mp3', '2025-02-14', 1, 7);

insert into playlists (id_user, nome, cover) values
    (1, 'Favoritas da Ana', 'capas/pl_favoritas.jpg'),
    (1, 'Treino', 'capas/pl_treino.jpg'),
    (2, 'Viagem', 'capas/pl_viagem.jpg'),
    (3, 'Relax', null),
    (4, 'Festa', 'capas/pl_festa.jpg'),
    (5, 'Para Ouvir Depois', null);

insert into musica_featured (id_artista_feat, id_musica) values
    (3, 1),
    (4, 2),
    (3, 7),
    (6, 9),
    (1, 11),
    (2, 12);

insert into musica_playlist (id_playlist, id_musica, data_adicao, posicao) values
    (1, 1, '2026-09-01 10:15:00', 1),
    (1, 5, '2026-09-01 10:16:30', 2),
    (1, 12, '2026-09-20 18:40:00', 3),
    (2, 7, '2026-09-05 07:00:00', 1),
    (2, 8, '2026-09-05 07:01:00', 2),
    (2, 9, '2026-10-02 06:50:00', 3),
    (3, 3, '2026-08-15 14:20:00', 1),
    (3, 4, '2026-08-15 14:21:00', 2),
    (3, 10, '2026-08-16 09:05:00', 3),
    (4, 6, '2026-10-10 22:30:00', 1),
    (4, 5, '2026-10-10 22:31:00', 2),
    (5, 7, '2026-10-25 20:00:00', 1),
    (5, 11, '2026-10-25 20:02:00', 2),
    (5, 2, '2026-10-26 21:15:00', 3);

insert into musica_genero (id_genero, id_musica) values
    (2, 1),
    (2, 2), (4, 2),
    (1, 3),
    (1, 4),
    (3, 5),
    (3, 6), (6, 6),
    (4, 7),
    (4, 8),
    (5, 9),
    (5, 10),
    (1, 11),
    (2, 12);

insert into album_genero (id_genero, id_album) values
    (2, 1),
    (1, 2),
    (3, 3),
    (4, 4),
    (5, 5),
    (1, 6),
    (2, 7);

insert into artista_genero (id_genero, id_artista) values
    (2, 1), (4, 1),
    (1, 2),
    (3, 3), (6, 3),
    (4, 4),
    (5, 5),
    (1, 6),
    (1, 7);

insert into reproducao (id_user, id_musica, data_hora) values
    (1, 1, '2026-10-01 08:10:00'),
    (1, 1, '2026-10-03 19:22:00'),
    (1, 1, '2026-10-15 21:05:00'),
    (1, 5, '2026-10-02 08:30:00'),
    (1, 5, '2026-10-20 22:00:00'),
    (1, 7, '2026-10-05 06:45:00'),
    (1, 2, '2026-11-02 12:10:00'),
    (2, 3, '2026-10-04 15:00:00'),
    (2, 3, '2026-10-11 15:30:00'),
    (2, 4, '2026-10-11 15:34:00'),
    (2, 10, '2026-10-18 10:00:00'),
    (2, 1, '2026-11-05 09:40:00'),
    (2, 9, '2026-11-06 17:25:00'),
    (3, 6, '2026-10-07 23:10:00'),
    (3, 6, '2026-10-08 23:15:00'),
    (3, 5, '2026-10-08 23:20:00'),
    (3, 1, '2026-10-21 13:00:00'),
    (3, 11, '2026-11-10 20:45:00'),
    (4, 7, '2026-10-25 20:05:00'),
    (4, 7, '2026-10-31 22:40:00'),
    (4, 8, '2026-10-31 22:47:00'),
    (4, 11, '2026-11-01 01:10:00'),
    (4, 2, '2026-11-08 19:30:00'),
    (4, 1, '2026-11-12 18:00:00'),
    (5, 9, '2026-10-09 11:00:00'),
    (5, 10, '2026-10-09 11:05:00'),
    (5, 4, '2026-10-22 16:20:00'),
    (5, 1, '2026-11-03 07:55:00'),
    (5, 7, '2026-11-14 21:30:00'),
    (5, 6, '2026-11-18 10:10:00');
