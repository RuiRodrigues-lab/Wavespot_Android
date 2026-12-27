# ClientAction AtualizarGuardadas

Põe as favoritas com a avaliação, os votos e o BeachScore da lista de praias e corrige os nomes estragados das favoritas e das visitadas. Chamar sempre através de AtualizarPraias.

## Parâmetros e variáveis
- LocalVariable **Nome**: Text
- LocalVariable **Latitude**: Decimal
- LocalVariable **Longitude**: Decimal

## Fluxo
#2 AGREGADO GetFavoritas MaxRecords=5000
    - Fonte: PraiasFavoritas
#3 PARA CADA [Cada favorita] em GetFavoritas.List
    #4 ATRIBUI [Nome e coordenadas]
        Nome = CorrigirNome(GetFavoritas.List.Current.PraiasFavoritas.BeachName)
        Latitude = TextToDecimal(GetFavoritas.List.Current.PraiasFavoritas.Latitude)
        Longitude = TextToDecimal(GetFavoritas.List.Current.PraiasFavoritas.Longitude)
    #5 AGREGADO GetPraia Description=Mesma procura do ecrã Favoritos: nome e coordenadas, com cerca de 50 m de tolerância.; MaxRecords=1
        - Fonte: ListaPraias
        - Filtro: `ListaPraias.NomePraia = Nome`
        - Filtro: `ListaPraias.Latitude > Latitude - 0.0005 and ListaPraias.Latitude < Latitude + 0.0005`
        - Filtro: `ListaPraias.Longitude > Longitude - 0.0005 and ListaPraias.Longitude < Longitude + 0.0005`
    #6 SE [Está na lista?] `not GetPraia.List.Empty`
      SIM:
        #7 ATRIBUI [Dados da lista]
            GetFavoritas.List.Current.PraiasFavoritas.BeachName = Nome
            GetFavoritas.List.Current.PraiasFavoritas.GoogleRating = GetPraia.List.Current.ListaPraias.Rating
            GetFavoritas.List.Current.PraiasFavoritas.GoogleVotes = GetPraia.List.Current.ListaPraias.UserRatingsTotal
            GetFavoritas.List.Current.PraiasFavoritas.Fluvial = GetPraia.List.Current.ListaPraias.Fluvial
            GetFavoritas.List.Current.PraiasFavoritas.BeachScore = GetPraia.List.Current.ListaPraias.BeachScore
        #8 CHAMA UpdateFavorita = PraiasFavoritas.UpdateAction(Source: GetFavoritas.List.Current.PraiasFavoritas)
        → vai para #3
      NÃO:
        → vai para #3
  DEPOIS:
#9 AGREGADO GetVisitas MaxRecords=5000
    - Fonte: MinhasPraias
#10 PARA CADA [Cada visita] em GetVisitas.List
    #11 SE [Nome estragado?] `CorrigirNome(GetVisitas.List.Current.MinhasPraias.BeachName) <> GetVisitas.List.Current.MinhasPraias.BeachName`
      SIM:
        #12 ATRIBUI [Nome certo]
            GetVisitas.List.Current.MinhasPraias.BeachName = CorrigirNome(GetVisitas.List.Current.MinhasPraias.BeachName)
        #13 CHAMA UpdateVisita = MinhasPraias.UpdateAction(Source: GetVisitas.List.Current.MinhasPraias)
        → vai para #10
      NÃO:
        → vai para #10
  DEPOIS:
#14 ATRIBUI [Em dia]
    Client.VersaoGuardadas = Client.VersaoPraias
#15 FIM
EM CASO DE ERRO (eSpace.AllExceptions):
  #16 ExceptionHandler AllExceptions AbortTransaction=false; Exception=eSpace.AllExceptions
  #17 FIM
