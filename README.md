# Algoritmo de Recomendação de Músicas com Base em Grafos

Projeto do bootcamp Neo4j Certification da DIO: modelar usuários, músicas,
artistas e gêneros como um grafo, desenhado no Arrows.app, e usar as
conexões entre eles para recomendar músicas.

## O problema

Num serviço de música, a pergunta central é: dada uma pessoa, o que ela
provavelmente vai gostar de ouvir em seguida? A resposta costuma estar nas
conexões. Se outras pessoas gostaram das mesmas músicas que você, as
músicas de que elas gostaram e você ainda não ouviu são boas candidatas.

## Por que grafo

A recomendação aqui é um caminho no grafo:

```text
(User)-[:LISTENED_TO]->(Music)<-[:LISTENED_TO]-(outro User)-[:LISTENED_TO]->(Music recomendada)
```

Num banco relacional isso viraria vários JOINs sobre a mesma tabela de
escutas. No grafo, a consulta segue as relações diretamente, e o modelo
ainda guarda artista e gênero para perguntas de descoberta.

## Modelo do grafo

![Modelo do grafo](imagens/modelo-arrows.png)

- `(:User {id, name})`
- `(:Music {id, title})`
- `(:Artist {id, name})`
- `(:Genre {id, name})`
- `(:User)-[:LISTENED_TO {rating, plays}]->(:Music)`
- `(:Music)-[:BY_ARTIST]->(:Artist)`
- `(:Music)-[:IN_GENRE]->(:Genre)`

Uma música conta como "gostada" quando a nota da escuta é 4 ou 5. Notas
menores registram que a pessoa ouviu, mas não entra como gosto nem volta
como recomendação.

Detalhes em [docs/modelo.md](docs/modelo.md).

## Dados

Dados de exemplo, criados para este projeto, em `data/`:

- `usuarios.csv`: 8 usuários
- `musicas.csv`: 15 músicas, com artista e gênero
- `escutas.csv`: quem ouviu o quê, com nota de 1 a 5 e número de vezes

## Como reproduzir a modelagem

O desenho principal é feito no Arrows.app, seguindo
[docs/arrows-passo-a-passo.md](docs/arrows-passo-a-passo.md): 4 nós
(User, Music, Artist, Genre) e 3 relações (LISTENED_TO, BY_ARTIST,
IN_GENRE), exportado como imagem para `imagens/`.

Os scripts em `cypher/` são um extra opcional para quem quiser executar o
modelo num Neo4j de verdade: restrições, carga dos dados de exemplo e as
consultas de negócio comentadas. Eles não são necessários para entregar a
modelagem.

## Perguntas que o grafo responde

1. **Recomendação para um usuário**: músicas de que usuários parecidos
   gostaram e ele ainda não ouviu, ordenadas por pontuação.
2. **Usuários parecidos**: quem compartilha mais músicas gostadas com ele.
3. **Afinidade por gênero**: de quais gêneros ele mais gosta.
4. **Descoberta por artista**: outros artistas do gênero favorito dele.
5. **Mais bem avaliadas**: músicas com mais notas altas no geral.

## Exemplo completo

![Exemplo completo da recomendação](imagens/exemplo-recomendacao.png)

Ana, Bruno e Gabi ouvem músicas com notas registradas na relação
`LISTENED_TO`. Bruno e Gabi são parecidos com a Ana porque gostaram de
músicas em comum com ela. Sinal Verde foi avaliada com nota 5 pelos dois
e a Ana ainda não ouviu, somando 10 pontos e ficando como a primeira
recomendação. Céu de Papel vem depois, com 5 pontos da Gabi.

## Dificuldades e soluções

- O esquema inicial, só com os quatro tipos de nó e as três relações,
  não mostrava o algoritmo funcionando. A solução foi montar um segundo
  desenho com pessoas e músicas de exemplo, cada nó com `id` e
  propriedades, e a nota de cada escuta na relação `LISTENED_TO`.
- A direção das setas importa: quem ouve é o usuário, então a relação
  sai de `User` para `Music`. Artista e gênero são nós próprios, e não
  propriedades da música, para permitir perguntas de descoberta por
  artista e por gênero.
- Os rótulos do desenho ficaram em inglês, como no Arrows.app, e o
  README e os scripts Cypher foram alinhados para os mesmos nomes.

## Base de dados e técnica escolhida

Os dados deste projeto são simulados, criados para o exemplo, como a
própria aula do projeto permite. Uma base real, como os datasets de
música do Kaggle com dados do Last.fm e do Spotify, poderia alimentar o
mesmo modelo depois, complementando os usuários.

A técnica usada é a de consultas Cypher por similaridade entre usuários:
quem gostou das mesmas músicas recomenda o que o outro ainda não ouviu.
Outras técnicas apresentadas na aula ficam como próximos passos possíveis
para evoluir o projeto: PageRank com Graph Data Science para ranquear as
músicas mais ouvidas, detecção de comunidades de ouvintes e caminho mais
curto entre pessoas e artistas.

## Tecnologias

Arrows.app para a modelagem, GitHub para o repositório. Cypher e Neo4j
entram como extra opcional nos scripts. Exemplos oficiais citados pela
DIO em https://github.com/neo4j-graph-examples.
