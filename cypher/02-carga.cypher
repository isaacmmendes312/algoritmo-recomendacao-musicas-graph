// Carga dos dados de exemplo com valores embutidos.
// Funciona colando no Neo4j Browser, sem pasta de importacao.
// Os mesmos dados estao em data/*.csv. Versao com LOAD CSV em 02b.

// Users
UNWIND [
  {id: 'u1', nome: 'Ana'},
  {id: 'u2', nome: 'Bruno'},
  {id: 'u3', nome: 'Carla'},
  {id: 'u4', nome: 'Diego'},
  {id: 'u5', nome: 'Elisa'},
  {id: 'u6', nome: 'Felipe'},
  {id: 'u7', nome: 'Gabi'},
  {id: 'u8', nome: 'Hugo'}
] AS linha
MERGE (u:User {id: linha.id})
SET u.name = linha.name;

// Musics, artistas e generos
UNWIND [
  {id: 'm1', titulo: 'Aurora em Neon', artista: 'Banda Horizonte', genero: 'Pop'},
  {id: 'm2', titulo: 'Estrada de Vidro', artista: 'Os Viajantes', genero: 'Rock'},
  {id: 'm3', titulo: 'Café da Manhã', artista: 'Marina Sol', genero: 'MPB'},
  {id: 'm4', titulo: 'Noite Elétrica', artista: 'Prisma', genero: 'Eletrônica'},
  {id: 'm5', titulo: 'Maré Alta', artista: 'Marina Sol', genero: 'MPB'},
  {id: 'm6', titulo: 'Sinal Verde', artista: 'Banda Horizonte', genero: 'Pop'},
  {id: 'm7', titulo: 'Poeira e Sol', artista: 'Trio Sertão', genero: 'Folk'},
  {id: 'm8', titulo: 'Blue Note Café', artista: 'Quarteto Lume', genero: 'Jazz'},
  {id: 'm9', titulo: 'Circuito', artista: 'Prisma', genero: 'Eletrônica'},
  {id: 'm10', titulo: 'Rio Abaixo', artista: 'Trio Sertão', genero: 'Folk'},
  {id: 'm11', titulo: 'Céu de Papel', artista: 'Lina Prado', genero: 'Pop'},
  {id: 'm12', titulo: 'Improviso em Ré', artista: 'Quarteto Lume', genero: 'Jazz'},
  {id: 'm13', titulo: 'Vento Sul', artista: 'Os Viajantes', genero: 'Rock'},
  {id: 'm14', titulo: 'Jardim Secreto', artista: 'Lina Prado', genero: 'MPB'},
  {id: 'm15', titulo: 'Frequência', artista: 'Prisma', genero: 'Eletrônica'}
] AS linha
MERGE (m:Music {id: linha.id})
SET m.title = linha.title
MERGE (a:Artist {nome: linha.artista})
MERGE (g:Genre {nome: linha.genero})
MERGE (m)-[:BY_ARTIST]->(a)
MERGE (m)-[:IN_GENRE]->(g);

// Escutas: nota de 1 a 5 e numero de vezes ouvida.
// Nota 4 ou 5 conta como "gostou" nas consultas de recomendacao.
UNWIND [
  {usuario: 'u1', musica: 'm1', nota: 5, vezes: 12},
  {usuario: 'u1', musica: 'm2', nota: 5, vezes: 9},
  {usuario: 'u1', musica: 'm3', nota: 4, vezes: 6},
  {usuario: 'u1', musica: 'm8', nota: 3, vezes: 1},
  {usuario: 'u2', musica: 'm1', nota: 5, vezes: 10},
  {usuario: 'u2', musica: 'm2', nota: 4, vezes: 5},
  {usuario: 'u2', musica: 'm4', nota: 5, vezes: 14},
  {usuario: 'u2', musica: 'm6', nota: 5, vezes: 11},
  {usuario: 'u2', musica: 'm13', nota: 4, vezes: 4},
  {usuario: 'u3', musica: 'm1', nota: 4, vezes: 7},
  {usuario: 'u3', musica: 'm3', nota: 5, vezes: 13},
  {usuario: 'u3', musica: 'm5', nota: 5, vezes: 10},
  {usuario: 'u3', musica: 'm14', nota: 4, vezes: 6},
  {usuario: 'u4', musica: 'm2', nota: 5, vezes: 12},
  {usuario: 'u4', musica: 'm7', nota: 5, vezes: 9},
  {usuario: 'u4', musica: 'm10', nota: 4, vezes: 5},
  {usuario: 'u4', musica: 'm13', nota: 5, vezes: 8},
  {usuario: 'u5', musica: 'm3', nota: 5, vezes: 11},
  {usuario: 'u5', musica: 'm5', nota: 4, vezes: 6},
  {usuario: 'u5', musica: 'm8', nota: 5, vezes: 12},
  {usuario: 'u5', musica: 'm12', nota: 5, vezes: 9},
  {usuario: 'u6', musica: 'm4', nota: 5, vezes: 15},
  {usuario: 'u6', musica: 'm9', nota: 5, vezes: 10},
  {usuario: 'u6', musica: 'm15', nota: 4, vezes: 7},
  {usuario: 'u6', musica: 'm1', nota: 3, vezes: 2},
  {usuario: 'u7', musica: 'm6', nota: 5, vezes: 12},
  {usuario: 'u7', musica: 'm11', nota: 5, vezes: 9},
  {usuario: 'u7', musica: 'm14', nota: 5, vezes: 11},
  {usuario: 'u7', musica: 'm3', nota: 4, vezes: 5},
  {usuario: 'u8', musica: 'm7', nota: 4, vezes: 6},
  {usuario: 'u8', musica: 'm8', nota: 5, vezes: 13},
  {usuario: 'u8', musica: 'm12', nota: 4, vezes: 7},
  {usuario: 'u8', musica: 'm10', nota: 5, vezes: 10}
] AS linha
MATCH (u:User {id: linha.usuario})
MATCH (m:Music {id: linha.musica})
MERGE (u)-[o:LISTENED_TO]->(m)
SET o.rating = linha.rating, o.plays = linha.plays;
