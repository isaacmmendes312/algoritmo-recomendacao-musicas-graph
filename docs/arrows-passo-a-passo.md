# Modelagem no Arrows.app, passo a passo

O projeto é de modelagem. O desenho principal é o esquema do grafo no
Arrows.app, exportado como imagem para o repositório. Rodar no Neo4j é
opcional, só para quem quiser ir além do pedido.

## Desenho 1: esquema do grafo

Criar 4 nós:

1. `User`, propriedades `id` e `nome`
2. `Music`, propriedades `id` e `titulo`
3. `Artist`, propriedade `nome`
4. `Genre`, propriedade `nome`

Criar 3 relações, respeitando a direção da seta:

1. `User` -> `Music`, relação `LISTENED_TO`, propriedades `nota` e `vezes`
2. `Music` -> `Artist`, relação `BY_ARTIST`
3. `Music` -> `Genre`, relação `IN_GENRE`

Exportar como PNG ou SVG e salvar em `imagens/modelo-arrows.png`
(ou `.svg`). Esse é o print principal do projeto.

## Desenho 2, opcional: exemplo da recomendação

Um segundo desenho pequeno mostrando a ideia funcionando com nomes:

- Ana ouviu Aurora em Neon, nota 5
- Bruno ouviu Aurora em Neon, nota 5
- Bruno ouviu Sinal Verde, nota 5
- Gabi ouviu Sinal Verde, nota 5
- Ana ainda não ouviu Sinal Verde, então ela é a recomendação

Salvar em `imagens/exemplo-recomendacao.png`. Esse desenho prova que a
regra foi entendida, sem precisar executar banco nenhum.

## Conferência antes de exportar

- [ ] Os 4 nós têm os rótulos certos, sem acento: User, Music,
      Artist, Genre.
- [ ] As setas apontam na direção certa, principalmente `LISTENED_TO`, do
      usuário para a música.
- [ ] A relação `LISTENED_TO` mostra as propriedades `nota` e `vezes`.
- [ ] A imagem exportada está legível, sem texto cortado.
