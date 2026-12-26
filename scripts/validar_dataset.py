"""Valida o dataset e simula a regra de recomendacao sem o Neo4j.

Serve para conferir se os CSV estao consistentes e se a recomendacao
para a Ana sai como o esperado antes de rodar o Cypher.
"""

import csv
from collections import defaultdict
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent


def ler(nome):
    with open(RAIZ / "data" / nome, newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))


usuarios = {u["id"]: u["nome"] for u in ler("usuarios.csv")}
musicas = {m["id"]: m for m in ler("musicas.csv")}
escutas = ler("escutas.csv")

for e in escutas:
    assert e["usuario_id"] in usuarios, e
    assert e["musica_id"] in musicas, e
    assert 1 <= int(e["nota"]) <= 5, e

ouvidas = defaultdict(set)
gostadas = defaultdict(set)
nota = {}
for e in escutas:
    ouvidas[e["usuario_id"]].add(e["musica_id"])
    nota[(e["usuario_id"], e["musica_id"])] = int(e["nota"])
    if int(e["nota"]) >= 4:
        gostadas[e["usuario_id"]].add(e["musica_id"])


def recomendar(alvo):
    parecidos = [
        u for u in usuarios
        if u != alvo and gostadas[u] & gostadas[alvo]
    ]
    pontuacao = defaultdict(int)
    por_quem = defaultdict(set)
    for u in parecidos:
        for m in gostadas[u]:
            if m not in ouvidas[alvo]:
                pontuacao[m] += nota[(u, m)]
                por_quem[m].add(usuarios[u])
    return sorted(
        pontuacao.items(),
        key=lambda item: (-item[1], musicas[item[0]]["titulo"]),
    ), por_quem


ranking, por_quem = recomendar("u1")
print("Recomendacoes para a Ana:")
for musica_id, pontos in ranking:
    m = musicas[musica_id]
    quem = ", ".join(sorted(por_quem[musica_id]))
    print(f"- {m['titulo']} ({m['artista']}, {m['genero']}): {pontos} pontos, por {quem}")

assert ranking, "nenhuma recomendacao gerada"
assert musicas[ranking[0][0]]["titulo"] == "Sinal Verde", ranking[0]
assert all(m not in ouvidas["u1"] for m, _ in ranking)
print("\nDataset consistente e recomendacao conferida.")
