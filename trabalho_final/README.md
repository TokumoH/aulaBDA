# Resumo
Hibiki, banco de dados de um serviço de streaming de músicas implementado no PostgreSQL 18.6. O trabalho parte dos requisitos textuais e das regras de negócio, passa pelo Diagrama Entidade-Relacionamento (DER) e pelo modelo físico e chega aos scripts DDL, DML e DQL. O esquema final tem 12 tabelas, 7 de entidades e 5 associativas, com chaves primárias, chaves estrangeiras com regras de exclusão justificadas, restrições NOT NULL, UNIQUE e CHECK. A carga de dados fictícios permite responder às seis perguntas levantadas nos requisitos por meio de 12 consultas, e os testes de integridade mostram o banco rejeitando operações que violam as regras declaradas.

# Restrição de Dados
	• Obrigatórios: o nome de todos os elementos; e-mail e senha do usuário; duração, caminho do arquivo, data de lançamento, artista principal e álbum da música; data e hora da reprodução; data de adição e posição da música na playlist; o dono da playlist, o artista do álbum e o usuário e a música da reprodução. A capa é opcional, e a data de lançamento assume a data do cadastro quando não é informada.
	• Únicos: o identificador de cada elemento; o e-mail do usuário; o nome do gênero; o caminho do arquivo da música; o par playlist–música; a posição dentro de cada playlist.
	• Valores permitidos: duração maior que 10 segundos; posição maior que zero; data e hora da reprodução não posterior ao momento do registro; e-mail em formato válido.

# Regras de negócio
	• RN01 – Cada usuário tem um e-mail único, e a senha é armazenada apenas como hash.
	• RN02 – Toda playlist pertence a exatamente um usuário; um usuário pode ter várias playlists.
	• RN03 – Uma playlist pode estar vazia, e a mesma música não pode aparecer duas vezes na mesma playlist.
	• RN04 – Todo álbum pertence a exatamente um artista.
	• RN05 – Todo álbum tem ao menos uma música, e cada música pertence a exatamente um álbum. Singles são cadastrados como álbum de uma faixa.
	• RN06 – Toda música tem exatamente um artista principal, pode ter participações de outros artistas e tem ao menos um gênero.
	• RN07 – Cada vez que um usuário ouve uma música, registra-se uma nova reprodução com data e hora.
	• RN08 – Rankings e número de ouvintes são calculados a partir das reproduções, nunca armazenados.
	• RN09 – Excluir um usuário exclui suas playlists e reproduções; as músicas do catálogo permanecem.
	• RN10 – Não podem ser excluídos: um artista com álbuns ou com músicas como artista principal, um álbum com músicas e um gênero ligado a alguma música, álbum ou artista.
