"""Converte o Excel das praias em praias.json e praias.csv, com as regras do servidor do WaveSpot.

Uso:  python excel_para_praias.py <excel.xlsx> <pasta_de_saida>
Só usa a biblioteca padrão do Python 3.8 ou mais recente.
"""
import collections
import csv
import json
import math
import re
import sys
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path

NS = {"m": "http://schemas.openxmlformats.org/spreadsheetml/2006/main"}

# Letras que vêm estragadas no Excel (UTF-8 lido como Windows-1252), iguais às da ação CorrigirNomePraia
TROCAS = [
    ("\u00c3\u0081", "Á"), ("\u00c3\u008d", "Í"), ("\u00c3\u00a0", "à"), ("\u00c3\u201d", "Ô"),
    ("\u00f0\u0178\u008f\u2013", ""),
]
# Entre duas cópias da mesma praia fica a de número mais baixo
ORDEM = {"Má": 1, "Aceitável": 2, "Boa": 3, "Excelente": 4, "Não identificada": 6, "": 6}


def ler_folha(caminho):
    with zipfile.ZipFile(caminho) as z:
        textos = ["".join(t.text or "" for t in si.iter("{%s}t" % NS["m"]))
                  for si in ET.fromstring(z.read("xl/sharedStrings.xml"))]
        folha = ET.fromstring(z.read("xl/worksheets/sheet1.xml"))
    linhas = []
    for linha in folha.find("m:sheetData", NS):
        celulas = {}
        for c in linha:
            v = c.find("m:v", NS)
            if v is not None:
                coluna = re.match("[A-Z]+", c.get("r")).group(0)
                celulas[coluna] = textos[int(v.text)] if c.get("t") == "s" else v.text
        linhas.append(celulas)
    cabecalho = {nome: coluna for coluna, nome in linhas[0].items()}
    return [{nome: l.get(coluna, "") for nome, coluna in cabecalho.items()} for l in linhas[1:]]


def numero(texto):
    return float(str(texto).replace(",", ".") or 0)


def km(a, b):
    return math.hypot((a["latitude"] - b["latitude"]) * 111.32, (a["longitude"] - b["longitude"]) * 87)


def limpar(linhas):
    praias, ignoradas = [], 0
    for l in linhas:
        nome = l["NomePraia"]
        for de, para in TROCAS:
            nome = nome.replace(de, para)
        nome = nome.strip()
        lat, lon = numero(l["Latitude"]), numero(l["Longitude"])
        if not nome or lat == 0 or lon == 0:
            ignoradas += 1
            continue
        praias.append({
            "id": len(praias) + 1, "nome": nome, "latitude": lat,
            "longitude": -abs(lon),  # Portugal fica todo a oeste de Greenwich
            "fluvial": int(numero(l["Fluvial"])), "oceano": int(numero(l["Oceano"])),
            "classeDeQualidade": l["ClasseDeQualidade"], "rating": numero(l["Rating"]),
            "userRatingsTotal": int(numero(l["UserRatingsTotal"])), "placeId": l["PlaceId"],
            "beachScore": round(min(numero(l["BeachScore"]), 10.0), 8),
        })
    return praias, ignoradas


def por_codigo(praias):
    grupos = collections.defaultdict(list)
    for p in praias:
        if p["placeId"]:
            grupos[p["placeId"]].append(p)
    return grupos


def sem_repetidas(praias):
    ordem = lambda p: ORDEM.get(p["classeDeQualidade"], 5)
    saem = set()
    for grupo in por_codigo(praias).values():
        for a in grupo:
            for b in grupo:
                if (a is not b and a["nome"].lower() == b["nome"].lower()
                        and abs(a["latitude"] - b["latitude"]) < 0.0045
                        and abs(a["longitude"] - b["longitude"]) < 0.006
                        and (ordem(a), a["id"]) > (ordem(b), b["id"])):
                    saem.add(a["id"])
    return [p for p in praias if p["id"] not in saem]


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    praias, ignoradas = limpar(ler_folha(sys.argv[1]))
    if not praias:
        sys.exit("O Excel não tem nenhuma praia válida. Nada foi escrito.")
    lidas = len(praias)
    praias = sem_repetidas(praias)
    # Código do Google partilhado por praias a mais de 2 km: não se sabe de qual é a avaliação
    duvida = {c for c, g in por_codigo(praias).items() if any(km(a, b) > 2 for a in g for b in g)}
    for i, p in enumerate(praias, 1):
        p["id"] = i
        p["porConfirmar"] = p["placeId"] in duvida

    saida = Path(sys.argv[2])
    saida.mkdir(parents=True, exist_ok=True)
    with open(saida / "praias.json", "w", encoding="utf-8", newline="\n") as f:
        json.dump(praias, f, ensure_ascii=False, indent=0)
    with open(saida / "praias.csv", "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(praias[0]))
        w.writeheader()
        w.writerows(praias)
    print(f"Lidas: {lidas}; ignoradas: {ignoradas}; repetidas retiradas: {lidas - len(praias)}; "
          f"ficam: {len(praias)}; por confirmar: {sum(p['porConfirmar'] for p in praias)}")


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    main()
