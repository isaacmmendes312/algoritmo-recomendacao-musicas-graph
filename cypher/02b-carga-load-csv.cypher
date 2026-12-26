// Versao da carga com LOAD CSV, como a DIO sugere de exemplo.
// Troque a URL base pela URL raw do seu repositorio no GitHub
// ou coloque os arquivos de data/ na pasta import do Neo4j
// e use file:///usuarios.csv, file:///musicas.csv e file:///escutas.csv.

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/isaacmmendes312/criando-um-algoritmo-de-recomendacao-de-musicas-com-base-em-grafos/main/data/usuarios.csv' AS linha
MERGE (u:User {id: linha.id})
SET u.name = linha.name;

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/isaacmmendes312/criando-um-algoritmo-de-recomendacao-de-musicas-com-base-em-grafos/main/data/musicas.csv' AS linha
MERGE (m:Music {id: linha.id})
SET m.title = linha.title
MERGE (a:Artist {nome: linha.artista})
MERGE (g:Genre {nome: linha.genero})
MERGE (m)-[:BY_ARTIST]->(a)
MERGE (m)-[:IN_GENRE]->(g);

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/isaacmmendes312/criando-um-algoritmo-de-recomendacao-de-musicas-com-base-em-grafos/main/data/escutas.csv' AS linha
MATCH (u:User {id: linha.usuario_id})
MATCH (m:Music {id: linha.musica_id})
MERGE (u)-[o:LISTENED_TO]->(m)
SET o.rating = toInteger(linha.rating), o.plays = toInteger(linha.plays);
