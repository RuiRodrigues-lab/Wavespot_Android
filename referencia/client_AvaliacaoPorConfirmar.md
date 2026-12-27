# ClientAction AvaliacaoPorConfirmar

Diz se a avaliação da praia pode ser de outra, porque há praias distantes com o mesmo código do Google.

Propriedades: Function=true

## Parâmetros e variáveis
- InputParameter **PlaceId**: Text
- OutputParameter **PorConfirmar**: Boolean

## Fluxo
#2 ATRIBUI [Está na lista?]
    PorConfirmar = PlaceId <> "" and Index(Client.CodigosPorConfirmar, "|" + PlaceId + "|") >= 0
#3 FIM
