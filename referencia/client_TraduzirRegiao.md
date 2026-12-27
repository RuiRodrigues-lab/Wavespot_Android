# ClientAction TraduzirRegiao

Devolve a região de uma localidade na língua escolhida. O serviço de localidades responde em português, por exemplo "Peniche, Distrito de Leiria".

Propriedades: Function=true

## Parâmetros e variáveis
- InputParameter **Regiao**: Text — Região em português, como veio do serviço de localidades.
- OutputParameter **Traducao**: Text — Região na língua escolhida.

## Fluxo
#2 ATRIBUI []
    Traducao = Replace(Regiao, "Distrito de ", Traduzir("Distrito de "))
    Traducao = Replace(Traducao, "Distrito do ", Traduzir("Distrito do "))
    Traducao = Replace(Traducao, "Distrito da ", Traduzir("Distrito da "))
    Traducao = Replace(Traducao, "Açores", Traduzir("Açores"))
#3 FIM
