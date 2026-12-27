# Screen DetalhePraia

Detalhe de uma praia. Usa os dados guardados no telefone, por isso funciona sem internet. Também abre a partir de um link partilhado: se a praia não estiver no telefone, vai buscá-la ao servidor.

Propriedades: Title="Detalhe da praia"; OnInitialize=OnInitialize

## Parâmetros e variáveis
- InputParameter **PraiaId**: ListaPraias.Id = NullIdentifier() — Praia a mostrar. Vazio quando se abre a partir de um link partilhado, porque o Id muda de telefone para telefone.
- InputParameter **Distancia**: Text = "" — Distância em km. Texto, porque um número inválido no endereço deixava o ecrã em branco: usar DistanciaKm.
- InputParameter **Nome**: Text — Nome da praia num link partilhado.
- InputParameter **Codigo**: Text — PlaceId da praia num link partilhado. Vai com o nome porque há praias que partilham o mesmo PlaceId.
- InputParameter **Lat**: Text = "" — Latitude da praia, nos links partilhados. Texto, porque um número inválido no endereço deixava o ecrã em branco: usar LatDoLink.
- InputParameter **Lon**: Text = "" — Longitude da praia, nos links partilhados. Texto, porque um número inválido no endereço deixava o ecrã em branco: usar LonDoLink.
- InputParameter **DistanciaDe**: Text — Localidade a partir da qual se mediu a distância. Vazio quando é a posição do utilizador. Só é mostrada se for a última localidade pesquisada neste telefone, para um link não poder mostrar outro texto.
- LocalVariable **Pronta**: Boolean — A praia e o seu estado já foram lidos.
- LocalVariable **EhFavorita**: Boolean — A praia está nos favoritos.
- LocalVariable **FavoritaId**: PraiasFavoritas.Id — Registo da praia nos favoritos, quando existe.
- LocalVariable **Tranquila**: Boolean — Praia tranquila, com a mesma regra do ecrã Pesquisar.
- LocalVariable **SemRede**: Boolean — Sem internet: o fundo do mapa pode não aparecer.
- LocalVariable **NaoEncontrada**: Boolean = False — A praia não está no telefone nem no servidor.
- LocalVariable **VeioDoServidor**: Boolean = False — A praia não estava no telefone e foi lida no servidor.
- LocalVariable **Tempo**: TempoPraia — Tempo e mar de hoje nesta praia.
- LocalVariable **TempoEstado**: Integer = 0 — 0 por pedir, 1 a ler, 2 lido, 3 não foi possível ler.
- LocalVariable **JaVisitada**: Boolean — O utilizador já marcou esta praia como visitada.
- LocalVariable **VisitaId**: MinhasPraias.Id — Registo da visita, quando existe.
- LocalVariable **DataVisita**: Date
- LocalVariable **NotaVisita**: Text
- LocalVariable **AEditarVisita**: Boolean = False — O formulário da visita está aberto.
- LocalVariable **NovaData**: Date — Data no formulário, antes de guardar.
- LocalVariable **NovaNota**: Text — Nota no formulário, antes de guardar.
- LocalVariable **PorConfirmar**: Boolean — A avaliação e o BeachScore podem ser de outra praia, porque há praias distantes com o mesmo código do Google.
- LocalVariable **Dias**: List<DiaPrevisto> — Previsão para 7 dias, a começar hoje.
- LocalVariable **PorHoras**: PrevisaoPorHoras — Tempo hora a hora de hoje e de amanhã.
- LocalVariable **HorasVisiveis**: HorasDoDia — O dia que está no cartão Melhor hora para ir: hoje ou amanhã.
- LocalVariable **VerAmanha**: Boolean = False — O cartão Melhor hora para ir mostra amanhã. Passa sozinho a amanhã quando hoje já não há horas de sol.
- LocalVariable **Ondas**: PrevisaoDasOndas — Ondas de hoje e de amanhã, hora a hora.
- LocalVariable **OndasVisiveis**: OndasDoDia — Ondas do dia escolhido no cartão.
- LocalVariable **OndasAmanha**: Boolean = False — Mostra as ondas de amanhã em vez das de hoje.
- LocalVariable **Avisos**: List<AvisoIPMA> — Avisos do IPMA para a zona da praia, do mais grave para o menos grave.
- LocalVariable **AvisosResumo**: Text — Quantos avisos há, ou que não foi possível vê-los.
- LocalVariable **AvisosZona**: Text — Zona de aviso da praia, por exemplo distrito de Faro.
- LocalVariable **AGuardarFavorita**: Boolean = False — True enquanto guarda a favorita, para o segundo toque não a repetir.
- LocalVariable **AGuardarVisita**: Boolean = False — True enquanto guarda a visita, para o segundo toque não a repetir.
- LocalVariable **DistanciaKm**: Decimal = -1 — Distância já verificada, em km. -1 quando não se sabe.
- LocalVariable **LatDoLink**: Decimal — Latitude do link já verificada. 0 quando o link não a traz ou é inválida.
- LocalVariable **LonDoLink**: Decimal — Longitude do link já verificada. 0 quando o link não a traz ou é inválida.
- LocalVariable **CheiaPertoNoServidor**: Boolean — O servidor diz que há uma praia muito procurada a menos de 500 m. Só conta quando a praia veio do servidor.
- LocalVariable **CodigoRepetidoNoServidor**: Boolean — O servidor diz que outra praia tem o mesmo PlaceId. Só conta quando a praia veio do servidor.

## Agregados do ecrã (leem do armazenamento local se Local=true)
### GetPraia
Local=true; MaxRecords=1
- Fonte: ListaPraias
- Filtro: `ListaPraias.Id = PraiaId or (Nome <> "" and ListaPraias.NomePraia = Nome and ListaPraias.PlaceId = Codigo   and ((LatDoLink = 0 and LonDoLink = 0) or (ListaPraias.Latitude > LatDoLink - 0.05 and ListaPraias.Latitude < LatDoLink + 0.05 and ListaPraias.Longitude > LonDoLink - 0.05 and ListaPraias.Longitude < LonDoLink + 0.05)))`

### GetPraiasPerto
Local=true; Description=As 5 praias guardadas no telefone mais perto desta, até 50 km. O 2500 é 50 km ao quadrado.; Fetch=DataSourceFetch.OnDemand; MaxRecords=5
- Fonte: ListaPraias
- CalculatedAttribute DistanciaQuadrado: Value='(ListaPraias.Latitude - GetPraia.List.Current.ListaPraias.Latitude) * 111.32 * (ListaPraias.Latitude - GetPraia.List.Current.ListaPraias.Latitude) * 111.32\n+ (ListaPraias.Longitude - GetPraia.List.Current.ListaPraias.Longitude) * 87 * (ListaPraias.Longitude - GetPraia.List.Current.ListaPraias.Longitude) * 87'
- Filtro: `DistanciaQuadrado <= 2500`
- Filtro: `ListaPraias.Id <> GetPraia.List.Current.ListaPraias.Id`
- Sort : Attribute=DistanciaQuadrado; SortDirection=Sort.Ascending

## Ações

### ScreenAction AoRegressar
_Volta a ler o tempo e os avisos. O tempo de outro dia deixa logo de aparecer._
- InputParameter **DiasPassados**: Integer
#2 SE [Há praia?] `not GetPraia.List.Empty`
  SIM:
    #3 ATRIBUI [Esquece o tempo de outro dia]
        TempoEstado = If(DiasPassados > 0, 0, TempoEstado)
    #4 CHAMA LerTempo = LerTempo()
    #5 FIM
  NÃO:
    #6 FIM

### ScreenAction OnInitialize
_Os links partilhados antes de os nomes serem corrigidos ainda trazem o nome antigo._
#2 ATRIBUI [Nome certo]
    Nome = CorrigirNome(Nome)
#3 ATRIBUI [Verificar o que veio no link]
    DistanciaKm = If((DistanciaDe = "" or DistanciaDe = Client.PesquisaLocalidade) and TextToDecimalValidate(Distancia) and TextToDecimal(Distancia) <= 40000, TextToDecimal(Distancia), -1)
    DistanciaDe = If(DistanciaDe = Client.PesquisaLocalidade, DistanciaDe, "")
    LatDoLink = If(TextToDecimal(Lat) <> 0 and TextToDecimal(Lon) <> 0 and Abs(TextToDecimal(Lat)) <= 90 and Abs(TextToDecimal(Lon)) <= 180, TextToDecimal(Lat), 0)
    LonDoLink = If(LatDoLink = 0, 0, TextToDecimal(Lon))
#4 FIM

### ScreenAction LerTempo
_Lê no Open-Meteo o tempo de hoje, o nascer e o pôr do sol, as horas de hoje e de amanhã, a previsão para 7 dias e, nas praias de mar, as ondas, a água e as marés. Só envia as coordenadas da praia. Ao mesmo tempo lê os avisos do IPMA._
#2 ATRIBUI [A ler]
    TempoEstado = If(TempoEstado = 2, 2, 1)
#3 JAVASCRIPT LerAvisosSemEsperar () — Começa a ler os avisos do IPMA e segue logo para o tempo. Assim um não espera pelo outro. → ficheiro js/screen_DetalhePraia__LerTempo__LerAvisosSemEsperar.js; saídas: 
#4 JAVASCRIPT PedirTempo (Longitude: GetPraia.List.Current.ListaPraias.Longitude, Lingua: GetCurrentLocale(), Latitude: GetPraia.List.Current.ListaPraias.Latitude, Mar: GetPraia.List.Current.ListaPraias.Fluvial <> 1) — Nunca falha: sem internet ou sem resposta em 8 segundos, devolve Lido a False. → ficheiro js/screen_DetalhePraia__LerTempo__PedirTempo.js; saídas: Lido, Agora, MinimaMaxima, Vento, IndiceUV, Ondas, Agua, MareCheia, MareVazia, Dias, Horas, NascerSol, PorSol, Surf
#5 SE [Falhou, mas há o de hoje?] `not PedirTempo.Lido and TempoEstado = 2`
  SIM:
    #6 FIM
  NÃO:
    #7 JSONDeserialize DiasLidos DataType=List<DiaPrevisto>; JSONString=PedirTempo.Dias
    #8 JSONDeserialize HorasLidas DataType=PrevisaoPorHoras; JSONString=PedirTempo.Horas
    #9 JSONDeserialize OndasLidas DataType=PrevisaoDasOndas; JSONString=PedirTempo.Surf
    #10 ATRIBUI [Tempo e mar]
        Tempo.Agora = PedirTempo.Agora
        Tempo.MinimaMaxima = PedirTempo.MinimaMaxima
        Tempo.Vento = PedirTempo.Vento
        Tempo.IndiceUV = PedirTempo.IndiceUV
        Tempo.Ondas = PedirTempo.Ondas
        Tempo.Agua = PedirTempo.Agua
        TempoEstado = If(PedirTempo.Lido, 2, 3)
        Tempo.MareCheia = PedirTempo.MareCheia
        Tempo.MareVazia = PedirTempo.MareVazia
        Dias = DiasLidos.Data
        PorHoras = HorasLidas.Data
        VerAmanha = HorasLidas.Data.Hoje.Horas.Empty
        Tempo.NascerSol = PedirTempo.NascerSol
        Tempo.PorSol = PedirTempo.PorSol
        Ondas = OndasLidas.Data
        OndasAmanha = OndasLidas.Data.Hoje.Horas.Empty
    #11 CHAMA MostrarHoras = MostrarHoras()
    #12 CHAMA MostrarOndas = MostrarOndas()
    #13 FIM

### ScreenAction MostrarHoras
_Põe no cartão as horas do dia escolhido e desliza a lista até ao melhor período._
#2 SE [Amanhã?] `VerAmanha`
  SIM:
    #3 ATRIBUI [Amanhã]
        HorasVisiveis = PorHoras.Amanha
    #4 JAVASCRIPT DeslizarAteAoPeriodo () — A lista só está no ecrã depois de a ação acabar, por isso espera um pouco. → ficheiro js/screen_DetalhePraia__MostrarHoras__DeslizarAteAoPeriodo.js; saídas: 
    #5 FIM
  NÃO:
    #6 ATRIBUI [Hoje]
        HorasVisiveis = PorHoras.Hoje
    → vai para #4

### ScreenAction MostrarOndas
_Põe no cartão das ondas as horas do dia escolhido._
#2 SE [Amanhã?] `OndasAmanha`
  SIM:
    #3 ATRIBUI [Amanhã]
        OndasVisiveis = Ondas.Amanha
    #4 FIM
  NÃO:
    #5 ATRIBUI [Hoje]
        OndasVisiveis = Ondas.Hoje
    #6 FIM

### ScreenAction CancelarVisitaOnClick
#2 ATRIBUI [Fechar formulário]
    AEditarVisita = False
#3 FIM

### ScreenAction EditarVisitaOnClick
_Abre o formulário da visita. Uma visita nova começa com a data de hoje._
#2 ATRIBUI [Abrir formulário]
    NovaData = If(JaVisitada, DataVisita, CurrDate())
    NovaNota = If(JaVisitada, NotaVisita, "")
    AEditarVisita = True
#3 FIM

### ScreenAction FavoritoOnClick
_Adiciona a praia aos favoritos ou, se já lá estiver, remove-a._
#2 SE [Ainda a guardar?] `AGuardarFavorita`
  SIM:
    #3 FIM
  NÃO:
    #4 ATRIBUI [Um toque de cada vez]
        AGuardarFavorita = True
    #5 SE [Já é favorita?] `EhFavorita`
      SIM:
        #6 CHAMA Delete_PraiasFavorita = Delete_PraiasFavorita(MinhasPraiasId: FavoritaId)
        #7 SE [Removida?] `Delete_PraiasFavorita.Output.IsSuccess`
          SIM:
            #8 ATRIBUI [Deixa de ser favorita]
                EhFavorita = False
                FavoritaId = NullIdentifier()
                AGuardarFavorita = False
            #9 MENSAGEM Success: Traduzir("Praia removida dos favoritos")
            #10 FIM
          NÃO:
            #11 MENSAGEM Error: Traduzir("Não foi possível remover a praia dos favoritos")
            #12 ATRIBUI [Já pode tocar]
                AGuardarFavorita = False
            #13 FIM
      NÃO:
        #14 CHAMA CreatePraiasFavoritas = PraiasFavoritas.CreateAction(Source: { PraiasFavoritas: { Id: NullIdentifier(), Image: NullBinary(), Latitude: GetPraia.List.Current.ListaPraias.Latitude, Longitude: GetPraia.List.Current.ListaPraias.Longitude, BeachName: GetPraia.List.Current.ListaPraias.NomePraia, GoogleRating: GetPraia.List.Current.ListaPraias.Rating, GoogleVotes: GetPraia.List.Current.ListaPraias.UserRatingsTotal, Fluvial: GetPraia.List.Current.ListaPraias.Fluvial, BeachScore: GetPraia.List.Current.ListaPraias.BeachScore } })
        #15 ATRIBUI [Passa a favorita]
            EhFavorita = True
            FavoritaId = CreatePraiasFavoritas.Id
            AGuardarFavorita = False
        #16 MENSAGEM Success: Traduzir("Praia adicionada aos favoritos")
        #17 FIM
EM CASO DE ERRO (eSpace.AllExceptions):
  #18 ExceptionHandler AllExceptions AbortTransaction=false; Exception=eSpace.AllExceptions
  #19 ATRIBUI [Já pode tocar]
      AGuardarFavorita = False
  #20 MENSAGEM Error: Traduzir("Não foi possível guardar a alteração. Tente de novo.")
  #21 FIM

### ScreenAction GetPraiaOnAfterFetch
_Se a praia veio num link e não está no telefone, vai buscá-la ao servidor. Depois vê se é favorita, se é tranquila, se já foi visitada e se há internet. No fim lê as praias perto e o tempo._
#2 SE [Encontrada?] `not GetPraia.List.Empty`
  SIM:
    #3 ATRIBUI [Avaliação]
        PorConfirmar = If(VeioDoServidor, CodigoRepetidoNoServidor, AvaliacaoPorConfirmar(GetPraia.List.Current.ListaPraias.PlaceId))
    #4 AGREGADO GetFavorita Description=O passo seguinte escolhe a que está neste sítio, com cerca de 50 m de tolerância.; MaxRecords=50
        - Fonte: PraiasFavoritas
        - Filtro: `PraiasFavoritas.BeachName = GetPraia.List.Current.ListaPraias.NomePraia`
    #5 CHAMA MesmaFavorita = ListFilter(Condition: Abs(TextToDecimal(PraiasFavoritas.Latitude) - GetPraia.List.Current.ListaPraias.Latitude) < 0.0005 and Abs(TextToDecimal(PraiasFavoritas.Longitude) - GetPraia.List.Current.ListaPraias.Longitude) < 0.0005, SourceList: GetFavorita.List)
    #6 AGREGADO GetPraiaCheiaPerto Description=Praias com mais de 2000 votos a menos de 500 m. O 0.25 é 0,5 km ao quadrado.; MaxRecords=1
        - Fonte: ListaPraias
        - Filtro: `ListaPraias.UserRatingsTotal > 2000`
        - Filtro: `(ListaPraias.Latitude - GetPraia.List.Current.ListaPraias.Latitude) * 111.32 * (ListaPraias.Latitude - GetPraia.List.Current.ListaPraias.Latitude) * 111.32 + (ListaPraias.Longitude - GetPraia.List.Current.ListaPraias.Longitude) * 87 * (ListaPraias.Longitude - GetPraia.List.Current.ListaPraias.Longitude) * 87 <= 0.25`
    #7 CHAMA GetNetworkStatus = GetNetworkStatus()
    #8 AGREGADO GetVisita Description=Há praias diferentes com o mesmo nome e o mesmo PlaceId. O passo seguinte escolhe a que está a menos de cerca de 5 km.; MaxRecords=50
        - Fonte: MinhasPraias
        - Filtro: `MinhasPraias.BeachName = GetPraia.List.Current.ListaPraias.NomePraia and MinhasPraias.PlaceId = GetPraia.List.Current.ListaPraias.PlaceId`
    #9 CHAMA MesmaPraia = ListFilter(SourceList: GetVisita.List, Condition: Abs(TextToDecimal(MinhasPraias.Latitude) - GetPraia.List.Current.ListaPraias.Latitude) < 0.05 and Abs(TextToDecimal(MinhasPraias.Longitude) - GetPraia.List.Current.ListaPraias.Longitude) < 0.05)
    #10 ATRIBUI [Estado da praia]
        EhFavorita = not MesmaFavorita.FilteredList.Empty
        FavoritaId = MesmaFavorita.FilteredList.Current.PraiasFavoritas.Id
        Tranquila = not PorConfirmar and (GetPraia.List.Current.ListaPraias.ClasseDeQualidade = "Excelente" or GetPraia.List.Current.ListaPraias.ClasseDeQualidade = "Boa") and GetPraia.List.Current.ListaPraias.Rating >= 4.4 and GetPraia.List.Current.ListaPraias.UserRatingsTotal >= 20 and GetPraia.List.Current.ListaPraias.UserRatingsTotal <= 500 and If(VeioDoServidor, not CheiaPertoNoServidor, GetPraiaCheiaPerto.List.Empty)
        SemRede = not GetNetworkStatus.IsOnline
        Pronta = True
        JaVisitada = not MesmaPraia.FilteredList.Empty
        VisitaId = MesmaPraia.FilteredList.Current.MinhasPraias.Id
        DataVisita = MesmaPraia.FilteredList.Current.MinhasPraias.DataVisita
        NotaVisita = MesmaPraia.FilteredList.Current.MinhasPraias.Nota
    #11 REFRESH GetPraiasPerto
    #12 CHAMA LerTempo = LerTempo()
    #13 FIM
  NÃO:
    #14 SE [Veio num link?] `Nome <> ""`
      SIM:
        #15 SERVIDOR LerPraiaDoLink = LerPraiaDoLink(Lat: LatDoLink, Nome: Nome, Codigo: Codigo, Lon: LonDoLink)
        #16 SE [Está no servidor?] `not LerPraiaDoLink.Praias.Empty`
          SIM:
            #17 CHAMA ListAppendAll = ListAppendAll(List: GetPraia.List, SourceList: LerPraiaDoLink.Praias mapTo { ListaPraias: { Id: LongIntegerToIdentifier(0), NomePraia: NomePraia, Latitude: Latitude, Longitude: Longitude, Fluvial: Fluvial, ClasseDeQualidade: ClasseDeQualidade, Rating: Rating, UserRatingsTotal: UserRatingsTotal, PlaceId: PlaceId, BeachScore: BeachScore, Oceano: Oceano } })
            #18 ATRIBUI [Lida no servidor]
                VeioDoServidor = True
                CheiaPertoNoServidor = LerPraiaDoLink.CheiaPerto
                CodigoRepetidoNoServidor = LerPraiaDoLink.CodigoRepetido
            → vai para #3
          NÃO:
            #19 ATRIBUI [Não existe]
                NaoEncontrada = True
            #20 FIM
      NÃO:
        → vai para #19
EM CASO DE ERRO (eSpace.AllExceptions):
  #21 ExceptionHandler AllExceptions AbortTransaction=false; Exception=eSpace.AllExceptions
  #22 ATRIBUI [Servidor não respondeu]
      SemRede = True
      NaoEncontrada = GetPraia.List.Empty
      Pronta = not GetPraia.List.Empty
  #23 FIM

### ScreenAction GuardarVisitaOnClick
_Guarda a data e a nota da visita neste telefone._
#2 SE [Data certa?] `NovaData <> NullDate() and NovaData <= CurrDate()`
  SIM:
    #3 SE [Ainda a guardar?] `AGuardarVisita`
      SIM:
        #4 FIM
      NÃO:
        #5 ATRIBUI [Um toque de cada vez]
            AGuardarVisita = True
        #6 CHAMA CreateOrUpdateMinhasPraias = MinhasPraias.CreateOrUpdateAction(Source: { MinhasPraias: { Id: VisitaId, Image: NullBinary(), Latitude: GetPraia.List.Current.ListaPraias.Latitude, Longitude: GetPraia.List.Current.ListaPraias.Longitude, BeachName: GetPraia.List.Current.ListaPraias.NomePraia, PlaceId: GetPraia.List.Current.ListaPraias.PlaceId, Fluvial: GetPraia.List.Current.ListaPraias.Fluvial, DataVisita: NovaData, Nota: Trim(NovaNota) } })
        #7 ATRIBUI [Já visitada]
            VisitaId = CreateOrUpdateMinhasPraias.Id
            DataVisita = NovaData
            NotaVisita = Trim(NovaNota)
            JaVisitada = True
            AEditarVisita = False
            AGuardarVisita = False
        #8 MENSAGEM Success: Traduzir("Visita guardada")
        #9 FIM
  NÃO:
    #10 MENSAGEM Warning: Traduzir("Escolha a data da visita. Não pode ser no futuro.")
    #11 FIM
EM CASO DE ERRO (eSpace.AllExceptions):
  #12 ExceptionHandler AllExceptions AbortTransaction=false; Exception=eSpace.AllExceptions
  #13 ATRIBUI [Já pode tocar]
      AGuardarVisita = False
  #14 MENSAGEM Error: Traduzir("Não foi possível guardar a alteração. Tente de novo.")
  #15 FIM

### ScreenAction LerAvisos
_Vê se o IPMA tem avisos para a zona da praia. O ficheiro do IPMA é igual para todo o país: não lhe é enviada a praia nem a posição._
#2 JAVASCRIPT PedirAvisos (Latitude: GetPraia.List.Current.ListaPraias.Latitude, Longitude: GetPraia.List.Current.ListaPraias.Longitude, Mar: GetPraia.List.Current.ListaPraias.Fluvial <> 1, Lingua: GetCurrentLocale()) — Nunca falha: sem internet ou sem resposta em 8 segundos, o resumo diz que não foi possível ver. → ficheiro js/screen_DetalhePraia__LerAvisos__PedirAvisos.js; saídas: Avisos, Resumo, Zona
#3 JSONDeserialize AvisosLidos DataType=List<AvisoIPMA>; JSONString=PedirAvisos.Avisos
#4 ATRIBUI [Avisos]
    Avisos = AvisosLidos.Data
    AvisosResumo = PedirAvisos.Resumo
    AvisosZona = PedirAvisos.Zona
#5 FIM

### ScreenAction LibertarPagina
_Deixa a página descer quando se desliza por cima do mapa. O mapa move-se com dois dedos (ou a arrastar com o rato) e aproxima-se com os botões + e -._
#2 JAVASCRIPT AcertarGestos () → ficheiro js/screen_DetalhePraia__LibertarPagina__AcertarGestos.js; saídas: 
#3 FIM

### ScreenAction PartilharOnClick
_Abre a partilha do telefone com o link da praia. Se o telefone não tiver partilha, copia o link._
#2 JAVASCRIPT PartilharLink (Codigo: GetPraia.List.Current.ListaPraias.PlaceId, Lingua: GetCurrentLocale(), Lat: GetPraia.List.Current.ListaPraias.Latitude, Lon: GetPraia.List.Current.ListaPraias.Longitude, Nome: GetPraia.List.Current.ListaPraias.NomePraia) → ficheiro js/screen_DetalhePraia__PartilharOnClick__PartilharLink.js; saídas: Copiado, Falhou
#3 SE [Link copiado?] `PartilharLink.Copiado`
  SIM:
    #4 MENSAGEM Success: Traduzir("Link da praia copiado")
    #5 FIM
  NÃO:
    #6 SE [Falhou?] `PartilharLink.Falhou`
      SIM:
        #7 MENSAGEM Error: Traduzir("Não foi possível partilhar a praia")
        #8 FIM
      NÃO:
        #9 FIM

### ScreenAction RemoverVisitaOnClick
#2 CHAMA DeleteMinhasPraias = MinhasPraias.DeleteAction(Id: VisitaId)
#3 ATRIBUI [Deixa de estar visitada]
    VisitaId = NullIdentifier()
    JaVisitada = False
    NotaVisita = ""
    AEditarVisita = False
#4 MENSAGEM Success: Traduzir("Visita removida")
#5 FIM

## Árvore de widgets
- Block Layout
  - Placeholder #Bottom
    - Block BottomBar
  - Placeholder #HeaderLeft
    - If {Condition=Nome <> ""; DesignMode=DesignMode.ShowFalse}
      SIM:
        - Link #IrParaPesquisar
            ⚡OnClick → Pesquisar()
            @aria-label = Traduzir("Ir para a pesquisa")
            @style = "display: inline-flex; align-items: center; min-width: 48px; min-height: 48px; margin: -10px -6px -10px -16px; padding-left: 16px;"
          - Icon {Icon=angle-left}
      NÃO:
        - Link #Voltar
            ⚡OnClick → eSpace.PreviousScreen()
            @aria-label = Traduzir("Voltar")
            @style = "display: inline-flex; align-items: center; min-width: 48px; min-height: 48px; margin: -10px -22px -10px -16px; padding-left: 16px;"
          - Icon {Icon=angle-left}
  - Placeholder #Title
    - Text "Detalhe da praia" {CustomStyle=font-weight: normal;}
  - Placeholder #HeaderRight
    - If {Condition=Pronta}
      SIM:
        - Link #Favorito
            ⚡OnClick → FavoritoOnClick()
            @aria-label = If(EhFavorita, Traduzir("Remover dos favoritos"), Traduzir("Adicionar aos favoritos"))
          - If {Condition=EhFavorita}
            SIM:
              - Icon {Icon=heart; Style="icon text-error"}
            NÃO:
              - Icon {Icon=heart-o; Style="icon text-error"}
  - Placeholder #Content
    - If {Condition=NaoEncontrada; DesignMode=DesignMode.ShowFalse}
      SIM:
        - Container #PraiaNaoEncontrada {Style="margin-top-base padding-x-base text-align-center"}
          - Expression #AvisoNaoEncontrada {Value=If(SemRede, Traduzir("Esta praia ainda não está neste telefone e não foi possível ir buscá-la. Verifique a internet e abra o link de novo."), Traduzir("Esta praia já não está na lista. Atualize as praias e pesquise de novo."))}
          - Container {Style="margin-top-base"}
            - Button {Style="btn btn-primary"}
                ⚡OnClick → Informacao()
              - Text "Atualizar praias"
      NÃO:
        - If {Condition=Pronta}
          SIM:
            - Container #Detalhe {CustomStyle=text-align: left;; Style="margin-top-base margin-bottom-base padding-x-base"}
              - Container #Imagem {CustomStyle=overflow: hidden; border-radius: 16px;}
                - If {Condition=GetPraia.List.Current.ListaPraias.Fluvial = 1}
                  SIM:
                    - Image {CustomStyle=display: block; width: 100%; height: 200px; object-fit: cover;; Image=PraiaFluvialdeFozdEguaemPiodao_municipioarganil; Width=(fill parent)}
                        @alt = Traduzir("Imagem ilustrativa de uma praia fluvial")
                  NÃO:
                    - Image {CustomStyle=display: block; width: 100%; height: 200px; object-fit: cover;; Image=x643; Width=(fill parent)}
                        @alt = Traduzir("Imagem ilustrativa de uma praia de mar")
              - Expression {CustomStyle=display: block;; Style="heading2 margin-top-base"; Value=GetPraia.List.Current.ListaPraias.NomePraia}
              - Container #Etiquetas {CustomStyle=display: flex; flex-wrap: wrap; gap: 8px; margin-top: 8px;}
                - Container {CustomStyle=width: auto; padding: 2px 10px; border-radius: 12px; font-size: 12px; font-weight: bold; background-color: var(--color-neutral-3); color: var(--color-neutral-9);}
                  - Expression {Value=If(GetPraia.List.Current.ListaPraias.Fluvial = 1, Traduzir("Praia fluvial"), Traduzir("Praia de mar"))}
                - If {Condition=Tranquila}
                  SIM:
                    - Container {CustomStyle=width: auto; padding: 2px 10px; border-radius: 12px; font-size: 12px; font-weight: bold; background-color: var(--bom-fundo); color: var(--bom-texto);}
                      - Text "Praia tranquila"
                - If {Condition=JaVisitada}
                  SIM:
                    - Container {CustomStyle=width: auto; padding: 2px 10px; border-radius: 12px; font-size: 12px; font-weight: bold; background-color: var(--visita-fundo); color: var(--visita-texto);}
                      - Text "Já visitada"
              - If {Condition=not Avisos.Empty}
                SIM:
                  - Container #AvisosDoIPMA {CustomStyle=margin-top: 16px;}
                      @role = "region"
                      @aria-label = Traduzir("Avisos do IPMA")
                    - List #ListaAvisos {AnimateItems=false; Source=Avisos; Style="lista-avisos"}
                        @disable-virtualization = True
                      - Container #Aviso {Style="aviso-ipma aviso-" + Avisos.Current.Nivel}
                        - Expression {CustomStyle=display: block; font-size: 16px;; Style="bold"; Value=Avisos.Current.Titulo}
                        - Expression {CustomStyle=display: block; margin-top: 2px; margin-left: 0;; Value=Avisos.Current.Quando}
                        - If {Condition=Avisos.Current.Texto <> ""}
                          SIM:
                            - Expression {CustomStyle=display: block; margin-top: 8px; margin-left: 0; font-size: 13px;; Value=Avisos.Current.Texto}
                    - Container #FonteAvisos {CustomStyle=margin-top: 6px; font-size: 12px;}
                      - Link #VerAvisosIPMA
                          ⚡OnClick → RedirectToURL(URL: Traduzir("https://www.ipma.pt/pt/otempo/prev-sam/"))
                        - Expression {Value=Traduzir("Fonte: IPMA") + If(AvisosZona = "", "", ", " + AvisosZona)}
              - Container #Indicadores {CustomStyle=display: flex; gap: 8px; margin-top: 16px;}
                - Container {CustomStyle=flex: 1 1 0; width: auto; min-width: 0; padding: 12px 8px; text-align: center; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
                  - Expression {CustomStyle=display: block; font-size: 22px;; Style="bold text-primary"; Value=If(PorConfirmar, "–", FormatDecimal(GetPraia.List.Current.ListaPraias.BeachScore, 2, Traduzir(","), ""))}
                  - Container {CustomStyle=font-size: 12px; color: var(--color-neutral-7);}
                    - Text "BeachScore"
                - Container {CustomStyle=flex: 1 1 0; width: auto; min-width: 0; padding: 12px 8px; text-align: center; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
                  - Expression {CustomStyle=display: block; font-size: 22px;; Style="bold text-primary"; Value=If(PorConfirmar, "–", If(GetPraia.List.Current.ListaPraias.UserRatingsTotal > 0, FormatDecimal(GetPraia.List.Current.ListaPraias.Rating, 1, Traduzir(","), ""), "–"))}
                  - Container {CustomStyle=font-size: 12px; color: var(--color-neutral-7);}
                    - Text "Avaliação"
                - Container {CustomStyle=flex: 1 1 0; width: auto; min-width: 0; padding: 12px 8px; text-align: center; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
                  - Expression {CustomStyle=display: block; font-size: 22px;; Style="bold text-primary"; Value=If(PorConfirmar, "–", IntegerToText(GetPraia.List.Current.ListaPraias.UserRatingsTotal))}
                  - Container {CustomStyle=font-size: 12px; color: var(--color-neutral-7);}
                    - Text "Votos no Google"
              - Container #Acoes {CustomStyle=display: flex; gap: 8px; margin-top: 16px;}
                - Button #Navegar {CustomStyle=flex: 1 1 auto; margin-left: 0;; Style="btn btn-primary"}
                    ⚡OnClick → RedirectToURL(URL: "https://www.google.com/maps?q=" + GetPraia.List.Current.ListaPraias.Latitude + "," + GetPraia.List.Current.ListaPraias.Longitude)
                  - Text "Navegar até à praia"
                - Button #Partilhar {CustomStyle=flex: 0 0 auto; margin-left: 0;}
                    ⚡OnClick → PartilharOnClick()
                  - Text "Partilhar"
              - If {Condition=PorConfirmar}
                SIM:
                  - Container #AvisoPorConfirmar {CustomStyle=margin-top: 8px; padding: 8px 12px; border-radius: 8px; font-size: 14px; background-color: var(--aviso-fundo); color: var(--aviso-texto);}
                    - Text "Avaliação por confirmar: esta praia tem o mesmo código do Google que outra distante, e os valores podem ser da outra."
              - Container #Dados {CustomStyle=margin-top: 16px; padding: 0 16px; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
                - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px;}
                  - Text "Qualidade da água" {CustomStyle=color: var(--color-neutral-7);}
                  - Expression {CustomStyle=text-align: right;; Style="bold"; Value=Traduzir(If(GetPraia.List.Current.ListaPraias.ClasseDeQualidade = "", "sem dados", GetPraia.List.Current.ListaPraias.ClasseDeQualidade))}
                - If {Condition=DistanciaKm >= 0}
                  SIM:
                    - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                      - Expression {CustomStyle=color: var(--color-neutral-7);; Value=Traduzir("Distância") + If(DistanciaDe = "", "", Traduzir(" a ") + DistanciaDe)}
                      - Expression {CustomStyle=text-align: right;; Style="bold"; Value=FormatDecimal(DistanciaKm, 1, Traduzir(","), "") + " km"}
                - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                  - Text "Coordenadas" {CustomStyle=color: var(--color-neutral-7);}
                  - Expression {CustomStyle=text-align: right;; Style="bold"; Value=FormatDecimal(GetPraia.List.Current.ListaPraias.Latitude, 5, ".", "") + ", " + FormatDecimal(GetPraia.List.Current.ListaPraias.Longitude, 5, ".", "")}
              - Container #TempoHoje {CustomStyle=margin-top: 16px; padding: 0 16px; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
                - Container {CustomStyle=padding: 12px 0; font-size: 16px; font-weight: bold;}
                  - Expression {Value=If(GetPraia.List.Current.ListaPraias.Fluvial = 1, Traduzir("Tempo hoje"), Traduzir("Tempo e mar hoje"))}
                - If {Condition=TempoEstado = 2}
                  SIM:
                    - If {Condition=Tempo.Agora <> ""}
                      SIM:
                        - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                          - Text "Agora" {CustomStyle=color: var(--color-neutral-7);}
                          - Expression {CustomStyle=text-align: right;; Style="bold"; Value=Tempo.Agora}
                    - If {Condition=Tempo.MinimaMaxima <> ""}
                      SIM:
                        - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                          - Text "Mínima e máxima" {CustomStyle=color: var(--color-neutral-7);}
                          - Expression {CustomStyle=text-align: right;; Style="bold"; Value=Tempo.MinimaMaxima}
                    - If {Condition=Tempo.Vento <> ""}
                      SIM:
                        - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                          - Text "Vento" {CustomStyle=color: var(--color-neutral-7);}
                          - Expression {CustomStyle=text-align: right;; Style="bold"; Value=Tempo.Vento}
                    - If {Condition=Tempo.IndiceUV <> ""}
                      SIM:
                        - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                          - Text "Índice UV máximo" {CustomStyle=color: var(--color-neutral-7);}
                          - Expression {CustomStyle=text-align: right;; Style="bold"; Value=Tempo.IndiceUV}
                    - If {Condition=Tempo.NascerSol <> ""}
                      SIM:
                        - Container #NascerDoSol {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                          - Container {CustomStyle=color: var(--color-neutral-7);}
                            - Text "Nascer do sol"
                          - Expression {CustomStyle=text-align: right;; Style="bold"; Value=Tempo.NascerSol}
                    - If {Condition=Tempo.PorSol <> ""}
                      SIM:
                        - Container #PorDoSol {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                          - Container {CustomStyle=color: var(--color-neutral-7);}
                            - Text "Pôr do sol"
                          - Expression {CustomStyle=text-align: right;; Style="bold"; Value=Tempo.PorSol}
                    - If {Condition=AvisosResumo <> ""}
                      SIM:
                        - Container #ResumoAvisos {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                          - Expression {CustomStyle=color: var(--color-neutral-7);; Value=Traduzir("Avisos do IPMA") + If(AvisosZona = "", "", " (" + AvisosZona + ")")}
                          - Expression {CustomStyle=text-align: right;; Style="bold"; Value=AvisosResumo}
                    - If {Condition=Tempo.Ondas <> ""}
                      SIM:
                        - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                          - Text "Altura das ondas" {CustomStyle=color: var(--color-neutral-7);}
                          - Expression {CustomStyle=text-align: right;; Style="bold"; Value=Tempo.Ondas}
                    - If {Condition=Tempo.Agua <> ""}
                      SIM:
                        - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                          - Text "Água do mar" {CustomStyle=color: var(--color-neutral-7);}
                          - Expression {CustomStyle=text-align: right;; Style="bold"; Value=Tempo.Agua}
                    - If {Condition=Tempo.MareCheia <> ""}
                      SIM:
                        - Container #MareCheia {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                          - Text "Próxima maré cheia" {CustomStyle=color: var(--color-neutral-7);}
                          - Expression {CustomStyle=text-align: right;; Style="bold"; Value=Tempo.MareCheia}
                    - If {Condition=Tempo.MareVazia <> ""}
                      SIM:
                        - Container #MareVazia {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                          - Text "Próxima maré vazia" {CustomStyle=color: var(--color-neutral-7);}
                          - Expression {CustomStyle=text-align: right;; Style="bold"; Value=Tempo.MareVazia}
                    - If {Condition=Tempo.MareCheia <> "" or Tempo.MareVazia <> ""}
                      SIM:
                        - Container #NotaMares {CustomStyle=padding: 0 0 12px 0; font-size: 12px; color: var(--color-neutral-7);}
                          - Text "Marés aproximadas, calculadas por um modelo. Não servem para navegação."
                    - Container {CustomStyle=padding: 10px 0; font-size: 12px; border-top: 1px solid var(--color-neutral-3);}
                      - Link #FonteTempo
                          ⚡OnClick → RedirectToURL(URL: "https://open-meteo.com/")
                        - Text "Dados do tempo: Open-Meteo.com"
                  NÃO:
                    - If {Condition=TempoEstado = 3}
                      SIM:
                        - Container #TempoSemDados {CustomStyle=padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                          - Container
                            - Text "Não foi possível ler o tempo. Precisa de internet."
                          - Container {CustomStyle=margin-top: 8px;}
                            - Link #TentarTempo
                                ⚡OnClick → LerTempo()
                              - Text "Tentar de novo"
                      NÃO:
                        - Container #TempoALer {CustomStyle=padding: 12px 0; font-size: 14px; color: var(--color-neutral-7); border-top: 1px solid var(--color-neutral-3);}
                          - Text "A ler o tempo…"
              - If {Condition=TempoEstado = 2 and not HorasVisiveis.Horas.Empty}
                SIM:
                  - Container #MelhorHora {CustomStyle=margin-top: 16px; padding: 0 16px; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
                    - Container {CustomStyle=padding: 12px 0;}
                      - Container {CustomStyle=font-size: 16px; font-weight: bold;}
                        - Text "Melhor hora para ir"
                      - Container {CustomStyle=margin-top: 2px; font-size: 13px; color: var(--color-neutral-7);}
                        - Text "As 3 horas com melhor temperatura, vento, chuva e índice UV"
                    - If {Condition=not PorHoras.Hoje.Horas.Empty and not PorHoras.Amanha.Horas.Empty}
                      SIM:
                        - Container #EscolherDia {CustomStyle=padding-bottom: 12px;}
                          - ButtonGroup #HojeOuAmanha {Variable=VerAmanha}
                              ⚡OnChange → MostrarHoras()
                            - ButtonGroupItem #HorasDeHoje {Value=False}
                              - Text "Hoje"
                            - ButtonGroupItem #HorasDeAmanha {Value=True}
                              - Text "Amanhã"
                    - Container #MelhorPeriodo {CustomStyle=padding: 12px; border-radius: 8px; background-color: var(--bom-fundo); color: var(--bom-texto);}
                      - Expression {CustomStyle=display: block; font-size: 18px;; Style="bold"; Value=If(VerAmanha, Traduzir("Amanhã, "), Traduzir("Hoje, ")) + HorasVisiveis.Titulo}
                      - Expression {CustomStyle=display: block; margin-top: 4px; margin-left: 0; font-size: 13px;; Value=HorasVisiveis.Detalhe}
                      - If {Condition=HorasVisiveis.Aviso <> ""}
                        SIM:
                          - Expression {CustomStyle=display: block; margin-top: 4px; margin-left: 0; font-size: 13px;; Value=HorasVisiveis.Aviso}
                    - List #ListaHoras {AnimateItems=false; CustomStyle=display: flex; gap: 4px; margin: 12px -16px 0 -16px; padding: 0 16px 8px 16px; overflow-x: auto;; Source=HorasVisiveis.Horas; Style="lista-horas"}
                        @disable-virtualization = True
                        @tabindex = "0"
                        @role = "group"
                        @aria-label = Traduzir("Tempo hora a hora")
                      - Container #HoraDaPraia {CustomStyle=flex: 0 0 62px; width: 62px; margin: 0; padding: 8px 2px; border-radius: 8px; text-align: center; font-size: 12px; line-height: 1.6;; Style="hora" + If(HorasVisiveis.Horas.Current.Boa, " hora-boa", "")}
                          @role = "img"
                          @aria-label = HorasVisiveis.Horas.Current.Descricao
                        - Expression {CustomStyle=display: block; font-size: 13px;; Style="bold"; Value=HorasVisiveis.Horas.Current.Hora}
                        - Expression {CustomStyle=display: block; margin-left: 0; font-size: 15px;; Style="bold"; Value=HorasVisiveis.Horas.Current.Temperatura + " °C"}
                        - Expression {CustomStyle=display: block; margin-left: 0;; Value=HorasVisiveis.Horas.Current.Vento + " km/h"}
                        - Expression {CustomStyle=display: block; margin-left: 0;; Value=HorasVisiveis.Horas.Current.Chuva + Traduzir(" %")}
                        - Expression {CustomStyle=display: block; margin-left: 0;; Value="UV " + HorasVisiveis.Horas.Current.UV}
                    - Container #NotaHoras {CustomStyle=padding: 0 0 12px 0; font-size: 12px; color: var(--color-neutral-7);}
                      - Text "Em cada hora: temperatura, vento, probabilidade de chuva e índice UV."
              - If {Condition=TempoEstado = 2 and not OndasVisiveis.Horas.Empty}
                SIM:
                  - Container #OndasParaSurf {CustomStyle=margin-top: 16px; padding: 0 16px; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
                    - Container {CustomStyle=padding: 12px 0; font-size: 16px; font-weight: bold;}
                      - Text "Ondas para surf"
                    - If {Condition=not Ondas.Hoje.Horas.Empty and not Ondas.Amanha.Horas.Empty}
                      SIM:
                        - Container #EscolherDiaOndas {CustomStyle=padding-bottom: 12px;}
                          - ButtonGroup #OndasHojeOuAmanha {Variable=OndasAmanha}
                              ⚡OnChange → MostrarOndas()
                            - ButtonGroupItem #OndasDeHoje {Value=False}
                              - Text "Hoje"
                            - ButtonGroupItem #OndasDeAmanha {Value=True}
                              - Text "Amanhã"
                    - Expression {CustomStyle=display: block; font-size: 15px; margin-left: 0;; Style="bold"; Value=If(OndasAmanha, Traduzir("Amanhã · "), Traduzir("Hoje · ")) + OndasVisiveis.Resumo}
                    - Expression {CustomStyle=display: block; margin-top: 4px; margin-left: 0; font-size: 13px; color: var(--color-neutral-7);; Value=OndasVisiveis.Detalhe}
                    - List #ListaOndas {AnimateItems=false; CustomStyle=display: flex; gap: 4px; margin: 12px -16px 0 -16px; padding: 0 16px 8px 16px; overflow-x: auto;; Source=OndasVisiveis.Horas; Style="lista-horas"}
                        @disable-virtualization = True
                        @tabindex = "0"
                        @role = "group"
                        @aria-label = Traduzir("Ondas hora a hora")
                      - Container #HoraDasOndas {CustomStyle=flex: 0 0 66px; width: 66px; margin: 0; padding: 8px 2px; border-radius: 8px; text-align: center; font-size: 12px; line-height: 1.6;; Style="hora"}
                          @role = "img"
                          @aria-label = OndasVisiveis.Horas.Current.Descricao
                        - Expression {CustomStyle=display: block; font-size: 13px;; Style="bold"; Value=OndasVisiveis.Horas.Current.Hora}
                        - Expression {CustomStyle=display: block; margin-left: 0; font-size: 15px;; Style="bold"; Value=OndasVisiveis.Horas.Current.Altura}
                        - Expression {CustomStyle=display: block; margin-left: 0;; Value=OndasVisiveis.Horas.Current.Periodo}
                        - Expression {CustomStyle=display: block; margin-left: 0;; Value=OndasVisiveis.Horas.Current.Direcao}
                        - Expression {CustomStyle=display: block; margin-left: 0;; Style="vento-" + OndasVisiveis.Horas.Current.Vento; Value=Traduzir(OndasVisiveis.Horas.Current.Vento)}
                    - Container #NotaOndas {CustomStyle=padding: 0 0 12px 0; font-size: 12px; color: var(--color-neutral-7);}
                      - Text "Em cada hora: altura das ondas, período, de onde vêm e força do vento. Valores ao largo, calculados por um modelo. Junto à praia podem ser diferentes."
              - If {Condition=TempoEstado = 2 and not Dias.Empty}
                SIM:
                  - Container #Previsao {CustomStyle=margin-top: 16px; padding: 0 16px; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
                    - Container {CustomStyle=padding: 12px 0;}
                      - Container {CustomStyle=font-size: 16px; font-weight: bold;}
                        - Text "Próximos 7 dias"
                      - Container {CustomStyle=margin-top: 2px; font-size: 13px; color: var(--color-neutral-7);}
                        - Text "Temperatura, vento e índice UV máximos de cada dia"
                    - List #ListaDias {AnimateItems=false; Source=Dias}
                        @disable-virtualization = True
                      - Container #DiaDaPrevisao {CustomStyle=display: flex; justify-content: space-between; gap: 16px; margin: 0; padding: 12px 0; border: 0; border-top: 1px solid var(--color-neutral-3); border-radius: 0;}
                        - Container {CustomStyle=flex: 1 1 0; width: auto; min-width: 0; text-align: left;}
                          - Expression {CustomStyle=display: block; font-size: 14px;; Style="bold"; Value=Dias.Current.Dia}
                          - Expression {CustomStyle=display: block; margin-top: 4px; margin-left: 0; font-size: 13px; color: var(--color-neutral-7);; Value=Dias.Current.Resumo}
                        - Container {CustomStyle=flex: 0 0 auto; width: auto; margin-left: 0; text-align: right;}
                          - Expression {CustomStyle=display: block; font-size: 14px;; Style="bold"; Value=Dias.Current.Maxima}
                          - Expression {CustomStyle=display: block; margin-top: 4px; margin-left: 0; font-size: 13px; color: var(--color-neutral-7);; Value=Dias.Current.Detalhe}
              - If {Condition=SemRede}
                SIM:
                  - Container #AvisoSemRede {CustomStyle=padding: 8px 12px; border-radius: 8px; font-size: 14px; background-color: var(--aviso-fundo); color: var(--aviso-texto);; Style="margin-top-base"}
                    - Text "Sem internet: o fundo do mapa pode não aparecer."
              - Container #Mapa {CustomStyle=position: relative; z-index: 0; margin-top: 16px; overflow: hidden; border-radius: 16px; border: 1px solid var(--color-neutral-3);}
                - Block LeafletMap #MapaPraia (Center: GetPraia.List.Current.ListaPraias.Latitude + "," + GetPraia.List.Current.ListaPraias.Longitude, Height: "220px", OptionalConfigs: { Zoom: Entities.Zoom.Zoom14 })
                    ⚡Map_Initialized → LibertarPagina()
                  - Placeholder #AddOns_Placeholder
                    - Block Marker #MarcadorPraia (OptionalConfigs: ConfigMarcador(GetPraia.List.Current.ListaPraias.NomePraia, If(Tranquila, "2b8a3e", "0b7285"), Tranquila), Position: GetPraia.List.Current.ListaPraias.Latitude + "," + GetPraia.List.Current.ListaPraias.Longitude)
              - Container #DicaMapa {CustomStyle=margin-top: 6px; font-size: 12px; color: var(--color-neutral-7);; Style="dica-mapa"}
                - Text "Para mover o mapa, use dois dedos."
              - If {Condition=AEditarVisita}
                SIM:
                  - Container #FormularioVisita {CustomStyle=margin-top: 24px; padding: 16px; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
                    - Container {CustomStyle=font-size: 16px; font-weight: bold;}
                      - Text "A minha visita"
                    - Container {CustomStyle=margin-top: 16px;}
                      - Label {TargetWidget=DataDaVisita}
                        - Text "Data"
                      - Input #DataDaVisita {InputType=NRWidgets.InputType.Date; Variable=NovaData}
                          @max = FormatDateTime(CurrDate(), "yyyy-MM-dd")
                    - Container {CustomStyle=margin-top: 16px;}
                      - Label {TargetWidget=TextArea_NovaNota}
                        - Text "Nota (opcional)"
                      - TextArea #TextArea_NovaNota {Prompt=Traduzir("Estacionamento, bar, água fria…"); Variable=NovaNota}
                    - Container {CustomStyle=display: flex; gap: 8px; margin-top: 16px;}
                      - Container {CustomStyle=flex: 1 1 0; width: auto; min-width: 0;}
                        - Button #CancelarVisita {Style="btn full-width"}
                            ⚡OnClick → CancelarVisitaOnClick()
                          - Text "Cancelar"
                      - Container {CustomStyle=flex: 1 1 0; width: auto; min-width: 0; margin-left: 0;}
                        - Button #GuardarVisita {Style="btn btn-primary full-width"}
                            ⚡OnClick → GuardarVisitaOnClick()
                          - Text "Guardar"
                    - If {Condition=JaVisitada}
                      SIM:
                        - Container {CustomStyle=margin-top: 16px; text-align: center;}
                          - Link #RemoverVisita {ConfirmationMessage=Traduzir("Remover esta visita e a nota?"); Style="text-error"}
                              ⚡OnClick → RemoverVisitaOnClick()
                            - Text "Remover visita"
                NÃO:
                  - If {Condition=JaVisitada}
                    SIM:
                      - Container #CartaoVisita {CustomStyle=margin-top: 24px; padding: 12px 16px; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
                        - Container {CustomStyle=display: flex; justify-content: space-between; align-items: center; gap: 16px;}
                          - Expression {CustomStyle=font-size: 16px;; Style="bold"; Value=Traduzir("Visitada em ") + FormatDateTime(DataVisita, "dd/MM/yyyy")}
                          - Link #EditarVisita
                              ⚡OnClick → EditarVisitaOnClick()
                            - Text "Editar"
                        - If {Condition=NotaVisita <> ""}
                          SIM:
                            - Container {CustomStyle=margin-top: 8px; font-size: 14px; white-space: pre-wrap; overflow-wrap: anywhere;}
                              - Expression {Value=NotaVisita}
                    NÃO:
                      - Container {Style="margin-top-s"}
                        - Button #MarcarVisitada {Style="btn full-width"}
                            ⚡OnClick → EditarVisitaOnClick()
                          - Text "Já visitei esta praia"
              - If {Condition=not GetPraiasPerto.List.Empty}
                SIM:
                  - Container #PraiasPerto {CustomStyle=margin-top: 24px;}
                    - Container {CustomStyle=margin-bottom: 8px; font-size: 16px; font-weight: bold;}
                      - Text "Praias perto desta"
                    - List #ListaPerto {AnimateItems=false; Source=GetPraiasPerto.List}
                        @disable-virtualization = True
                      - Link #AbrirPraiaPerto
                          ⚡OnClick → DetalhePraia(Distancia: DecimalToText(Round(If(DistanciaDe <> "", Sqrt(Power((GetPraiasPerto.List.Current.ListaPraias.Latitude - Client.PesquisaLatitude) * 111.32, 2) + Power((GetPraiasPerto.List.Current.ListaPraias.Longitude - Client.PesquisaLongitude) * 87, 2)), If(Client.UltimaLatitude = 0 and Client.UltimaLongitude = 0, -1, Sqrt(Power((GetPraiasPerto.List.Current.ListaPraias.Latitude - Client.UltimaLatitude) * 111.32, 2) + Power((GetPraiasPerto.List.Current.ListaPraias.Longitude - Client.UltimaLongitude) * 87, 2)))), 3)), PraiaId: GetPraiasPerto.List.Current.ListaPraias.Id, DistanciaDe: DistanciaDe)
                          @style = "display: block; margin-bottom: 8px; border-radius: 12px;"
                        - Container {CustomStyle=display: flex; align-items: center; gap: 12px; padding: 12px 16px; color: var(--color-neutral-9); font-weight: normal; text-align: left;}
                          - Container {CustomStyle=flex: 1 1 0; width: auto; min-width: 0;}
                            - Expression {CustomStyle=display: block; font-size: 14px;; Style="bold"; Value=GetPraiasPerto.List.Current.ListaPraias.NomePraia}
                            - Expression {CustomStyle=display: block; margin-top: 4px; margin-left: 0; font-size: 13px; color: var(--color-neutral-7);; Value=Replace(Traduzir("a # km · "), "#", FormatDecimal(Sqrt(GetPraiasPerto.List.Current.DistanciaQuadrado), 1, Traduzir(","), "")) + If(AvaliacaoPorConfirmar(GetPraiasPerto.List.Current.ListaPraias.PlaceId), Traduzir("Avaliação por confirmar"), "BeachScore " + FormatDecimal(GetPraiasPerto.List.Current.ListaPraias.BeachScore, 2, Traduzir(","), ""))}
                            - Expression {CustomStyle=display: block; margin-top: 2px; margin-left: 0; font-size: 13px; color: var(--color-neutral-7);; Value=Traduzir("Água: ") + Traduzir(If(GetPraiasPerto.List.Current.ListaPraias.ClasseDeQualidade = "", "sem dados", GetPraiasPerto.List.Current.ListaPraias.ClasseDeQualidade))}
                          - Icon {Icon=angle-right}
          NÃO:
            - If {Condition=Nome <> "" and GetPraia.IsDataFetched}
              SIM:
                - Container #AProcurar {Style="margin-top-base text-align-center"}
                  - Text "A procurar a praia…"
    - Block VigiarRegresso #VigiarRegresso
        ⚡AoRegressar → AoRegressar(DiasPassados: DiasPassados)
