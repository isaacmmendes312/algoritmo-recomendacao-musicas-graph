# Modelo do grafo

## Nós

| Rótulo | Propriedades | Significado |
|---|---|---|
| `User` | `id`, `nome` | Pessoa que ouve músicas |
| `Music` | `id`, `titulo` | Faixa do catálogo |
| `Artist` | `nome` | Quem gravou a música |
| `Genre` | `nome` | Estilo da música |

## Relações

| Relação | De | Para | Propriedades |
|---|---|---|---|
| `LISTENED_TO` | `User` | `Music` | `nota` (1 a 5), `vezes` |
| `BY_ARTIST` | `Music` | `Artist` | nenhuma |
| `IN_GENRE` | `Music` | `Genre` | nenhuma |

## Decisões de modelagem

- Artist e gênero são nós, não propriedades da música, porque as
  perguntas de descoberta passam por eles: "outros artistas do meu gênero
  favorito" é um caminho de dois saltos no grafo.
- A nota fica na relação `LISTENED_TO`, porque ela é da escuta, não da música
  nem do usuário. A mesma música recebe notas diferentes de pessoas
  diferentes.
- "Gostou" não é uma relação separada. É a leitura da nota: 4 ou 5 conta
  como gosto nas consultas. Assim uma escuta com nota 3 continua
  registrada, e a música não volta como recomendação para quem já ouviu.

## A regra da recomendação

Para um usuário alvo:

1. Achar os usuários que gostaram de pelo menos uma música em comum com
   ele. São os usuários parecidos.
2. Coletar as músicas de que esses usuários gostaram e que o alvo ainda
   não ouviu.
3. Pontuar cada candidata somando as notas que os usuários parecidos
   deram a ela.
4. Ordenar da maior pontuação para a menor.

Exemplo com os dados do projeto: a Ana gostou de Aurora em Neon, Estrada
de Vidro e Café da Manhã. Bruno, Carla e Gabi compartilham gostos com ela.
Sinal Verde aparece com nota 5 do Bruno e 5 da Gabi, pontuação 10, e por
isso tende a ser a primeira recomendação.
