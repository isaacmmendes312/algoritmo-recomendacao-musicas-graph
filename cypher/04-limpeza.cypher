// Apaga somente os nos deste projeto, para recomecar a carga do zero.
// Nao rode em um banco com dados que voce queira manter.
MATCH (n)
WHERE n:User OR n:Music OR n:Artist OR n:Genre
DETACH DELETE n;
