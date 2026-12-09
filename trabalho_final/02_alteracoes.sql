\c hibiki

drop table musica_album;

alter table musicas add column data_criacao date;
alter table musicas alter column data_criacao set not null,
    add column id_artista_principal int,
    alter column id_artista_principal set not null,
    add constraint fk_musicas_id_artista_principal foreign key (id_artista_principal) references artista (id) on delete restrict,
    alter column data_criacao set default current_date,
    drop column descricao,
    add column id_album int,
    alter column id_album set not null,
    add constraint fk_musicas_id_album foreign key (id_album) references album (id) on delete restrict;

alter table reproducao alter column data_hora type timestamp;
