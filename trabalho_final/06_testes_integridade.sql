\c hibiki

-- T01 - uq_users_email: inserir usuário com e-mail já cadastrado deve ser rejeitado
insert into users (email, nome, senha) values ('ana.souza@exemplo.com', 'Ana Cópia', '$2b$12$hashficticio0000000000000000000000000000000000007');

-- T02 - fk_playlists_id_user: inserir playlist de usuário inexistente deve ser rejeitado
insert into playlists (id_user, nome) values (99, 'Sem Dono');

-- T03 - not null em musicas.nome: inserir música sem nome deve ser rejeitado
insert into musicas (duration, arquivo, id_artista_principal, id_album) values (interval '3 minutes', 'audio/sem_nome.mp3', 1, 1);

-- T04 - ck_musicas_duration: inserir música com 5 segundos deve ser rejeitado
insert into musicas (nome, duration, arquivo, id_artista_principal, id_album) values ('Vinheta', interval '5 seconds', 'audio/vinheta.mp3', 1, 1);

-- T05 - fk_musica_genero_id_genero (on delete restrict): excluir gênero usado por músicas deve ser rejeitado
delete from genero where nome = 'Rock';
