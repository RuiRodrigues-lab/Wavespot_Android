# ServerAction AtualizarPraiasDoExcel

Deixa a tabela ListaPraias_Server igual ao Excel: mantém as linhas iguais, acrescenta as novas ou alteradas e apaga as que já não estão no Excel. Se falhar, nada é alterado.

Propriedades: Folder=OfflineDataSync

## Parâmetros e variáveis
- LocalVariable **Lidas**: Integer
- LocalVariable **Novas**: Integer
- LocalVariable **Ignoradas**: Integer

## Fluxo
#2 AGREGADO GetPraiasServidor 
    - Fonte: ListaPraias_Server
    - Sort : Attribute=ListaPraias_Server.Id; SortDirection=Sort.Ascending
#3 ExcelToRecordList ExcelPraias DataType=List<eSpace.GetOrCreateAnonymousStructure(Tuple.Create<string, ITypeSignature>("ListaPraias_Server", listaPraias_Server2))>; FileContent=Resources.praiasGoogle_semdupes_xlsx.Content; SheetName="praias"
#4 PARA CADA [Linhas do Excel] em ExcelPraias
    #5 SE [Tem nome e coordenadas?] `Trim(ExcelPraias.Current.ListaPraias_Server.NomePraia) <> "" and ExcelPraias.Current.ListaPraias_Server.Latitude <> 0 and ExcelPraias.Current.ListaPraias_Server.Longitude <> 0`
      SIM:
        #6 ATRIBUI [Corrigir a linha]
            ExcelPraias.Current.ListaPraias_Server.Longitude = If(ExcelPraias.Current.ListaPraias_Server.Longitude > 0, 0 - ExcelPraias.Current.ListaPraias_Server.Longitude, ExcelPraias.Current.ListaPraias_Server.Longitude)
            ExcelPraias.Current.ListaPraias_Server.NomePraia = CorrigirNomePraia(ExcelPraias.Current.ListaPraias_Server.NomePraia)
            ExcelPraias.Current.ListaPraias_Server.BeachScore = If(ExcelPraias.Current.ListaPraias_Server.BeachScore > 10, 10, ExcelPraias.Current.ListaPraias_Server.BeachScore)
        #7 SERVIDOR ProcurarIgual = ListIndexOf(Condition: Abs(ListaPraias_Server.Latitude - ExcelPraias.Current.ListaPraias_Server.Latitude) < 0.0000001 and Abs(ListaPraias_Server.Longitude - ExcelPraias.Current.ListaPraias_Server.Longitude) < 0.0000001 and ListaPraias_Server.NomePraia = ExcelPraias.Current.ListaPraias_Server.NomePraia and ListaPraias_Server.PlaceId = ExcelPraias.Current.ListaPraias_Server.PlaceId and ListaPraias_Server.ClasseDeQualidade = ExcelPraias.Current.ListaPraias_Server.ClasseDeQualidade and ListaPraias_Server.UserRatingsTotal = ExcelPraias.Current.ListaPraias_Server.UserRatingsTotal and Abs(ListaPraias_Server.Rating - ExcelPraias.Current.ListaPraias_Server.Rating) < 0.0000001 and Abs(ListaPraias_Server.BeachScore - ExcelPraias.Current.ListaPraias_Server.BeachScore) < 0.0000001 and ListaPraias_Server.Fluvial = ExcelPraias.Current.ListaPraias_Server.Fluvial and ListaPraias_Server.Oceano = ExcelPraias.Current.ListaPraias_Server.Oceano, List: GetPraiasServidor.List)
        #8 SE [Já está no servidor?] `ProcurarIgual.Position >= 0`
          SIM:
            #9 SERVIDOR ManterNoServidor = ListRemove(List: GetPraiasServidor.List, Position: ProcurarIgual.Position)
            #10 ATRIBUI [Contar]
                Lidas = Lidas + 1
                Novas = If(ProcurarIgual.Position >= 0, Novas, Novas + 1)
            → vai para #4
          NÃO:
            #11 SERVIDOR CreateListaPraias_Server = listaPraias_Server2.CreateAction(Source: { ListaPraias_Server: { NomePraia: ExcelPraias.Current.ListaPraias_Server.NomePraia, Latitude: ExcelPraias.Current.ListaPraias_Server.Latitude, Longitude: ExcelPraias.Current.ListaPraias_Server.Longitude, Fluvial: ExcelPraias.Current.ListaPraias_Server.Fluvial, ClasseDeQualidade: ExcelPraias.Current.ListaPraias_Server.ClasseDeQualidade, Rating: ExcelPraias.Current.ListaPraias_Server.Rating, UserRatingsTotal: ExcelPraias.Current.ListaPraias_Server.UserRatingsTotal, PlaceId: ExcelPraias.Current.ListaPraias_Server.PlaceId, BeachScore: ExcelPraias.Current.ListaPraias_Server.BeachScore, Oceano: ExcelPraias.Current.ListaPraias_Server.Oceano } })
            → vai para #10
      NÃO:
        #12 ATRIBUI [Ignorar]
            Ignoradas = Ignoradas + 1
        → vai para #4
  DEPOIS:
#13 SE [Excel tem praias?] `Lidas > 0`
  SIM:
    #14 PARA CADA [Já não estão no Excel] em GetPraiasServidor.List
        #15 SERVIDOR DeleteListaPraias_Server = listaPraias_Server2.DeleteAction(Id: GetPraiasServidor.List.Current.ListaPraias_Server.Id)
        → vai para #14
      DEPOIS:
    #16 SERVIDOR RemoverPraiasRepetidas = RemoverPraiasRepetidas()
    #17 SERVIDOR LogResultado = LogMessage(ModuleName: "WaveSpot", Message: "Praias atualizadas pelo Excel. Lidas: " + Lidas + "; acrescentadas: " + Novas + "; apagadas: " + GetPraiasServidor.List.Length + "; repetidas retiradas: " + RemoverPraiasRepetidas.Retiradas + "; linhas ignoradas: " + Ignoradas)
    #18 FIM
  NÃO:
    #19 SERVIDOR LogExcelVazio = LogMessage(ModuleName: "WaveSpot", Message: "Praias não atualizadas: o Excel não tem nenhuma praia válida. Os dados do servidor foram mantidos.")
    #20 FIM
NOTA: Portugal fica todo a oeste de Greenwich: uma longitude positiva no Excel é um sinal trocado.
