# ServerAction LerPraiasNovas

Diz se as praias mudaram desde a versão que está no telefone e, se mudaram, devolve as que têm Id maior do que DepoisDoId, por páginas. Uma praia nunca é alterada: é apagada e criada com outro Id.

Propriedades: Folder=OfflineDataSync

## Parâmetros e variáveis
- InputParameter **VersaoNoTelefone**: Text — Número de praias e maior IdServidor do telefone, por exemplo 1258-39369. Vazia quando se quer a lista toda.
- InputParameter **DepoisDoId**: LongInteger — Na primeira página, o maior IdServidor do telefone, ou 0 para a lista toda. Nas seguintes, o UltimoId da página anterior.
- InputParameter **PrimeiraPagina**: Boolean = True — Só a primeira página traz IdsQueFicam.
- LocalVariable **PraiasPorPagina**: Integer = 2000 — A lista atual (cerca de 1300) cabe num só pedido. Acima disto, o telefone pede as páginas seguintes.
- LocalVariable **FimDaFaixa**: LongInteger
- OutputParameter **IsSuccess**: Boolean
- OutputParameter **HaNovidades**: Boolean
- OutputParameter **Versao**: Text
- OutputParameter **Praias**: List<ListaPraias_Server>
- OutputParameter **Total**: LongInteger — Número de praias no servidor.
- OutputParameter **HaMais**: Boolean — Há mais uma página para pedir.
- OutputParameter **UltimoId**: LongInteger — Id da última praia desta página.
- OutputParameter **IdsQueFicam**: Text — Faixas de Ids até DepoisDoId que continuam no servidor, por exemplo 1-500,502-900. As outras praias do telefone já não existem.

## Fluxo
#2 SERVIDOR SyncBeach = SyncBeach()
#3 SE [Há praias no servidor?] `SyncBeach.Output.IsSuccess`
  SIM:
    #4 AGREGADO GetVersao Description=Uma praia que muda é sempre apagada e criada de novo, por isso o número de praias e o maior Id bastam para saber se algo mudou.
        - Fonte: ListaPraias_Server
        - AggregatedAttribute MaiorId: Attribute=ListaPraias_Server.Id; AggregationType=AggregationType.Max
        - AggregatedAttribute Total: Attribute=ListaPraias_Server.Id; AggregationType=AggregationType.Count
    #5 ATRIBUI [Versão]
        IsSuccess = True
        Versao = GetVersao.List.Current.Total + "-" + GetVersao.List.Current.MaiorId
        HaNovidades = Versao <> VersaoNoTelefone
        Total = GetVersao.List.Current.Total
    #6 SE [Mudaram?] `HaNovidades`
      SIM:
        #7 SE [Só o que mudou?] `PrimeiraPagina and DepoisDoId > 0`
          SIM:
            #8 AGREGADO GetIdsAntigos Description=Praias que o telefone pode ter e que continuam no servidor.
                - Fonte: ListaPraias_Server
                - Filtro: `ListaPraias_Server.Id <= LongIntegerToIdentifier(DepoisDoId)`
                - Sort : Attribute=ListaPraias_Server.Id; SortDirection=Sort.Ascending
            #9 PARA CADA [Cada Id] em GetIdsAntigos.List
                #10 ATRIBUI [Juntar à faixa]
                    IdsQueFicam = If(IdsQueFicam = "", "" + GetIdsAntigos.List.Current.ListaPraias_Server.Id, If(IdentifierToLongInteger(GetIdsAntigos.List.Current.ListaPraias_Server.Id) = FimDaFaixa + 1, IdsQueFicam, IdsQueFicam + "-" + FimDaFaixa + "," + GetIdsAntigos.List.Current.ListaPraias_Server.Id))
                    FimDaFaixa = IdentifierToLongInteger(GetIdsAntigos.List.Current.ListaPraias_Server.Id)
                → vai para #9
              DEPOIS:
            #11 ATRIBUI [Fechar a faixa]
                IdsQueFicam = If(IdsQueFicam = "", "", IdsQueFicam + "-" + FimDaFaixa)
            #12 AGREGADO GetPraias Description=Uma página de praias, pela ordem do Id.; MaxRecords=PraiasPorPagina
                - Fonte: ListaPraias_Server
                - Filtro: `ListaPraias_Server.Id > LongIntegerToIdentifier(DepoisDoId)`
                - Sort : Attribute=ListaPraias_Server.Id; SortDirection=Sort.Ascending
            #13 ATRIBUI [Praias]
                Praias = GetPraias.List mapTo {  }
                HaMais = GetPraias.List.Length = PraiasPorPagina
                UltimoId = If(GetPraias.List.Empty, DepoisDoId, IdentifierToLongInteger(GetPraias.List[GetPraias.List.Length - 1].ListaPraias_Server.Id))
            #14 FIM
          NÃO:
            → vai para #12
      NÃO:
        #15 FIM
  NÃO:
    #16 FIM
