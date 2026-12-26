// Restricoes de unicidade: evitam nos duplicados ao rodar a carga mais de uma vez.
CREATE CONSTRAINT usuario_id IF NOT EXISTS
FOR (u:User) REQUIRE u.id IS UNIQUE;

CREATE CONSTRAINT musica_id IF NOT EXISTS
FOR (m:Music) REQUIRE m.id IS UNIQUE;

CREATE CONSTRAINT artista_nome IF NOT EXISTS
FOR (a:Artist) REQUIRE a.name IS UNIQUE;

CREATE CONSTRAINT genero_nome IF NOT EXISTS
FOR (g:Genre) REQUIRE g.name IS UNIQUE;
