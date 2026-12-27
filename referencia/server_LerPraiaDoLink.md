# ServerAction LerPraiaDoLink

Praia de um link partilhado que ainda não está no telefone, com o que é preciso para a mostrar. É uma ação e não agregados do ecrã porque esses enviam para o servidor as Client Variables todas, incluindo a última posição do utilizador.

## Parâmetros e variáveis
- InputParameter **Nome**: Text — Nome da praia.
- InputParameter **Codigo**: Text — PlaceId da praia.
- InputParameter **Lat**: Decimal — Latitude da praia. 0 quando o link não a traz.
- InputParameter **Lon**: Decimal — Longitude da praia. 0 quando o link não a traz.
- OutputParameter **Praias**: List<ListaPraias_Server> — A praia, ou nenhuma se já não existir.
- OutputParameter **CheiaPerto**: Boolean — Há uma praia com mais de 2000 votos a menos de 500 m.
- OutputParameter **CodigoRepetido**: Boolean — Outra praia tem o mesmo PlaceId a mais de 2 km, por isso a avaliação está por confirmar.

## Fluxo
#2 AGREGADO GetPraia MaxRecords=1
    - Fonte: ListaPraias_Server
    - Filtro: `Nome <> "" and ListaPraias_Server.NomePraia = Nome and ListaPraias_Server.PlaceId = Codigo   and ((Lat = 0 and Lon = 0) or (ListaPraias_Server.Latitude > Lat - 0.05 and ListaPraias_Server.Latitude < Lat + 0.05 and ListaPraias_Server.Longitude > Lon - 0.05 and ListaPraias_Server.Longitude < Lon + 0.05))`
#3 SE [Encontrada?] `not GetPraia.List.Empty`
  SIM:
    #4 AGREGADO GetCheiaPerto Description=Praias com mais de 2000 votos a menos de 500 m, para a regra da praia tranquila. O 0.25 é 0,5 km ao quadrado. A faixa de latitude (0.005 graus, 557 m) só serve para usar o índice.; MaxRecords=1
        - Fonte: ListaPraias_Server
        - Filtro: `ListaPraias_Server.UserRatingsTotal > 2000`
        - Filtro: `(ListaPraias_Server.Latitude - GetPraia.List.Current.ListaPraias_Server.Latitude) * 111.32 * (ListaPraias_Server.Latitude - GetPraia.List.Current.ListaPraias_Server.Latitude) * 111.32 + (ListaPraias_Server.Longitude - GetPraia.List.Current.ListaPraias_Server.Longitude) * 87 * (ListaPraias_Server.Longitude - GetPraia.List.Current.ListaPraias_Server.Longitude) * 87 <= 0.25`
        - Filtro: `ListaPraias_Server.Latitude > GetPraia.List.Current.ListaPraias_Server.Latitude - 0.005 and ListaPraias_Server.Latitude < GetPraia.List.Current.ListaPraias_Server.Latitude + 0.005`
    #5 AGREGADO GetCodigoRepetido Description=Outra praia com o mesmo código do Google a mais de 2 km. O 4 é 2 km ao quadrado.; MaxRecords=1
        - Fonte: ListaPraias_Server
        - Filtro: `GetPraia.List.Current.ListaPraias_Server.PlaceId <> "" and ListaPraias_Server.PlaceId = GetPraia.List.Current.ListaPraias_Server.PlaceId`
        - Filtro: `(ListaPraias_Server.Latitude - GetPraia.List.Current.ListaPraias_Server.Latitude) * 111.32 * (ListaPraias_Server.Latitude - GetPraia.List.Current.ListaPraias_Server.Latitude) * 111.32 + (ListaPraias_Server.Longitude - GetPraia.List.Current.ListaPraias_Server.Longitude) * 87 * (ListaPraias_Server.Longitude - GetPraia.List.Current.ListaPraias_Server.Longitude) * 87 > 4`
    #6 ATRIBUI [Resposta]
        Praias = GetPraia.List mapTo {  }
        CheiaPerto = not GetCheiaPerto.List.Empty
        CodigoRepetido = not GetCodigoRepetido.List.Empty
    #7 FIM
  NÃO:
    #8 FIM
