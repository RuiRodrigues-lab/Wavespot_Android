# ServerAction SyncBeach

Propriedades: Folder=OfflineDataSync

## Parâmetros e variáveis
- OutputParameter **Output**: Output

## Fluxo
#2 AGREGADO GetListaPraiasServers MaxRecords=1
    - Fonte: ListaPraias_Server
#3 SE [Empty?] `GetListaPraiasServers.List.Empty`
  SIM:
    #4 ExcelToRecordList ExcelBeachesToRecordList DataType=List<eSpace.GetOrCreateAnonymousStructure(Tuple.Create<string, ITypeSignature>("ListaPraias_Server", listaPraias_Server))>; FileContent=Resources.praiasGoogle_semdupes_xlsx.Content; SheetName="praias"
    #5 PARA CADA [] em ExcelBeachesToRecordList
        #6 ATRIBUI [Corrigir sinal da longitude]
            ExcelBeachesToRecordList.Current.ListaPraias_Server.Longitude = If(ExcelBeachesToRecordList.Current.ListaPraias_Server.Longitude > 0, 0 - ExcelBeachesToRecordList.Current.ListaPraias_Server.Longitude, ExcelBeachesToRecordList.Current.ListaPraias_Server.Longitude)
        #7 SERVIDOR CreateListaPraias_Server = listaPraias_Server.CreateAction(Source: { ListaPraias_Server: { NomePraia: ExcelBeachesToRecordList.Current.ListaPraias_Server.NomePraia, Latitude: ExcelBeachesToRecordList.Current.ListaPraias_Server.Latitude, Longitude: ExcelBeachesToRecordList.Current.ListaPraias_Server.Longitude, Fluvial: ExcelBeachesToRecordList.Current.ListaPraias_Server.Fluvial, ClasseDeQualidade: ExcelBeachesToRecordList.Current.ListaPraias_Server.ClasseDeQualidade, Rating: ExcelBeachesToRecordList.Current.ListaPraias_Server.Rating, UserRatingsTotal: ExcelBeachesToRecordList.Current.ListaPraias_Server.UserRatingsTotal, PlaceId: ExcelBeachesToRecordList.Current.ListaPraias_Server.PlaceId, BeachScore: ExcelBeachesToRecordList.Current.ListaPraias_Server.BeachScore, Oceano: ExcelBeachesToRecordList.Current.ListaPraias_Server.Oceano } })
        → vai para #5
      DEPOIS:
    #8 SERVIDOR RemoverPraiasRepetidas = RemoverPraiasRepetidas()
    #9 ATRIBUI [Output]
        Output.Message = "Finished Synced"
        Output.IsSuccess = True
    #10 FIM
  NÃO:
    #11 ATRIBUI [Output]
        Output.Message = "Already Synced"
        Output.IsSuccess = True
    #12 FIM
EM CASO DE ERRO (eSpace.AllExceptions):
  #13 ExceptionHandler AllExceptions Exception=eSpace.AllExceptions
  #14 ATRIBUI [Output]
      Output.Message = AllExceptions.ExceptionMessage
      Output.IsSuccess = False
  #15 FIM
(solto) SQL SQL1 IsDisabled=true; Statement=DELETE FROM {ListaPraias_Server}
