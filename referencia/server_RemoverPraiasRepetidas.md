# ServerAction RemoverPraiasRepetidas

Quando a mesma praia aparece duas vezes no mesmo sítio, fica só uma: a que tem a qualidade da água identificada ou, se ambas tiverem, a pior classificação.

## Parâmetros e variáveis
- OutputParameter **Retiradas**: Integer — Número de praias retiradas.

## Fluxo
#2 AGREGADO GetRepetidas Description=Pares com o mesmo PlaceId e o mesmo nome a menos de 500 m. ListaPraias_Server é a que sai e PraiaQueFica a que fica. Em caso de empate sai a que tem o Id maior.
    - Fonte: ListaPraias_Server
    - Fonte: PraiaQueFica (entidade ListaPraias_Server)
    - Join : LeftSource=ListaPraias_Server; RightSource=PraiaQueFica; JoinType=JoinType.Inner; Condition=ListaPraias_Server.PlaceId = PraiaQueFica.PlaceId
    - CalculatedAttribute OrdemFica: Value=If(PraiaQueFica.ClasseDeQualidade = "Má", 1, If(PraiaQueFica.ClasseDeQualidade = "Aceitável", 2, If(PraiaQueFica.ClasseDeQualidade = "Boa", 3, If(PraiaQueFica.ClasseDeQualidade = "Excelente", 4, If(PraiaQueFica.ClasseDeQualidade = "Não identificada" or PraiaQueFica.ClasseDeQualidade = "", 6, 5)))))
    - CalculatedAttribute OrdemSai: Value=If(ListaPraias_Server.ClasseDeQualidade = "Má", 1, If(ListaPraias_Server.ClasseDeQualidade = "Aceitável", 2, If(ListaPraias_Server.ClasseDeQualidade = "Boa", 3, If(ListaPraias_Server.ClasseDeQualidade = "Excelente", 4, If(ListaPraias_Server.ClasseDeQualidade = "Não identificada" or ListaPraias_Server.ClasseDeQualidade = "", 6, 5)))))
    - Filtro: `ListaPraias_Server.PlaceId <> "" and ListaPraias_Server.Id <> PraiaQueFica.Id`
    - Filtro: `ToLower(Trim(ListaPraias_Server.NomePraia)) = ToLower(Trim(PraiaQueFica.NomePraia))`
    - Filtro: `ListaPraias_Server.Latitude - PraiaQueFica.Latitude < 0.0045 and PraiaQueFica.Latitude - ListaPraias_Server.Latitude < 0.0045`
    - Filtro: `ListaPraias_Server.Longitude - PraiaQueFica.Longitude < 0.006 and PraiaQueFica.Longitude - ListaPraias_Server.Longitude < 0.006`
    - Filtro: `OrdemSai > OrdemFica or (OrdemSai = OrdemFica and ListaPraias_Server.Id > PraiaQueFica.Id)`
#3 PARA CADA [Cada repetida] em GetRepetidas.List
    #4 SERVIDOR DeleteListaPraias_Server = listaPraias_Server2.DeleteAction(Id: GetRepetidas.List.Current.ListaPraias_Server.Id)
    → vai para #3
  DEPOIS:
#5 ATRIBUI [Contar]
    Retiradas = GetRepetidas.List.Length
#6 FIM
