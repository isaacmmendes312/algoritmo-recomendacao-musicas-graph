// Consultas de negocio. Rode uma de cada vez no Neo4j Browser.
// Convencao do projeto: nota 4 ou 5 significa que o usuario gostou.

// 0) Esquema do grafo, para o print 01-schema.png
CALL db.schema.visualization();

// 1) Recomendacao para a Ana.
// Caminho: Ana gostou de uma musica, outro usuario tambem gostou,
// esse usuario gostou de outra musica que a Ana ainda nao ouviu.
// Pontuacao: soma das notas dos usuarios parecidos para a candidata.
MATCH (ana:User {nome: 'Ana'})-[o1:LISTENED_TO]->(comum:Music)<-[o2:LISTENED_TO]-(parecido:User)
WHERE o1.rating >= 4 AND o2.rating >= 4 AND parecido <> ana
MATCH (parecido)-[o3:LISTENED_TO]->(recomendada:Music)
WHERE o3.rating >= 4
  AND NOT (ana)-[:LISTENED_TO]->(recomendada)
MATCH (recomendada)-[:BY_ARTIST]->(artista:Artist)
MATCH (recomendada)-[:IN_GENRE]->(genero:Genre)
RETURN recomendada.title AS musica,
       artista.name AS artista,
       genero.name AS genero,
       sum(o3.rating) AS pontuacao,
       collect(DISTINCT parecido.name) AS recomendado_por
ORDER BY pontuacao DESC, musica
LIMIT 5;

// 1b) A mesma recomendacao em grafo, para o print 02-recomendacao.png.
// Retorna os caminhos, entao o Browser desenha a rede da recomendacao.
MATCH caminho = (ana:User {nome: 'Ana'})-[o1:LISTENED_TO]->(comum:Music)<-[o2:LISTENED_TO]-(parecido:User)-[o3:LISTENED_TO]->(recomendada:Music)
WHERE o1.rating >= 4 AND o2.rating >= 4 AND o3.rating >= 4
  AND parecido <> ana
  AND NOT (ana)-[:LISTENED_TO]->(recomendada)
RETURN caminho
LIMIT 25;

// 2) Users parecidos com a Ana: quantas musicas gostadas compartilham.
MATCH (ana:User {nome: 'Ana'})-[o1:LISTENED_TO]->(m:Music)<-[o2:LISTENED_TO]-(outro:User)
WHERE o1.rating >= 4 AND o2.rating >= 4 AND outro <> ana
RETURN outro.name AS usuario,
       count(DISTINCT m) AS musicas_em_comum,
       collect(DISTINCT m.title) AS quais
ORDER BY musicas_em_comum DESC, usuario;

// 3) Afinidade da Ana por genero: media das notas e total de escutas.
MATCH (ana:User {nome: 'Ana'})-[o:LISTENED_TO]->(m:Music)-[:IN_GENRE]->(g:Genre)
RETURN g.name AS genero,
       count(m) AS musicas_ouvidas,
       round(avg(o.rating), 2) AS nota_media,
       sum(o.plays) AS total_de_vezes
ORDER BY nota_media DESC, total_de_vezes DESC;

// 4) Descoberta por artista: artistas dos generos de que a Ana gosta,
// que ela ainda nao ouviu.
MATCH (ana:User {nome: 'Ana'})-[o:LISTENED_TO]->(:Music)-[:IN_GENRE]->(g:Genre)
WHERE o.rating >= 4
WITH ana, collect(DISTINCT g) AS generos_favoritos
UNWIND generos_favoritos AS genero
MATCH (candidata:Music)-[:IN_GENRE]->(genero)
MATCH (candidata)-[:BY_ARTIST]->(artista:Artist)
WHERE NOT (ana)-[:LISTENED_TO]->(candidata)
RETURN genero.name AS genero,
       artista.name AS artista_para_descobrir,
       collect(DISTINCT candidata.title) AS musicas
ORDER BY genero, artista_para_descobrir;

// 5) Musics mais bem avaliadas no geral.
MATCH (u:User)-[o:LISTENED_TO]->(m:Music)-[:BY_ARTIST]->(a:Artist)
WHERE o.rating >= 4
RETURN m.title AS musica,
       a.name AS artista,
       count(u) AS pessoas_que_gostaram,
       round(avg(o.rating), 2) AS nota_media
ORDER BY pessoas_que_gostaram DESC, nota_media DESC, musica
LIMIT 5;
