# ClientAction VerEGuardarPraias

Pergunta ao servidor o que mudou nas praias, recebe por páginas e guarda no telefone só as que mudaram. No fim confere o total com o servidor; se não bater certo, pede a lista toda. Chamar sempre através de AtualizarPraias.

Propriedades: Folder=OfflineDataSync

## Parâmetros e variáveis
- InputParameter **Forcar**: Boolean — Pergunta ao servidor mesmo que o tenha feito há menos de uma hora.
- LocalVariable **PraiasRecebidas**: List<ListaPraias_Server> — Praias de todas as páginas recebidas.
- LocalVariable **ListaVazia**: List<ListaPraias_Server> — Nunca é preenchida. Serve para esvaziar PraiasRecebidas.
- LocalVariable **ListaInteira**: Boolean — Pediu-se a lista toda e não só o que mudou.
- LocalVariable **DepoisDoId**: LongInteger
- LocalVariable **PrimeiraPagina**: Boolean = True
- LocalVariable **IdsQueFicam**: Text — Faixas de IdServidor que continuam no servidor. Só vêm na primeira página.
- LocalVariable **VersaoLida**: Text — Versão da página anterior.
- LocalVariable **VersaoMudou**: Boolean — As praias mudaram no servidor entre duas páginas.
- OutputParameter **Sucesso**: Boolean — As praias do telefone estão em dia.
- OutputParameter **Mudou**: Boolean — Foram guardadas ou retiradas praias.

## Fluxo
#2 AGREGADO GetNoTelefone Description=Quantas praias há no telefone e até que Id do servidor. O menor é 0 se alguma foi guardada antes de existir IdServidor.
    - Fonte: ListaPraias
    - AggregatedAttribute MaiorIdServidor: Attribute=ListaPraias.IdServidor; AggregationType=AggregationType.Max
    - AggregatedAttribute MenorIdServidor: Attribute=ListaPraias.IdServidor; AggregationType=AggregationType.Min
    - AggregatedAttribute Total: Attribute=ListaPraias.Id; AggregationType=AggregationType.Count
#3 SE [É altura de ver?] `Forcar or GetNoTelefone.List.Current.Total = 0 or Client.PraiasVistasEm = NullDate() or Abs(DiffMinutes(Client.PraiasVistasEm, CurrDateTime())) >= 60`
  SIM:
    #4 CHAMA GetNetworkStatus = GetNetworkStatus()
    #5 SE [Tem internet?] `GetNetworkStatus.IsOnline`
      SIM:
        #6 ATRIBUI [O que pedir]
            ListaInteira = GetNoTelefone.List.Current.Total = 0 or GetNoTelefone.List.Current.MenorIdServidor = 0
            DepoisDoId = If(ListaInteira, 0, GetNoTelefone.List.Current.MaiorIdServidor)
        #7 SERVIDOR LerPraiasNovas = LerPraiasNovas(PrimeiraPagina: PrimeiraPagina, DepoisDoId: DepoisDoId, VersaoNoTelefone: If(ListaInteira, "", GetNoTelefone.List.Current.Total + "-" + GetNoTelefone.List.Current.MaiorIdServidor)) {ServerRequestTimeout=60}
        #8 SE [Há novidades?] `LerPraiasNovas.IsSuccess and LerPraiasNovas.HaNovidades and LerPraiasNovas.Total > 0`
          SIM:
            #9 CHAMA JuntarPagina = ListAppendAll(SourceList: LerPraiasNovas.Praias, List: PraiasRecebidas)
            #10 ATRIBUI [Página recebida]
                IdsQueFicam = If(PrimeiraPagina, LerPraiasNovas.IdsQueFicam, IdsQueFicam)
                VersaoMudou = VersaoMudou or (not PrimeiraPagina and VersaoLida <> LerPraiasNovas.Versao)
                VersaoLida = LerPraiasNovas.Versao
            #11 SE [Há mais páginas?] `LerPraiasNovas.HaMais`
              SIM:
                #12 ATRIBUI [Página seguinte]
                    DepoisDoId = LerPraiasNovas.UltimoId
                    PrimeiraPagina = False
                → vai para #7
              NÃO:
                #13 AGREGADO GetPraiasNoTelefone 
                    - Fonte: ListaPraias
                #14 JSONSerialize JSONServidor Data=PraiasRecebidas; SerializeDefaultValues=true
                #15 JSONSerialize JSONTelefone Data=GetPraiasNoTelefone.List; SerializeDefaultValues=true
                #16 JAVASCRIPT Comparar (TotalNoServidor: "" + LerPraiasNovas.Total, NoServidor: JSONServidor.JSON, NoTelefone: JSONTelefone.JSON, ListaInteira: ListaInteira, IdsQueFicam: IdsQueFicam) — Separa as praias a guardar e as praias a apagar. → ficheiro js/client_VerEGuardarPraias__VerEGuardarPraias__Comparar.js; saídas: AGuardar, AApagar, Mudou, Completo
                #17 SE [Bate certo com o servidor?] `Comparar.Completo and not VersaoMudou`
                  SIM:
                    #18 JSONDeserialize PraiasAGuardar DataType=List<eSpace.GetOrCreateAnonymousStructure(Tuple.Create<string, ITypeSignature>("ListaPraias", listaPraias))>; JSONString=Comparar.AGuardar
                    #19 JSONDeserialize IdsAApagar DataType=List<LongInteger>; JSONString=Comparar.AApagar
                    #20 CHAMA GuardarPraias = ListaPraias.CreateOrUpdateAllAction(SourceList: PraiasAGuardar.Data)
                    #21 PARA CADA [Já não existem] em IdsAApagar.Data
                        #22 CHAMA DeleteListaPraias = ListaPraias.DeleteAction(Id: LongIntegerToIdentifier(IdsAApagar.Data.Current))
                        → vai para #21
                      DEPOIS:
                    #23 ATRIBUI [Em dia]
                        Mudou = Comparar.Mudou or Client.VersaoPraias <> LerPraiasNovas.Versao
                        Client.VersaoPraias = LerPraiasNovas.Versao
                        Client.PraiasVistasEm = CurrDateTime()
                        Client.AlreadySync = True
                        Sucesso = True
                    #24 FIM
                  NÃO:
                    #25 SE [Já era a lista toda?] `ListaInteira`
                      SIM:
                        #26 FIM
                      NÃO:
                        #27 ATRIBUI [Pedir a lista toda]
                            ListaInteira = True
                            DepoisDoId = 0
                            PrimeiraPagina = True
                            PraiasRecebidas = ListaVazia
                            VersaoMudou = False
                        → vai para #7
          NÃO:
            #28 ATRIBUI [Já em dia]
                Sucesso = LerPraiasNovas.IsSuccess and not LerPraiasNovas.HaNovidades
                Mudou = Sucesso and Client.VersaoPraias <> LerPraiasNovas.Versao
                Client.VersaoPraias = If(Sucesso, LerPraiasNovas.Versao, Client.VersaoPraias)
                Client.AlreadySync = Client.AlreadySync or Sucesso
                Client.PraiasVistasEm = If(Sucesso, CurrDateTime(), Client.PraiasVistasEm)
            #29 FIM
      NÃO:
        #30 FIM
  NÃO:
    #31 ATRIBUI [Vistas há menos de 1 hora]
        Sucesso = True
    #32 FIM
