# Screen Favoritos

Propriedades: Title="As minhas praias"; OnReady=OnReady

## Parâmetros e variáveis
- InputParameter **Lista**: Text — Favoritas de outro telefone, vindas de um link partilhado.
- LocalVariable **MaxRecords**: Integer = 5
- LocalVariable **PraiaRemovida**: PraiasFavoritas — Última favorita removida, para se poder anular.
- LocalVariable **MostrarAnular**: Boolean = False — Mostra a barra para anular a última remoção.
- LocalVariable **VerVisitadas**: Boolean = False — True mostra as praias visitadas, False as favoritas.
- LocalVariable **Recebidas**: List<PraiaRecebida> — Praias da lista recebida por link.
- LocalVariable **RecebidasEstado**: Integer = 0 — Lista recebida: 0 não há, 1 a ler, 2 pronta, 3 link que não serve, 4 sem as praias no telefone.
- LocalVariable **RecebidasNovas**: Integer = 0 — Quantas ainda não estão nas favoritas.
- LocalVariable **RecebidasDesconhecidas**: Integer = 0 — Quantas já não existem na lista de praias.

## Agregados do ecrã (leem do armazenamento local se Local=true)
### GetPraiasFavoritas
Local=true; MaxRecords=MaxRecords
- Fonte: PraiasFavoritas
- CalculatedAttribute Distancia: Value=-1.0
- CalculatedAttribute PorConfirmar: Value=0
- CalculatedAttribute Qualidade: Value=""
- CalculatedAttribute TempoAgora: Value=""
- Sort : Attribute=PraiasFavoritas.BeachName; SortDirection=Sort.Ascending

### GetVisitas
Local=true; Description=Praias visitadas, da visita mais recente para a mais antiga.; MaxRecords=2000
- Fonte: MinhasPraias
- Sort : Attribute=MinhasPraias.DataVisita; SortDirection=Sort.Descending
- Sort : Attribute=MinhasPraias.BeachName; SortDirection=Sort.Ascending

## Ações

### ScreenAction AbrirPraiaOnClick
_Procura a praia favorita na lista de praias e abre o detalhe._
- InputParameter **NomePraia**: Text
- InputParameter **Lat**: Text
- InputParameter **Long**: Text
- InputParameter **Distancia**: Decimal = -1 — Distância em km. -1 quando não se sabe.
- LocalVariable **Latitude**: Decimal
- LocalVariable **Longitude**: Decimal
#2 ATRIBUI [Coordenadas]
    Latitude = TextToDecimal(Lat)
    Longitude = TextToDecimal(Long)
#3 AGREGADO GetPraia Description=Os Ids mudam a cada sincronização, por isso procura pelo nome e pelas coordenadas, com cerca de 50 m de tolerância.; MaxRecords=1
    - Fonte: ListaPraias
    - Filtro: `ListaPraias.NomePraia = NomePraia`
    - Filtro: `ListaPraias.Latitude > Latitude - 0.0005 and ListaPraias.Latitude < Latitude + 0.0005`
    - Filtro: `ListaPraias.Longitude > Longitude - 0.0005 and ListaPraias.Longitude < Longitude + 0.0005`
#4 SE [Encontrada?] `not GetPraia.List.Empty`
  SIM:
    #5 NAVEGA → DetalhePraia(Distancia: DecimalToText(Round(Distancia, 3)), PraiaId: GetPraia.List.Current.ListaPraias.Id) 
  NÃO:
    #6 MENSAGEM : If(Client.AlreadySync, Traduzir("Esta praia já não está na lista. Atualize as praias em Informação."), Traduzir("A lista de praias não está no telefone. Sincronize as praias em Informação."))
    #7 FIM

### ScreenAction OnReady
_Lê a lista recebida por link, se houver. Depois atualiza as distâncias, mas só se o telefone já deu a posição antes. Assim este ecrã nunca pede a permissão do GPS sozinho._
#2 SE [Recebeu uma lista?] `Lista <> ""`
  SIM:
    #3 CHAMA LerListaRecebida = LerListaRecebida()
    #4 SE [Posição já conhecida?] `Client.UltimaLatitude <> 0 or Client.UltimaLongitude <> 0`
      SIM:
        #5 CHAMA AtualizarDistancias = AtualizarDistancias(Pedido: False)
        #6 FIM
      NÃO:
        #7 FIM
  NÃO:
    → vai para #4

### ScreenAction LerListaRecebida
_Reconhece as praias do link na lista deste telefone. Num telefone novo, vai primeiro buscar as praias ao servidor._
#2 ATRIBUI [A ler]
    RecebidasEstado = 1
#3 AGREGADO GetUmaPraia MaxRecords=1
    - Fonte: ListaPraias
#4 SE [Há praias no telefone?] `not GetUmaPraia.List.Empty`
  SIM:
    #5 AGREGADO GetTodasPraias 
        - Fonte: ListaPraias
    #6 AGREGADO GetFavoritasAtuais MaxRecords=2000
        - Fonte: PraiasFavoritas
    #7 JSONSerialize JSONPraias Data=GetTodasPraias.List; SerializeDefaultValues=true
    #8 JSONSerialize JSONFavoritas Data=GetFavoritasAtuais.List; SerializeDefaultValues=true
    #9 JAVASCRIPT ReconhecerPraias (Lista: Lista, Favoritas: JSONFavoritas.JSON, Praias: JSONPraias.JSON) → ficheiro js/screen_Favoritos__LerListaRecebida__ReconhecerPraias.js; saídas: Estado, Recebidas, Novas, Desconhecidas
    #10 JSONDeserialize RecebidasLidas DataType=List<PraiaRecebida>; JSONString=ReconhecerPraias.Recebidas
    #11 ATRIBUI [Lista recebida]
        Recebidas = RecebidasLidas.Data
        RecebidasNovas = ReconhecerPraias.Novas
        RecebidasDesconhecidas = ReconhecerPraias.Desconhecidas
        RecebidasEstado = ReconhecerPraias.Estado
    #12 FIM
  NÃO:
    #13 CHAMA AtualizarPraias = AtualizarPraias(Forcar: True)
    → vai para #5
EM CASO DE ERRO (eSpace.AllExceptions):
  #14 ExceptionHandler AllExceptions AbortTransaction=false; Exception=eSpace.AllExceptions
  #15 ATRIBUI [Não foi possível ler]
      RecebidasEstado = 4
  #16 FIM

### ScreenAction AtualizarDistancias
_Lê a posição atual e volta a calcular as distâncias às favoritas._
- InputParameter **Pedido**: Boolean — O utilizador pediu as distâncias. Só então se avisa quando a posição falha.
#2 CHAMA CheckLocationPlugin = CheckLocationPlugin()
#3 SE [Há GPS?] `CheckLocationPlugin.IsAvailable`
  SIM:
    #4 CHAMA GetLocation = GetLocation(MaximumAge: 60000, Timeout: 15000, EnableHighAccuracy: True, EnableLocationFallback: True)
    #5 SE [Posição lida?] `GetLocation.Success`
      SIM:
        #6 ATRIBUI [Posição]
            Client.UltimaLatitude = GetLocation.Location.Latitude
            Client.UltimaLongitude = GetLocation.Location.Longitude
        #7 REFRESH GetPraiasFavoritas
        #8 FIM
      NÃO:
        #9 SE [Foi pedido?] `Pedido`
          SIM:
            #10 MENSAGEM Warning: Traduzir("Não foi possível saber onde está. Verifique se a localização está ligada.")
            #11 FIM
          NÃO:
            #12 FIM
  NÃO:
    → vai para #9

### ScreenAction AbrirVisitaOnClick
_Procura a praia visitada na lista de praias e abre o detalhe. Se houver várias com o mesmo nome e PlaceId, escolhe a mais próxima da visita._
- InputParameter **NomePraia**: Text
- InputParameter **Codigo**: Text — PlaceId da praia.
- InputParameter **Lat**: Text
- InputParameter **Long**: Text
- LocalVariable **Latitude**: Decimal
- LocalVariable **Longitude**: Decimal
#2 ATRIBUI [Coordenadas]
    Latitude = TextToDecimal(Lat)
    Longitude = TextToDecimal(Long)
#3 AGREGADO GetPraia MaxRecords=1
    - Fonte: ListaPraias
    - CalculatedAttribute DistanciaAVisita: Value=(ListaPraias.Latitude - Latitude) * (ListaPraias.Latitude - Latitude) + (ListaPraias.Longitude - Longitude) * (ListaPraias.Longitude - Longitude)
    - Filtro: `ListaPraias.NomePraia = NomePraia and ListaPraias.PlaceId = Codigo`
    - Sort : Attribute=DistanciaAVisita; SortDirection=Sort.Ascending
#4 SE [Encontrada?] `not GetPraia.List.Empty`
  SIM:
    #5 NAVEGA → DetalhePraia(Distancia: DecimalToText(Round(If(Client.UltimaLatitude = 0 and Client.UltimaLongitude = 0, -1, Sqrt(Power((GetPraia.List.Current.ListaPraias.Latitude - Client.UltimaLatitude) * 111.32, 2) + Power((GetPraia.List.Current.ListaPraias.Longitude - Client.UltimaLongitude) * 87, 2))), 3)), PraiaId: GetPraia.List.Current.ListaPraias.Id) 
  NÃO:
    #6 MENSAGEM Warning: If(Client.AlreadySync, Traduzir("Esta praia já não está na lista. Atualize as praias em Informação."), Traduzir("A lista de praias não está no telefone. Sincronize as praias em Informação."))
    #7 FIM

### ScreenAction AdicionarRecebidasOnClick
_Junta aos favoritos as praias da lista recebida que ainda lá não estão._
#2 SE [Ainda por juntar?] `RecebidasEstado = 2`
  SIM:
    #3 CHAMA FecharListaRecebida = FecharListaRecebida()
    #4 PARA CADA [] em Recebidas
        #5 SE [Já é favorita?] `Recebidas.Current.JaFavorita`
          SIM:
            → vai para #4
          NÃO:
            #6 CHAMA CreatePraiasFavoritas = PraiasFavoritas.CreateAction(Source: { PraiasFavoritas: { Id: NullIdentifier(), Image: NullBinary(), Latitude: Recebidas.Current.Latitude, Longitude: Recebidas.Current.Longitude, BeachName: Recebidas.Current.NomePraia, GoogleRating: Recebidas.Current.Rating, GoogleVotes: Recebidas.Current.Votos, Fluvial: Recebidas.Current.Fluvial, BeachScore: Recebidas.Current.BeachScore } })
            → vai para #4
      DEPOIS:
    #7 ATRIBUI [Mostra as favoritas]
        VerVisitadas = False
    #8 REFRESH GetPraiasFavoritas
    #9 MENSAGEM Success: If(RecebidasNovas = 1, Traduzir("1 praia adicionada aos favoritos"), RecebidasNovas + Traduzir(" praias adicionadas aos favoritos"))
    #10 FIM
  NÃO:
    #11 FIM

### ScreenAction FecharListaRecebida
_Fecha o cartão da lista recebida e tira-a do endereço._
#2 ATRIBUI [Fecha o cartão]
    RecebidasEstado = 0
#3 JAVASCRIPT EsquecerLista (Lista: Lista) → ficheiro js/screen_Favoritos__FecharListaRecebida__EsquecerLista.js; saídas: 
#4 FIM

### ScreenAction AnularRemocaoOnClick
_Volta a pôr nos favoritos a última praia removida._
#2 SE [Ainda por anular?] `MostrarAnular`
  SIM:
    #3 ATRIBUI [Esconder a barra]
        MostrarAnular = False
    #4 CHAMA CreatePraiasFavoritas = PraiasFavoritas.CreateAction(Source: { PraiasFavoritas: { Id: NullIdentifier(), Image: PraiaRemovida.Image, Latitude: PraiaRemovida.Latitude, Longitude: PraiaRemovida.Longitude, BeachName: PraiaRemovida.BeachName, GoogleRating: PraiaRemovida.GoogleRating, GoogleVotes: PraiaRemovida.GoogleVotes, Fluvial: PraiaRemovida.Fluvial, BeachScore: PraiaRemovida.BeachScore } })
    #5 REFRESH GetPraiasFavoritas
    #6 FIM
  NÃO:
    #7 FIM
EM CASO DE ERRO (eSpace.AllExceptions):
  #8 ExceptionHandler AllExceptions AbortTransaction=false; Exception=eSpace.AllExceptions
  #9 ATRIBUI [Volta a mostrar a barra]
      MostrarAnular = True
  #10 MENSAGEM Error: Traduzir("Não foi possível guardar a alteração. Tente de novo.")
  #11 FIM

### ScreenAction AoRegressar
_Volta a ler o tempo de agora em cada favorita._
#2 CHAMA LerTempoFavoritas = LerTempoFavoritas()
#3 FIM

### ScreenAction LerTempoFavoritas
_Escreve em cada favorita o tempo de agora. Sem internet, a lista fica como está. Só envia as coordenadas das praias._
- LocalVariable **Coordenadas**: List<TempoDaPraia> — Só as coordenadas das favoritas. A distância tem casas decimais a mais para passar a JSON.
#2 SE [Há favoritas?] `not GetPraiasFavoritas.List.Empty`
  SIM:
    #3 ATRIBUI [Só as coordenadas]
        Coordenadas = GetPraiasFavoritas.List mapTo { Latitude: PraiasFavoritas.Latitude, Longitude: PraiasFavoritas.Longitude }
    #4 JSONSerialize JSONFavoritas Data=Coordenadas; SerializeDefaultValues=true
    #5 JAVASCRIPT PedirTempoFavoritas (Lingua: GetCurrentLocale(), Praias: JSONFavoritas.JSON) — Nunca falha: sem internet ou sem resposta em 8 segundos, devolve o tempo vazio. → ficheiro js/screen_Favoritos__LerTempoFavoritas__PedirTempoFavoritas.js; saídas: Tempos
    #6 JSONDeserialize TemposLidos DataType=List<TempoDaPraia>; JSONString=PedirTempoFavoritas.Tempos
    #7 PARA CADA [Cada favorita] em GetPraiasFavoritas.List
        #8 CHAMA TempoDesta = ListFilter(SourceList: TemposLidos.Data, Condition: Latitude = GetPraiasFavoritas.List.Current.PraiasFavoritas.Latitude and Longitude = GetPraiasFavoritas.List.Current.PraiasFavoritas.Longitude)
        #9 ATRIBUI [Tempo]
            GetPraiasFavoritas.List.Current.TempoAgora = If(TempoDesta.FilteredList.Empty, "", TempoDesta.FilteredList.Current.Tempo)
        → vai para #7
      DEPOIS:
    #10 FIM
  NÃO:
    #11 FIM
EM CASO DE ERRO (eSpace.AllExceptions):
  #12 ExceptionHandler AllExceptions AbortTransaction=false; Exception=eSpace.AllExceptions
  #13 FIM

### ScreenAction DeleteBeachOnClick
#2 ATRIBUI [Guardar para anular]
    PraiaRemovida = GetPraiasFavoritas.List.Current.PraiasFavoritas
#3 CHAMA Delete_PraiasFavorita = Delete_PraiasFavorita(MinhasPraiasId: GetPraiasFavoritas.List.Current.PraiasFavoritas.Id)
#4 SE [Removida?] `Delete_PraiasFavorita.Output.IsSuccess`
  SIM:
    #5 ATRIBUI [Oferecer anular]
        MostrarAnular = True
    #6 REFRESH GetPraiasFavoritas
    #7 FIM
  NÃO:
    #8 MENSAGEM Error: Traduzir("Não foi possível remover a praia dos favoritos")
    #9 FIM

### ScreenAction FecharAnularOnClick
_Esconde a barra sem anular a remoção._
#2 ATRIBUI [Esconder a barra]
    MostrarAnular = False
#3 FIM

### ScreenAction GetPraiasFavoritasOnAfterFetch
_Junta a cada favorita a qualidade da água e se a avaliação está por confirmar, que vêm da lista de praias, e a distância à última posição conhecida. Se a praia já não estiver na lista, a avaliação fica por confirmar. Sem lista no telefone (depois de um Reset), mostra a que ficou guardada._
- LocalVariable **Latitude**: Decimal
- LocalVariable **Longitude**: Decimal
#2 AGREGADO GetPraias Description=Lê as praias antes do ciclo. Uma consulta dentro do ciclo dava tempo a que a lista fosse recarregada a meio (erro List was redefined while being iterated). PraiaDesta procura como AbrirPraiaOnClick: nome e coordenadas, com cerca de 50 m de tolerância.
    - Fonte: ListaPraias
#3 PARA CADA [Cada favorita] em GetPraiasFavoritas.List
    #4 ATRIBUI [Coordenadas]
        Latitude = TextToDecimal(GetPraiasFavoritas.List.Current.PraiasFavoritas.Latitude)
        Longitude = TextToDecimal(GetPraiasFavoritas.List.Current.PraiasFavoritas.Longitude)
    #5 CHAMA PraiaDesta = ListFilter(Condition: ListaPraias.NomePraia = GetPraiasFavoritas.List.Current.PraiasFavoritas.BeachName and ListaPraias.Latitude > Latitude - 0.0005 and ListaPraias.Latitude < Latitude + 0.0005 and ListaPraias.Longitude > Longitude - 0.0005 and ListaPraias.Longitude < Longitude + 0.0005, SourceList: GetPraias.List)
    #6 ATRIBUI [Água, avaliação e distância]
        GetPraiasFavoritas.List.Current.Qualidade = If(PraiaDesta.FilteredList.Empty, "", If(PraiaDesta.FilteredList.Current.ListaPraias.ClasseDeQualidade = "", "sem dados", PraiaDesta.FilteredList.Current.ListaPraias.ClasseDeQualidade))
        GetPraiasFavoritas.List.Current.Distancia = If(Client.UltimaLatitude = 0 and Client.UltimaLongitude = 0, -1, Sqrt(Power((Latitude - Client.UltimaLatitude) * 111.32, 2) + Power((Longitude - Client.UltimaLongitude) * 87, 2)))
        GetPraiasFavoritas.List.Current.PorConfirmar = If(PraiaDesta.FilteredList.Empty, If(Client.AlreadySync, 1, 0), If(AvaliacaoPorConfirmar(PraiaDesta.FilteredList.Current.ListaPraias.PlaceId), 1, 0))
    → vai para #3
  DEPOIS:
#7 CHAMA LerTempoFavoritas = LerTempoFavoritas()
#8 FIM

### ScreenAction NavigateGPSOnClick
_Navigates to the Google Maps location_
- InputParameter **Lat**: Text
- InputParameter **Long**: Text
#2 NAVEGA → RedirectToURL(URL: "https://www.google.com/maps?q=" + Lat  + ","  +  Long) 

### ScreenAction OnScrollEnding
- LocalVariable **IncrementRecords**: Integer = 20
#2 SE [IsDataFetched?] `GetPraiasFavoritas.IsDataFetched`
  SIM:
    #3 SE [] `GetPraiasFavoritas.List.Length >= MaxRecords - IncrementRecords`
      SIM:
        #4 ATRIBUI [MaxRecords += IncrementRecords]
            MaxRecords = MaxRecords + IncrementRecords
        #5 REFRESH GetPraiasFavoritas
        #6 FIM
      NÃO:
        #7 FIM
  NÃO:
    #8 FIM
NOTA: Avoid calls after all data is fetched.

### ScreenAction PartilharFavoritasOnClick
_Abre a partilha do telefone com um link que leva as praias favoritas. Se o telefone não tiver partilha, copia o link. Nada passa por um servidor._
#2 AGREGADO GetTodasFavoritas MaxRecords=2000
    - Fonte: PraiasFavoritas
    - Sort : Attribute=PraiasFavoritas.BeachName; SortDirection=Sort.Ascending
#3 JSONSerialize JSONTodas Data=GetTodasFavoritas.List; SerializeDefaultValues=true
#4 JAVASCRIPT PartilharLista (Praias: JSONTodas.JSON, Lingua: GetCurrentLocale()) → ficheiro js/screen_Favoritos__PartilharFavoritasOnClick__PartilharLista.js; saídas: Copiado, Falhou, Levou
#5 SE [Link copiado?] `PartilharLista.Copiado`
  SIM:
    #6 MENSAGEM Success: Traduzir("Link copiado, com ") + PartilharLista.Levou + If(PartilharLista.Levou = 1, Traduzir(" praia"), Traduzir(" praias"))
    #7 FIM
  NÃO:
    #8 SE [Falhou?] `PartilharLista.Falhou`
      SIM:
        #9 MENSAGEM Error: Traduzir("Não foi possível partilhar as favoritas")
        #10 FIM
      NÃO:
        #11 FIM

### ScreenAction RemoverVisitaOnClick
- InputParameter **VisitaId**: MinhasPraias.Id
#2 CHAMA DeleteMinhasPraias = MinhasPraias.DeleteAction(Id: VisitaId)
#3 REFRESH GetVisitas
#4 MENSAGEM Success: Traduzir("Visita removida")
#5 FIM

## Árvore de widgets
- Block Layout
  - Placeholder #Bottom
    - If {Condition=MostrarAnular}
      SIM:
        - Container #BarraAnular {CustomStyle=position: absolute; left: 12px; right: 12px; bottom: 100%; width: auto; margin-bottom: 12px; display: flex; align-items: center; gap: 4px; padding-left: 16px; border-radius: 8px; font-size: 14px; background-color: var(--barra-fundo); color: #ffffff; box-shadow: 0 4px 12px rgba(0,0,0,.25);}
            @role = "status"
          - Expression {CustomStyle=flex: 1 1 0; min-width: 0; padding: 12px 0; text-align: left;; Value=PraiaRemovida.BeachName + Traduzir(" foi removida")}
          - Link #Anular
              ⚡OnClick → AnularRemocaoOnClick()
              @style = "padding: 12px; font-weight: bold; color: #74c0fc;"
            - Text "Anular"
          - Link #FecharAnular
              ⚡OnClick → FecharAnularOnClick()
              @aria-label = Traduzir("Fechar")
              @style = "padding: 12px 16px 12px 8px; color: #ffffff;"
            - Icon {Icon=times; IconSize=NRWidgets.IconSize.FontSize}
    - Block BottomBar (ActiveItem: 1)
  - Placeholder #Title
    - Text "As minhas praias"
  - Placeholder #HeaderRight
    - Link
        ⚡OnClick → Pesquisar()
        @aria-label = Traduzir("Ir para a pesquisa")
      - Icon {Icon=search}
  - Placeholder #Content
    - If {Condition=RecebidasEstado > 0}
      SIM:
        - Container #ListaRecebida {CustomStyle=width: auto; margin: 16px 16px 0 16px; padding: 16px; text-align: left; background-color: var(--cartao); border: 2px solid var(--color-primary); border-radius: 12px;}
            @role = "region"
            @aria-label = Traduzir("Lista de praias recebida")
          - Expression #TituloRecebida {CustomStyle=display: block; font-size: 16px;; Style="bold"; Value=If(RecebidasEstado = 1, Traduzir("A ler a lista de praias que recebeu…"), If(RecebidasEstado = 2, Traduzir("Recebeu uma lista com ") + Recebidas.Length + If(Recebidas.Length = 1, Traduzir(" praia"), Traduzir(" praias")), Traduzir("Não foi possível ler a lista que recebeu")))}
          - If {Condition=RecebidasEstado = 2}
            SIM:
              - List #ListaDasRecebidas {AnimateItems=false; CustomStyle=margin-top: 12px; max-height: 260px; overflow-y: auto; -webkit-overflow-scrolling: touch;; Source=Recebidas}
                  @disable-virtualization = True
                - Container #PraiaDaLista {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 8px 0; margin: 0; font-size: 14px; border: 0; border-top: 1px solid var(--color-neutral-3); border-radius: 0;}
                  - Expression {Value=Recebidas.Current.NomePraia}
                  - If {Condition=Recebidas.Current.JaFavorita}
                    SIM:
                      - Container {CustomStyle=flex: 0 0 auto; width: auto; margin-left: 0; color: var(--color-neutral-7);}
                        - Text "já é favorita"
              - If {Condition=RecebidasDesconhecidas > 0}
                SIM:
                  - Expression {CustomStyle=display: block; margin-top: 8px; margin-left: 0; font-size: 13px; color: var(--color-neutral-7);; Value=If(RecebidasDesconhecidas = 1, Traduzir("Outra praia do link já não existe na lista do WaveSpot."), Traduzir("Outras ") + RecebidasDesconhecidas + Traduzir(" praias do link já não existem na lista do WaveSpot."))}
              - If {Condition=RecebidasNovas > 0}
                SIM:
                  - Container {CustomStyle=display: flex; flex-wrap: wrap; gap: 8px; margin-top: 12px;}
                    - Button #AdicionarRecebidas {CustomStyle=flex: 1 1 auto; margin-left: 0;; Style="btn btn-primary"}
                        ⚡OnClick → AdicionarRecebidasOnClick()
                      - Expression {Value=Traduzir("Adicionar ") + RecebidasNovas + If(RecebidasNovas = 1, Traduzir(" praia"), Traduzir(" praias")) + Traduzir(" aos favoritos")}
                    - Button #AgoraNao {CustomStyle=flex: 1 1 auto; margin-left: 0;}
                        ⚡OnClick → FecharListaRecebida()
                      - Text "Agora não"
                NÃO:
                  - Container {CustomStyle=margin-top: 12px; font-size: 14px;}
                    - Text "Já estão todas nos seus favoritos."
                  - Container {CustomStyle=margin-top: 12px;}
                    - Button #FecharRecebida {Style="btn full-width"}
                        ⚡OnClick → FecharListaRecebida()
                      - Text "Fechar"
            NÃO:
              - If {Condition=RecebidasEstado > 2}
                SIM:
                  - Expression {CustomStyle=display: block; margin-top: 8px; margin-left: 0; font-size: 14px;; Value=If(RecebidasEstado = 4, Traduzir("As praias ainda não estão neste telefone. Precisa de internet da primeira vez."), Traduzir("O link está incompleto. Peça a quem o enviou que o partilhe outra vez."))}
                  - Container {CustomStyle=display: flex; flex-wrap: wrap; gap: 8px; margin-top: 12px;}
                    - If {Condition=RecebidasEstado = 4}
                      SIM:
                        - Button #TentarRecebida {CustomStyle=flex: 1 1 auto; margin-left: 0;; Style="btn btn-primary"}
                            ⚡OnClick → LerListaRecebida()
                          - Text "Tentar de novo"
                    - Button #FecharFalhada {CustomStyle=flex: 1 1 auto; margin-left: 0;}
                        ⚡OnClick → FecharListaRecebida()
                      - Text "Fechar"
    - Container #EscolherLista {Style="margin-top-base text-align-center"}
      - ButtonGroup #FavoritasOuVisitadas {Variable=VerVisitadas}
        - ButtonGroupItem #VerFavoritas {Value=False}
          - Text "Favoritas"
        - ButtonGroupItem #VerAsVisitadas {Value=True}
          - Text "Visitadas"
    - If {Animate=true; Condition=not GetPraiasFavoritas.List.Empty}
      SIM:
        - If {Condition=not VerVisitadas}
          SIM:
            - Container {CustomStyle=text-align: center;; Style="margin-top-base"}
              - Button #PartilharFavoritas {Style="btn btn-small"}
                  ⚡OnClick → PartilharFavoritasOnClick()
                - Text "Partilhar as favoritas"
        - If {Condition=not VerVisitadas and Client.UltimaLatitude = 0 and Client.UltimaLongitude = 0}
          SIM:
            - Container {CustomStyle=text-align: center;; Style="margin-top-base"}
              - Link #MostrarDistancias
                  ⚡OnClick → AtualizarDistancias(Pedido: True)
                - Text "Mostrar a distância a cada praia"
        - Container {Animate=true; CustomStyle=text-align: left;; Style="margin-top-base"; Visible=not VerVisitadas; VisibleWasExpression=true}
          - List {Source=GetPraiasFavoritas.List}
              ⚡OnScrollEnding → OnScrollEnding()
            - ListItem #ListItem1 {ExpandedInWebEditor=true}
                ⇄ LeftActions (desliza o cartão para a direita; deslizar até ao fim dispara logo): Icon trash, title=Traduzir("Remover") → DeleteBeachOnClick()
                ⇄ RightActions (desliza o cartão para a esquerda; deslizar até ao fim dispara logo): Icon map-marker, title=Traduzir("Navegar para Google Maps") → NavigateGPSOnClick(Lat, Long da favorita)
                ⚡OnClick → AbrirPraiaOnClick(NomePraia: GetPraiasFavoritas.List.Current.PraiasFavoritas.BeachName, Distancia: GetPraiasFavoritas.List.Current.Distancia, Long: GetPraiasFavoritas.List.Current.PraiasFavoritas.Longitude, Lat: GetPraiasFavoritas.List.Current.PraiasFavoritas.Latitude)
                @tabindex = "0"
                @role = "link"
              - Container {Style="image-container"; Width=4 col}
                - If {Condition=GetPraiasFavoritas.List.Current.PraiasFavoritas.Fluvial = 1}
                  SIM:
                    - Image {Image=PraiaFluvialdeFozdEguaemPiodao_municipioarganil; Style="img-circle"; Width=(fill parent)}
                  NÃO:
                    - Image {Image=x643; Style="img-circle"; Width=(fill parent)}
              - Container {Width=8 col}
                - Expression {CustomStyle=font-size: 16px;; Style="bold margin-top-base"; Value=GetPraiasFavoritas.List.Current.PraiasFavoritas.BeachName; Width=(fill parent)}
                - Expression {CustomStyle=font-size: 14px;; Style="margin-top-s bold text-primary"; Value="BeachScore: " + If(GetPraiasFavoritas.List.Current.PorConfirmar = 1, Traduzir("por confirmar"), FormatDecimal(GetPraiasFavoritas.List.Current.PraiasFavoritas.BeachScore, 2, Traduzir(","), "")) + If(GetPraiasFavoritas.List.Current.Distancia >= 0, Traduzir(" · a ") + FormatDecimal(GetPraiasFavoritas.List.Current.Distancia, 1, Traduzir(","), "") + " km", ""); Width=(fill parent)}
                - Expression {CustomStyle=font-size: 14px;; Style="margin-top-s"; Value=If(GetPraiasFavoritas.List.Current.PraiasFavoritas.Fluvial = 1, Traduzir("Praia fluvial"), Traduzir("Praia de mar")) + If(GetPraiasFavoritas.List.Current.Qualidade = "", "", Traduzir(" · Água: ") + Traduzir(GetPraiasFavoritas.List.Current.Qualidade)); Width=(fill parent)}
                - Container {CustomStyle=text-align: left;; Style="margin-top-s"}
                  - Expression {CustomStyle=font-size: 14px;; Value=If(GetPraiasFavoritas.List.Current.PorConfirmar = 1, Traduzir("Avaliação por confirmar"), Traduzir("Avaliação: ") + FormatDecimal(GetPraiasFavoritas.List.Current.PraiasFavoritas.GoogleRating, 1, Traduzir(","), "") + " · " + GetPraiasFavoritas.List.Current.PraiasFavoritas.GoogleVotes + If(GetPraiasFavoritas.List.Current.PraiasFavoritas.GoogleVotes = 1, Traduzir(" voto"), Traduzir(" votos")))}
                - If {Condition=GetPraiasFavoritas.List.Current.TempoAgora <> ""}
                  SIM:
                    - Container #TempoDaFavorita {CustomStyle=text-align: left; margin-left: 0; font-size: 14px;; Style="margin-top-s"}
                      - Expression {Value=Traduzir("Agora: ") + GetPraiasFavoritas.List.Current.TempoAgora}
        - If {Condition=GetPraiasFavoritas.IsDataFetched or GetPraiasFavoritas.List.Empty}
          NÃO:
            - Container {Style="list-updating"}
      NÃO:
        - Container {Animate=true; CustomStyle=text-align: center;; Style="margin-top-base"; Visible=not VerVisitadas; VisibleWasExpression=true}
          - Text "Ainda não adicionou nenhuma praia aos favoritos"
    - If {Condition=VerVisitadas}
      SIM:
        - If {Condition=GetVisitas.List.Empty}
          SIM:
            - Container #SemVisitas {Style="margin-top-base padding-x-base text-align-center"}
              - Text "Ainda não marcou nenhuma praia como visitada. Abra uma praia e toque em “Já visitei esta praia”."
          NÃO:
            - Container #Visitadas {Style="margin-top-base margin-bottom-base padding-x-base"}
              - List #ListaVisitas {AnimateItems=false; Source=GetVisitas.List}
                  @disable-virtualization = True
                - Container {CustomStyle=display: flex; align-items: center; margin-bottom: 8px; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
                  - Link #AbrirVisita
                      ⚡OnClick → AbrirVisitaOnClick(Lat: GetVisitas.List.Current.MinhasPraias.Latitude, Codigo: GetVisitas.List.Current.MinhasPraias.PlaceId, Long: GetVisitas.List.Current.MinhasPraias.Longitude, NomePraia: GetVisitas.List.Current.MinhasPraias.BeachName)
                      @style = "flex: 1 1 0; min-width: 0; padding: 12px 0 12px 16px; color: var(--color-neutral-9); font-weight: normal; text-align: left;"
                    - Expression {CustomStyle=display: block; font-size: 16px;; Style="bold"; Value=GetVisitas.List.Current.MinhasPraias.BeachName}
                    - Expression {CustomStyle=display: block; margin-top: 4px; margin-left: 0; font-size: 14px; color: var(--color-neutral-7);; Value=If(GetVisitas.List.Current.MinhasPraias.Fluvial = 1, Traduzir("Praia fluvial"), Traduzir("Praia de mar")) + Traduzir(" · visitada em ") + FormatDateTime(GetVisitas.List.Current.MinhasPraias.DataVisita, "dd/MM/yyyy")}
                    - If {Condition=GetVisitas.List.Current.MinhasPraias.Nota <> ""}
                      SIM:
                        - Expression {CustomStyle=display: block; margin-top: 8px; margin-left: 0; font-size: 14px; white-space: pre-wrap; overflow-wrap: anywhere;; Value=GetVisitas.List.Current.MinhasPraias.Nota}
                  - Link #RemoverVisita {ConfirmationMessage=Traduzir("Remover esta visita e a nota?")}
                      ⚡OnClick → RemoverVisitaOnClick(VisitaId: GetVisitas.List.Current.MinhasPraias.Id)
                      @style = "padding: 16px;"
                      @aria-label = Traduzir("Remover a visita a ") + GetVisitas.List.Current.MinhasPraias.BeachName
                    - Icon {Icon=trash; Style="icon text-error"}
    - Block VigiarRegresso #VigiarRegresso
        ⚡AoRegressar → AoRegressar()
