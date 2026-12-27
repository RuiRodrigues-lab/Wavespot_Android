# ClientAction ApagarRepetidas

Apaga as cópias da mesma praia nas favoritas e nas visitadas e deixa uma. Uma visita só é cópia se tiver a mesma data e a mesma nota, ou nota vazia.

## Parâmetros e variáveis
- LocalVariable **FavoritaAnterior**: PraiasFavoritas
- LocalVariable **VisitaAnterior**: MinhasPraias

## Fluxo
#2 AGREGADO GetFavoritas MaxRecords=5000
    - Fonte: PraiasFavoritas
    - Sort : Attribute=PraiasFavoritas.BeachName; SortDirection=Sort.Ascending
    - Sort : Attribute=PraiasFavoritas.Latitude; SortDirection=Sort.Ascending
    - Sort : Attribute=PraiasFavoritas.Longitude; SortDirection=Sort.Ascending
    - Sort : Attribute=PraiasFavoritas.Id; SortDirection=Sort.Ascending
#3 PARA CADA [Cada favorita] em GetFavoritas.List
    #4 SE [Igual à anterior?] `FavoritaAnterior.Id <> NullIdentifier() and GetFavoritas.List.Current.PraiasFavoritas.BeachName = FavoritaAnterior.BeachName and Abs(TextToDecimal(GetFavoritas.List.Current.PraiasFavoritas.Latitude) - TextToDecimal(FavoritaAnterior.Latitude)) < 0.0005 and Abs(TextToDecimal(GetFavoritas.List.Current.PraiasFavoritas.Longitude) - TextToDecimal(FavoritaAnterior.Longitude)) < 0.0005`
      SIM:
        #5 CHAMA ApagarFavorita = PraiasFavoritas.DeleteAction(Id: GetFavoritas.List.Current.PraiasFavoritas.Id)
        → vai para #3
      NÃO:
        #6 ATRIBUI [Esta fica]
            FavoritaAnterior = GetFavoritas.List.Current.PraiasFavoritas
        → vai para #3
  DEPOIS:
#7 AGREGADO GetVisitas MaxRecords=5000
    - Fonte: MinhasPraias
    - Sort : Attribute=MinhasPraias.BeachName; SortDirection=Sort.Ascending
    - Sort : Attribute=MinhasPraias.PlaceId; SortDirection=Sort.Ascending
    - Sort : Attribute=MinhasPraias.DataVisita; SortDirection=Sort.Ascending
    - Sort : Attribute=MinhasPraias.Nota; SortDirection=Sort.Descending
    - Sort : Attribute=MinhasPraias.Id; SortDirection=Sort.Ascending
#8 PARA CADA [Cada visita] em GetVisitas.List
    #9 SE [Igual à anterior?] `VisitaAnterior.Id <> NullIdentifier() and GetVisitas.List.Current.MinhasPraias.BeachName = VisitaAnterior.BeachName and GetVisitas.List.Current.MinhasPraias.PlaceId = VisitaAnterior.PlaceId and GetVisitas.List.Current.MinhasPraias.DataVisita = VisitaAnterior.DataVisita and (GetVisitas.List.Current.MinhasPraias.Nota = VisitaAnterior.Nota or GetVisitas.List.Current.MinhasPraias.Nota = "")`
      SIM:
        #10 CHAMA ApagarVisita = MinhasPraias.DeleteAction(Id: GetVisitas.List.Current.MinhasPraias.Id)
        → vai para #8
      NÃO:
        #11 ATRIBUI [Esta fica]
            VisitaAnterior = GetVisitas.List.Current.MinhasPraias
        → vai para #8
  DEPOIS:
#12 FIM
EM CASO DE ERRO (eSpace.AllExceptions):
  #13 ExceptionHandler AllExceptions AbortTransaction=false; Exception=eSpace.AllExceptions
  #14 FIM
