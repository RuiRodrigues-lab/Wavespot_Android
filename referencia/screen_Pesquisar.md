# Screen Pesquisar

Propriedades: Title="Pesquisar"; OnInitialize=OnInitialize; OnReady=OnReady

## Parâmetros e variáveis
- LocalVariable **IsLoading**: Boolean = False — IsLoading
- LocalVariable **Latitude**: Decimal
- LocalVariable **Longitude**: Decimal
- LocalVariable **MaxRecords**: Integer = 10
- LocalVariable **PraiasDummieList**: List<PraiasDummie>
- LocalVariable **PraiasDeleted**: Integer = 0
- LocalVariable **RaioInicial**: Integer = 40 — Valor com que o slider arranca. Fica fixo enquanto o utilizador arrasta.
- LocalVariable **VerMapa**: Boolean = False — Mostra os resultados no mapa em vez da lista.
- LocalVariable **PraiaNoMapa**: Integer = -1 — Posição, na lista de resultados, da praia tocada no mapa. -1 quando não há nenhuma.
- LocalVariable **SemRede**: Boolean = False — Sem internet quando o mapa foi aberto: o fundo do mapa pode não aparecer.
- LocalVariable **ZoomMapa**: Integer = 0 — Zoom com que o mapa abre. 0 enquadra todas as praias.
- LocalVariable **CentroMapa**: Text — Centro (latitude,longitude) com que o mapa abre. Vazio usa a posição do utilizador.
- LocalVariable **TextoProcura**: Text — Nome de praia que o utilizador está a escrever.
- LocalVariable **AProcurarNome**: Boolean = False — Há texto suficiente: mostra as praias com esse nome em vez dos filtros.
- LocalVariable **PraiasPorNome**: List<PraiaProcurada> — Praias encontradas pelo nome.
- LocalVariable **NoutraLocalidade**: Boolean = False — Pesquisa à volta de uma localidade em vez da posição do utilizador.
- LocalVariable **LocalidadeTexto**: Text — Localidade que o utilizador está a escrever.
- LocalVariable **Localidade**: Text — Localidade escolhida: a Latitude e a Longitude são dela. Vazio quando a pesquisa é pela posição do utilizador.
- LocalVariable **LocalidadeRegiao**: Text — Concelho e distrito da localidade escolhida.
- LocalVariable **LocalidadeAviso**: Text — O que correu mal ao procurar a localidade.
- LocalVariable **SugestoesChave**: Text — Pesquisa a que as sugestões dizem respeito.
- LocalVariable **Localidades**: List<Localidade> — Localidades com o nome escrito, quando há mais do que uma.
- LocalVariable **Sugestoes**: List<PraiaSugerida> — Até 3 praias para hoje, da melhor para a pior.
- LocalVariable **SugestoesEstado**: Integer = 0 — 0 por pedir, 1 a ver o tempo, 2 prontas, 3 não foi possível ver o tempo.
- LocalVariable **EmResultados**: Boolean = False — Mostra os resultados em vez do formulário. Mantém-se quando um filtro deixa a lista vazia, para o utilizador o poder mudar ali mesmo.
- LocalVariable **FiltrosAbertos**: Boolean = False — Os filtros dos resultados estão abertos.
- LocalVariable **FiltroTipo**: Integer = 0 — Tipo de praia nos filtros dos resultados: 0 todas, 1 mar, 2 fluvial.
- LocalVariable **FiltroAgua**: Integer = 0 — Qualidade da água nos filtros dos resultados: 0 todas, 1 boa ou excelente, 2 excelente, 3 só boa (só se escolhe no formulário).
- LocalVariable **DiaEscolhido**: Integer = 0 — Dia das melhores praias: 0 é hoje, 1 amanhã, até 6.
- LocalVariable **CoracoesAGuardar**: Text — Praias com o coração a ser guardado, para o segundo toque não repetir a praia.
- LocalVariable **Hoje**: Date — O dia de hoje. Muda quando a app fica aberta de um dia para o outro, para os dias a escolher acompanharem.

## Agregados do ecrã (leem do armazenamento local se Local=true)
### GetListaPraias_Search
Local=true; Description=GetListaPraias_Search; Fetch=DataSourceFetch.OnDemand; MaxRecords=MaxRecords
- Fonte: ListaPraias
- CalculatedAttribute Distancia: Value=0.0
- CalculatedAttribute EhFavorita: Value=0
- CalculatedAttribute Ordem: Value='If(Client.OrdenarPor = 1, If(PorConfirmar = 1, 1000, 0) - ListaPraias.BeachScore,\nIf(Client.OrdenarPor = 2, If(PorConfirmar = 1, 1000, 0) + If(ListaPraias.UserRatingsTotal < 20, 100, 0) - ListaPraias.Rating,\n(ListaPraias.Latitude - Latitude) * 111.32 * (ListaPraias.Latitude - Latitude) * 111.32\n+ (ListaPraias.Longitude - Longitude) * 87 * (ListaPraias.Longitude - Longitude) * 87))'
- CalculatedAttribute OrdemDistancia: Value='(ListaPraias.Latitude - Latitude) * 111.32 * (ListaPraias.Latitude - Latitude) * 111.32\n+ (ListaPraias.Longitude - Longitude) * 87 * (ListaPraias.Longitude - Longitude) * 87'
- CalculatedAttribute PorConfirmar: Value=If(Index(Client.CodigosPorConfirmar, "|" + ListaPraias.PlaceId + "|") >= 0, 1, 0)
- CalculatedAttribute Tranquila: Value=If(PorConfirmar = 0 and (ListaPraias.ClasseDeQualidade = "Excelente" or ListaPraias.ClasseDeQualidade = "Boa") and ListaPraias.Rating >= 4.4 and ListaPraias.UserRatingsTotal >= 20 and ListaPraias.UserRatingsTotal <= 500, 1, 0)
- Filtro: `Client.BeachOcean = False or ListaPraias.Oceano = 1 `
- Filtro: `Client.BeachRiver = False or ListaPraias.Fluvial = 1 `
- Filtro: `(Client.BlueFlag = False and Client.AguaBoa = False) or (Client.BlueFlag = True and ListaPraias.ClasseDeQualidade = "Excelente") or (Client.AguaBoa = True and (ListaPraias.ClasseDeQualidade = "Boa" or ListaPraias.ClasseDeQualidade = "Excelente"))`
- Filtro: `ListaPraias.Latitude  > Latitude - (Client.MaxKm / 111.32) and  ListaPraias.Latitude  < Latitude + (Client.MaxKm / 111.32)`
- Filtro: `ListaPraias.Longitude > Longitude - (Client.MaxKm / 87)  and   ListaPraias.Longitude < Longitude + (Client.MaxKm / 87)`
- Filtro: `Client.QuietBeach = False or Tranquila = 1`
- Sort : Attribute=Ordem; SortDirection=Sort.Ascending
- Sort : Attribute=OrdemDistancia; SortDirection=Sort.Ascending
- Sort : Attribute=ListaPraias.BeachScore; SortDirection=Sort.Descending

### GetPraiasMuitoProcuradas
Local=true; Description=Praias com mais de 2000 votos. As que ficam ao lado não contam como tranquilas. O máximo é obrigatório nos ecrãs: um milhão, para nunca cortar a lista.; Fetch=DataSourceFetch.OnDemand; MaxRecords=1000000
- Fonte: ListaPraias
- Filtro: `ListaPraias.UserRatingsTotal > 2000`

### GetTodasPraias
Local=true; Description=Todas as praias guardadas no telefone, para a procura por nome. Só é lida quando se começa a escrever. O máximo é obrigatório nos ecrãs: um milhão, para nunca cortar a lista.; Fetch=DataSourceFetch.OnDemand; MaxRecords=1000000
- Fonte: ListaPraias
- Sort : Attribute=ListaPraias.NomePraia; SortDirection=Sort.Ascending

## CSS do ecrã/bloco
```css
/* Mapa: o marcador da posicao do utilizador (cor c92a2a, em MarcadorPosicao) fica por cima dos outros e deixa passar o toque para as praias. */
.leaflet-marker-icon[src*="c92a2a"] {
    z-index: 10000 !important;
    pointer-events: none !important;
}

```

## Ações

### ScreenAction AbrirPraiaOnClick
_Guarda a pesquisa, para a repor ao voltar, e abre o detalhe da praia._
- InputParameter **PraiaId**: ListaPraias.Id — Praia a abrir.
- InputParameter **DistanciaKm**: Decimal — Distância em km até ao utilizador.
#2 JAVASCRIPT LerVistaMapa () — Lê o zoom e o centro do mapa dos resultados. → ficheiro js/screen_Pesquisar__AbrirPraiaOnClick__LerVistaMapa.js; saídas: Zoom, Centro
#3 ATRIBUI [Guardar pesquisa]
    Client.PesquisaLatitude = Latitude
    Client.PesquisaLongitude = Longitude
    Client.UltimaVistaMapa = VerMapa
    Client.PraiaAbertaEm = CurrDateTime()
    Client.UltimoZoomMapa = If(VerMapa, LerVistaMapa.Zoom, 0)
    Client.UltimoCentroMapa = If(VerMapa, LerVistaMapa.Centro, "")
    Client.PesquisaLocalidade = Localidade
    Client.PesquisaRegiao = LocalidadeRegiao
    Client.DiaSugestoes = If(DiaEscolhido = 0, NullDate(), AddDays(CurrDate(), DiaEscolhido))
#4 NAVEGA → DetalhePraia(PraiaId: PraiaId, Distancia: DecimalToText(Round(DistanciaKm, 3)), DistanciaDe: Localidade) 

### ScreenAction OnInitialize
#2 ATRIBUI [Dia de hoje]
    Hoje = CurrDate()
#3 ATRIBUI [Raio inicial]
    Client.MaxKm = If(Client.MaxKm = 0, 40, Client.MaxKm)
    RaioInicial = Client.MaxKm
#4 SE [Abriu uma praia há menos de 30 min?] `Client.PraiaAbertaEm <> NullDate() and DiffMinutes(Client.PraiaAbertaEm, CurrDateTime()) < 30 and (Client.PesquisaLatitude <> 0 or Client.PesquisaLongitude <> 0)`
  SIM:
    #5 ATRIBUI [Repor pesquisa]
        Latitude = Client.PesquisaLatitude
        Longitude = Client.PesquisaLongitude
        VerMapa = Client.UltimaVistaMapa
        Client.PraiaAbertaEm = NullDate()
        IsLoading = True
        ZoomMapa = Client.UltimoZoomMapa
        CentroMapa = Client.UltimoCentroMapa
        PraiaNoMapa = -1
        Localidade = Client.PesquisaLocalidade
        LocalidadeRegiao = Client.PesquisaRegiao
        LocalidadeTexto = Client.PesquisaLocalidade
        NoutraLocalidade = Client.PesquisaLocalidade <> ""
        DiaEscolhido = If(Client.DiaSugestoes > CurrDate() and DiffDays(CurrDate(), Client.DiaSugestoes) <= 6, DiffDays(CurrDate(), Client.DiaSugestoes), 0)
    #6 FIM
  NÃO:
    #7 FIM

### ScreenAction OnReady
_Ao voltar do detalhe de uma praia, repõe a pesquisa sem pedir o GPS. Depois vê se há praias novas no servidor, sem parar o ecrã, e atualiza o que estiver à vista._
#2 SE [Há pesquisa para repor?] `IsLoading`
  SIM:
    #3 CHAMA GetNetworkStatus = GetNetworkStatus()
    #4 ATRIBUI [Rede]
        SemRede = not GetNetworkStatus.IsOnline
    #5 CHAMA FindBeaches = FindBeaches()
    #6 CHAMA AtualizarPraias = AtualizarPraias(Forcar: False)
    #7 SE [Há praias novas?] `AtualizarPraias.Mudou`
      SIM:
        #8 CHAMA MostrarPraiasNovas = MostrarPraiasNovas()
        #9 FIM
      NÃO:
        #10 FIM
  NÃO:
    → vai para #6

### ScreenAction FindBeaches
#2 REFRESH GetPraiasMuitoProcuradas
#3 REFRESH GetListaPraias_Search
#4 FIM

### ScreenAction MostrarPraiasNovas
_Volta a ler as praias depois de uma atualização: a procura por nome e os resultados que estiverem à vista._
#2 REFRESH GetTodasPraias
#3 CHAMA NomeOnChange = NomeOnChange()
#4 SE [Há resultados à vista?] `EmResultados`
  SIM:
    #5 ATRIBUI [Fechar a praia do mapa]
        PraiaNoMapa = -1
    #6 CHAMA FindBeaches = FindBeaches()
    #7 FIM
  NÃO:
    #8 FIM

### ScreenAction NomeOnChange
_Procura praias pelo nome à medida que se escreve. Não usa o GPS nem a internet._
#2 ATRIBUI [Duas letras ou mais]
    AProcurarNome = Length(Trim(TextoProcura)) >= 2
#3 SE [Há o que procurar?] `AProcurarNome`
  SIM:
    #4 SE [Praias já lidas?] `GetTodasPraias.IsDataFetched`
      SIM:
        #5 CHAMA ListFilter = ListFilter(Condition: NomeCorresponde(ListaPraias.NomePraia, TextoProcura), SourceList: GetTodasPraias.List)
        #6 ATRIBUI [Resultados]
            PraiasPorNome = ListFilter.FilteredList mapTo { Id: ListaPraias.Id, NomePraia: ListaPraias.NomePraia, Fluvial: ListaPraias.Fluvial, BeachScore: ListaPraias.BeachScore, ClasseDeQualidade: ListaPraias.ClasseDeQualidade, Distancia: If(Client.UltimaLatitude = 0 and Client.UltimaLongitude = 0, -1, Sqrt(Power((ListaPraias.Latitude - Client.UltimaLatitude) * 111.32, 2) + Power((ListaPraias.Longitude - Client.UltimaLongitude) * 87, 2))), PorConfirmar: AvaliacaoPorConfirmar(ListaPraias.PlaceId) }
        #7 FIM
      NÃO:
        #8 REFRESH GetTodasPraias
        → vai para #5
  NÃO:
    #9 FIM

### ScreenAction AgruparPraiasNoMapa
_Junta num círculo as praias cujos marcadores ficariam uns em cima dos outros. O círculo mostra quantas são e abre com um toque ou com o zoom._
#2 JAVASCRIPT LigarGrupos (Lingua: GetCurrentLocale()) — O OutSystemsMaps só agrupa marcadores no Google Maps, por isso no Leaflet é feito aqui. → ficheiro js/screen_Pesquisar__AgruparPraiasNoMapa__LigarGrupos.js; saídas: 
#3 FIM

### ScreenAction AoRegressar
_Volta a sugerir praias com o tempo de agora. O dia escolhido continua a ser o mesmo dia do calendário, ou hoje se já passou._
- InputParameter **DiasPassados**: Integer
#2 ATRIBUI [Mesmo dia do calendário]
    DiaEscolhido = If(DiaEscolhido > DiasPassados, DiaEscolhido - DiasPassados, 0)
    Hoje = CurrDate()
#3 SE [Está nos resultados?] `EmResultados`
  SIM:
    #4 ATRIBUI [Pede outra vez]
        SugestoesChave = ""
        SugestoesEstado = If(DiasPassados > 0, 1, SugestoesEstado)
    #5 CHAMA SugerirPraias = SugerirPraias()
    #6 FIM
  NÃO:
    #7 FIM

### ScreenAction SugerirPraias
_Sugere até 3 praias dos resultados para o dia escolhido, pelo BeachScore, distância, vento e tempo: o de agora, ou a previsão para esse dia. Só envia as coordenadas das praias._
- LocalVariable **Chave**: Text — Identifica a pesquisa: centro, raio, filtros, versão das praias e dia.
#2 ATRIBUI [Pesquisa atual]
    Chave = Latitude + "|" + Longitude + "|" + Client.MaxKm + "|" + Client.BeachOcean + "|" + Client.BeachRiver + "|" + Client.BlueFlag + "|" + Client.AguaBoa + "|" + Client.QuietBeach + "|" + Client.VersaoPraias + "|" + FormatDateTime(AddDays(CurrDate(), DiaEscolhido), "yyyy-MM-dd")
#3 SE [Nada a pedir?] `GetListaPraias_Search.List.Length <= 3 or (SugestoesChave = Chave and SugestoesEstado <> 3)`
  SIM:
    #4 FIM
  NÃO:
    #5 ATRIBUI [A ver o tempo]
        SugestoesEstado = If(SugestoesChave = "" and SugestoesEstado = 2, 2, 1)
        SugestoesChave = Chave
    #6 JSONSerialize JSONPraias Data=GetListaPraias_Search.List; SerializeDefaultValues=true
    #7 JAVASCRIPT PedirSugestoes (Lingua: GetCurrentLocale(), Chave: Chave, Raio: Client.MaxKm, Dia: If(DiaEscolhido = 0, "", FormatDateTime(AddDays(CurrDate(), DiaEscolhido), "yyyy-MM-dd")), Praias: JSONPraias.JSON) — Nunca falha: sem internet ou sem resposta em 8 segundos, devolve Lido a False. Dia vazio pede o tempo de agora; com uma data (2026-12-26), a previsão para esse dia. → ficheiro js/screen_Pesquisar__SugerirPraias__PedirSugestoes.js; saídas: Lido, Sugestoes
    #8 JSONDeserialize SugestoesLidas DataType=List<PraiaSugerida>; JSONString=PedirSugestoes.Sugestoes
    #9 SE [Ainda é esta pesquisa?] `SugestoesChave = Chave`
      SIM:
        #10 ATRIBUI [Sugestões]
            Sugestoes = SugestoesLidas.Data
            SugestoesEstado = If(PedirSugestoes.Lido, 2, 3)
        #11 FIM
      NÃO:
        #12 FIM
EM CASO DE ERRO (eSpace.AllExceptions):
  #13 ExceptionHandler AllExceptions AbortTransaction=false; Exception=eSpace.AllExceptions
  #14 ATRIBUI [Sem sugestões]
      SugestoesEstado = 3
  #15 FIM

### ScreenAction DistanciaOnValueChange
- InputParameter **RangeSliderId**: Text
- InputParameter **Value**: Decimal
#2 ATRIBUI []
    Client.MaxKm = Value
#3 FIM

### ScreenAction EscolherLocalidadeOnClick
_Fica com a localidade escolhida e mostra as praias à volta dela._
- InputParameter **Nome**: Text
- InputParameter **Regiao**: Text
- InputParameter **Lat**: Decimal
- InputParameter **Lon**: Decimal
#2 ATRIBUI [Localidade escolhida]
    Localidade = Nome
    LocalidadeRegiao = Regiao
    LocalidadeTexto = Nome
    LocalidadeAviso = ""
    Latitude = Lat
    Longitude = Lon
#3 CHAMA ListClear = ListClear(List: Localidades)
#4 CHAMA PesquisarNaLocalidade = PesquisarNaLocalidade()
#5 FIM

### ScreenAction PesquisarNaLocalidade
_Mostra as praias à volta da localidade escolhida. Não usa o GPS._
#2 ATRIBUI [A pesquisar]
    IsLoading = True
#3 AGREGADO GetHaPraias MaxRecords=1
    - Fonte: ListaPraias
#4 SE [Há praias no telefone?] `not GetHaPraias.List.Empty`
  SIM:
    #5 CHAMA FindBeaches = FindBeaches()
    #6 FIM
  NÃO:
    #7 CHAMA AtualizarPraias = AtualizarPraias(Forcar: False)
    #8 SE [Já há praias?] `AtualizarPraias.Sucesso`
      SIM:
        → vai para #5
      NÃO:
        #9 MENSAGEM Warning: Traduzir("Ainda não há praias no telefone. Ligue-se à internet e toque em Sincronizar Praias.")
        #10 ATRIBUI [Já acabou]
            IsLoading = False
        #11 NAVEGA → Informacao() 

### ScreenAction FavouriteBeachOnClick
_Junta a praia aos favoritos, ou tira-a se já lá estiver._
#2 SE [Ainda a guardar?] `Index(CoracoesAGuardar, "|" + GetListaPraias_Search.List.Current.ListaPraias.Id + "|") <> -1`
  SIM:
    #3 FIM
  NÃO:
    #4 ATRIBUI [Um toque de cada vez]
        CoracoesAGuardar = CoracoesAGuardar + "|" + GetListaPraias_Search.List.Current.ListaPraias.Id + "|"
    #5 AGREGADO GetFavoritaExistente MaxRecords=50
        - Fonte: PraiasFavoritas
        - Filtro: `PraiasFavoritas.BeachName = GetListaPraias_Search.List.Current.ListaPraias.NomePraia`
    #6 CHAMA MesmaFavorita = ListFilter(SourceList: GetFavoritaExistente.List, Condition: Abs(TextToDecimal(PraiasFavoritas.Latitude) - GetListaPraias_Search.List.Current.ListaPraias.Latitude) < 0.0005 and Abs(TextToDecimal(PraiasFavoritas.Longitude) - GetListaPraias_Search.List.Current.ListaPraias.Longitude) < 0.0005)
    #7 SE [Já é favorita?] `not MesmaFavorita.FilteredList.Empty`
      SIM:
        #8 PARA CADA [] em MesmaFavorita.FilteredList
            #9 CHAMA DeletePraiasFavoritas = PraiasFavoritas.DeleteAction(Id: MesmaFavorita.FilteredList.Current.PraiasFavoritas.Id)
            → vai para #8
          DEPOIS:
        #10 ATRIBUI [Coração vazio]
            GetListaPraias_Search.List.Current.EhFavorita = 0
            CoracoesAGuardar = Replace(CoracoesAGuardar, "|" + GetListaPraias_Search.List.Current.ListaPraias.Id + "|", "")
        #11 MENSAGEM Success: Traduzir("Praia removida dos favoritos")
        #12 FIM
      NÃO:
        #13 CHAMA CreatePraiasFavoritas = PraiasFavoritas.CreateAction(Source: { PraiasFavoritas: { Id: NullIdentifier(), Image: NullBinary(), Latitude: GetListaPraias_Search.List.Current.ListaPraias.Latitude, Longitude: GetListaPraias_Search.List.Current.ListaPraias.Longitude, BeachName: GetListaPraias_Search.List.Current.ListaPraias.NomePraia, GoogleRating: GetListaPraias_Search.List.Current.ListaPraias.Rating, GoogleVotes: GetListaPraias_Search.List.Current.ListaPraias.UserRatingsTotal, Fluvial: GetListaPraias_Search.List.Current.ListaPraias.Fluvial, BeachScore: GetListaPraias_Search.List.Current.ListaPraias.BeachScore } })
        #14 ATRIBUI [Coração cheio]
            GetListaPraias_Search.List.Current.EhFavorita = 1
            CoracoesAGuardar = Replace(CoracoesAGuardar, "|" + GetListaPraias_Search.List.Current.ListaPraias.Id + "|", "")
        #15 MENSAGEM Success: Traduzir("Praia adicionada aos favoritos")
        #16 FIM
EM CASO DE ERRO (eSpace.AllExceptions):
  #17 ExceptionHandler AllExceptions AbortTransaction=false; Exception=eSpace.AllExceptions
  #18 ATRIBUI [Já pode tocar]
      CoracoesAGuardar = Replace(CoracoesAGuardar, "|" + GetListaPraias_Search.List.Current.ListaPraias.Id + "|", "")
  #19 MENSAGEM Error: Traduzir("Não foi possível guardar a alteração. Tente de novo.")
  #20 FIM

### ScreenAction FiltrarOnClick
_Abre ou fecha os filtros dos resultados, com os valores da pesquisa atual._
#2 ATRIBUI [Filtros atuais]
    FiltrosAbertos = not FiltrosAbertos
    FiltroTipo = If(Client.BeachOcean, 1, If(Client.BeachRiver, 2, 0))
    FiltroAgua = If(Client.AguaBoa, 1, If(Client.BlueFlag, 2, 0))
#3 FIM

### ScreenAction FiltroOnChange
_Volta a pesquisar com os filtros escolhidos nos resultados e enquadra o mapa de novo._
#2 ATRIBUI [Filtros da pesquisa]
    Client.BeachOcean = FiltroTipo = 1
    Client.BeachRiver = FiltroTipo = 2
    Client.BlueFlag = FiltroAgua = 2
    Client.AguaBoa = FiltroAgua = 1
    PraiaNoMapa = -1
    ZoomMapa = 0
    CentroMapa = ""
#3 JAVASCRIPT EnquadrarMapa () — Com o mapa aberto, espera pelos novos marcadores e mostra-os todos. → ficheiro js/screen_Pesquisar__FiltroOnChange__EnquadrarMapa.js; saídas: 
#4 CHAMA FindBeaches = FindBeaches()
#5 FIM

### ScreenAction GetListaPraias_SearchOnAfterFetch
#2 CHAMA ListClear = ListClear(List: PraiasDummieList)
#3 ATRIBUI []
    PraiasDeleted = NullIdentifier()
    RaioInicial = Client.MaxKm
#4 SE [Empty?] `GetListaPraias_Search.List.Empty`
  SIM:
    #5 ATRIBUI []
        IsLoading = False
    #6 SE [Já está nos resultados?] `EmResultados`
      SIM:
        #7 FIM
      NÃO:
        #8 MENSAGEM : If(Latitude < 36.2 or Latitude > 42.9 or Longitude < -10.5 or Longitude > -5.2, Traduzir("A app só tem praias de Portugal continental. Procure noutra localidade."), Traduzir("Não foram encontradas praias num raio de ") + Client.MaxKm + " km" + If(Localidade = "", "", Traduzir(" de ") + Localidade) + Traduzir(". Aumente a distância ou altere os filtros."))
        #9 FIM
  NÃO:
    #10 AGREGADO GetFavoritas MaxRecords=2000
        - Fonte: PraiasFavoritas
    #11 PARA CADA [] em GetListaPraias_Search.List
        #12 CHAMA JaFavorita = ListAny(List: GetFavoritas.List, Condition: PraiasFavoritas.BeachName = GetListaPraias_Search.List.Current.ListaPraias.NomePraia and Abs(TextToDecimal(PraiasFavoritas.Latitude) - GetListaPraias_Search.List.Current.ListaPraias.Latitude) < 0.0005 and Abs(TextToDecimal(PraiasFavoritas.Longitude) - GetListaPraias_Search.List.Current.ListaPraias.Longitude) < 0.0005)
        #13 CHAMA JuntoDePraiaCheia = ListAny(Condition: GetListaPraias_Search.List.Current.Tranquila = 1 and Power((ListaPraias.Latitude - GetListaPraias_Search.List.Current.ListaPraias.Latitude) * 111.32, 2)   + Power((ListaPraias.Longitude - GetListaPraias_Search.List.Current.ListaPraias.Longitude) * 87, 2) <= 0.25, List: GetPraiasMuitoProcuradas.List)
        #14 ATRIBUI [Calcular Distancia e Tranquila]
            GetListaPraias_Search.List.Current.Distancia = Round(Sqrt(     Power((GetListaPraias_Search.List.Current.ListaPraias.Latitude - Latitude) * 111.32, 2)   + Power((GetListaPraias_Search.List.Current.ListaPraias.Longitude - Longitude) * 87, 2) ), 3)
            GetListaPraias_Search.List.Current.Tranquila = If(JuntoDePraiaCheia.Result, 0, GetListaPraias_Search.List.Current.Tranquila)
            GetListaPraias_Search.List.Current.Ordem = Round(GetListaPraias_Search.List.Current.Ordem, 3)
            GetListaPraias_Search.List.Current.OrdemDistancia = Round(GetListaPraias_Search.List.Current.OrdemDistancia, 3)
            GetListaPraias_Search.List.Current.EhFavorita = If(JaFavorita.Result, 1, 0)
        → vai para #11
      DEPOIS:
    #15 CHAMA ListAppendAll = ListAppendAll(SourceList: GetListaPraias_Search.List mapTo { Distancia: Distancia, Tranquila: Tranquila }, List: PraiasDummieList)
    #16 PARA CADA [] em PraiasDummieList
        #17 SE [Fora do raio ou não tranquila?] `PraiasDummieList.Current.Distancia > Client.MaxKm or (Client.QuietBeach and PraiasDummieList.Current.Tranquila = 0)`
          SIM:
            #18 CHAMA ListRemove = ListRemove(List: GetListaPraias_Search.List, Position: PraiasDummieList.CurrentRowNumber - PraiasDeleted)
            #19 ATRIBUI []
                PraiasDeleted = PraiasDeleted + 1
            → vai para #16
          NÃO:
            → vai para #16
      DEPOIS:
    #20 ATRIBUI []
        IsLoading = False
        EmResultados = EmResultados or not GetListaPraias_Search.List.Empty
    #21 SE [Nenhuma no raio?] `GetListaPraias_Search.List.Empty`
      SIM:
        #22 SE [Já está nos resultados?] `EmResultados`
          SIM:
            #23 FIM
          NÃO:
            #24 MENSAGEM : If(Latitude < 36.2 or Latitude > 42.9 or Longitude < -10.5 or Longitude > -5.2, Traduzir("A app só tem praias de Portugal continental. Procure noutra localidade."), Traduzir("Não foram encontradas praias num raio de ") + Client.MaxKm + " km" + If(Localidade = "", "", Traduzir(" de ") + Localidade) + Traduzir(". Aumente a distância ou altere os filtros."))
            #25 FIM
      NÃO:
        #26 CHAMA SugerirPraias = SugerirPraias()
        #27 FIM
NOTA: Uma praia a menos de 500 m de outra com mais de 2000 votos não conta como tranquila. O 0.25 é 0,5 km ao quadrado.
NOTA: Dummie para iterar a lista original e ver a distancia

### ScreenAction LimparFiltrosOnClick
_Tira todos os filtros, menos a distância, e volta a pesquisar._
#2 ATRIBUI [Sem filtros]
    FiltroTipo = 0
    FiltroAgua = 0
    Client.QuietBeach = False
#3 CHAMA FiltroOnChange = FiltroOnChange()
#4 FIM

### ScreenAction LimparLocalidadeOnClick
_Apaga a localidade escrita._
#2 ATRIBUI [Limpar texto]
    LocalidadeTexto = ""
#3 CHAMA LocalidadeOnChange = LocalidadeOnChange()
#4 FIM

### ScreenAction LocalidadeOnChange
_O texto mudou: a localidade escolhida antes deixa de valer._
#2 ATRIBUI [Esquecer a escolhida]
    Localidade = ""
    LocalidadeRegiao = ""
    LocalidadeAviso = ""
#3 CHAMA ListClear = ListClear(List: Localidades)
#4 FIM

### ScreenAction LimparNomeOnClick
_Apaga o nome procurado e volta a mostrar os filtros._
#2 ATRIBUI [Limpar procura]
    TextoProcura = ""
    AProcurarNome = False
#3 FIM

### ScreenAction LocalizarPraiasOnClick
_Pesquisa à volta do utilizador ou da localidade escrita, conforme o que estiver escolhido._
#2 SE [Noutra localidade?] `NoutraLocalidade`
  SIM:
    #3 CHAMA ProcurarLocalidadeOnClick = ProcurarLocalidadeOnClick()
    #4 FIM
  NÃO:
    #5 CHAMA PesquisarPraiasOnClick = PesquisarPraiasOnClick()
    #6 FIM

### ScreenAction PesquisarPraiasOnClick
#2 ATRIBUI []
    IsLoading = True
#3 CHAMA CheckLocationPlugin = CheckLocationPlugin()
#4 SE [GPS Is Available?] `CheckLocationPlugin.IsAvailable`
  SIM:
    #5 AGREGADO GetListaPraias MaxRecords=1
        - Fonte: ListaPraias
        - Sort : Attribute=ListaPraias.NomePraia; SortDirection=Sort.Ascending
    #6 SE [Empty?] `GetListaPraias.List.Empty`
      SIM:
        #7 CHAMA AtualizarPraias = AtualizarPraias(Forcar: False)
        #8 SE [Já há praias?] `AtualizarPraias.Sucesso`
          SIM:
            #9 CHAMA GetLocation = GetLocation(MaximumAge: 60000, EnableLocationFallback: True, EnableHighAccuracy: True, Timeout: 15000)
            #10 SE [Success?] `GetLocation.Success`
              SIM:
                #11 ATRIBUI [GPS Coords]
                    Latitude = GetLocation.Location.Latitude
                    Longitude = GetLocation.Location.Longitude
                    Client.UltimaLatitude = GetLocation.Location.Latitude
                    Client.UltimaLongitude = GetLocation.Location.Longitude
                    Localidade = ""
                    LocalidadeRegiao = ""
                #12 CHAMA FindBeaches = FindBeaches()
                #13 FIM
              NÃO:
                #14 CHAMA IsDesktop = IsDesktop()
                #15 SE [IsDesktop?] `IsDesktop.IsDesktop`
                  SIM:
                    #16 MENSAGEM : Traduzir("Autorize o navegador a usar o GPS, ou procure noutra localidade.")
                    #17 ATRIBUI []
                        IsLoading = False
                    #18 FIM
                  NÃO:
                    #19 MENSAGEM Error: Traduzir("Não foi possível saber onde está. Ligue a localização do telefone e autorize a app a usá-la, ou procure noutra localidade.")
                    #20 ATRIBUI []
                        IsLoading = False
                    #21 FIM
          NÃO:
            #22 MENSAGEM : Traduzir("Ainda não há praias no telefone. Ligue-se à internet e toque em Sincronizar Praias.")
            #23 ATRIBUI []
                IsLoading = False
            #24 NAVEGA → Informacao() 
      NÃO:
        → vai para #9
  NÃO:
    #25 MENSAGEM Error: Traduzir("Sem GPS. Pode procurar noutra localidade.")
    #26 ATRIBUI []
        IsLoading = False
    #27 FIM
(solto) Message  IsDisabled=true; Message=GetLocation.Location.Latitude + " / " + GetLocation.Location.Longitude + " / " +  GetLocation.Location.Altitude

### ScreenAction ProcurarLocalidadeOnClick
_Pergunta ao Open-Meteo onde fica a localidade escrita. Se houver só uma, pesquisa logo; se houver várias, deixa escolher._
#2 SE [Já escolhida?] `Localidade <> ""`
  SIM:
    #3 CHAMA PesquisarNaLocalidade = PesquisarNaLocalidade()
    #4 FIM
  NÃO:
    #5 SE [Há o que procurar?] `Length(Trim(LocalidadeTexto)) >= 2`
      SIM:
        #6 ATRIBUI [A procurar]
            LocalidadeAviso = ""
            IsLoading = True
        #7 JAVASCRIPT PedirLocalidades (Nome: LocalidadeTexto) — Nunca falha: sem internet ou sem resposta em 8 segundos, devolve Lido a False. → ficheiro js/screen_Pesquisar__ProcurarLocalidadeOnClick__PedirLocalidades.js; saídas: Lido, Localidades
        #8 JSONDeserialize LocalidadesLidas DataType=List<Localidade>; JSONString=PedirLocalidades.Localidades
        #9 ATRIBUI [Localidades]
            Localidades = LocalidadesLidas.Data
            IsLoading = False
            LocalidadeAviso = If(not PedirLocalidades.Lido, Traduzir("Não foi possível procurar a localidade. Verifique a internet e tente de novo."), If(Localidades.Empty, Traduzir("Não encontrámos “") + Trim(LocalidadeTexto) + Traduzir("” em Portugal. Experimente uma cidade, vila ou aldeia."), ""))
        #10 SE [Só há uma?] `Localidades.Length = 1`
          SIM:
            #11 CHAMA EscolherLocalidadeOnClick = EscolherLocalidadeOnClick(Lon: Localidades[0].Longitude, Regiao: Localidades[0].Regiao, Nome: Localidades[0].Nome, Lat: Localidades[0].Latitude)
            #12 FIM
          NÃO:
            #13 JAVASCRIPT MostrarResposta (Id: OndeProcurar.Id) — O botão Localizar Praias fica em baixo e a resposta aparece em cima: sem isto podia ficar fora do ecrã. → ficheiro js/screen_Pesquisar__ProcurarLocalidadeOnClick__MostrarResposta.js; saídas: 
            #14 FIM
      NÃO:
        #15 ATRIBUI [Falta o nome]
            LocalidadeAviso = Traduzir("Escreva o nome de uma cidade, vila ou aldeia.")
        → vai para #13

### ScreenAction MarcadorOnClick
_Abre no mapa o cartão da praia tocada. Com -1, fecha-o._
- InputParameter **Posicao**: Integer — Posição da praia na lista de resultados.
#2 ATRIBUI [Praia aberta]
    PraiaNoMapa = Posicao
#3 FIM

### ScreenAction NavigateGPSOnClick
_Navigates to the Google Maps location_
- InputParameter **Lat**: Text
- InputParameter **Long**: Text
#2 NAVEGA → RedirectToURL(URL: "https://www.google.com/maps?q=" + Lat  + ","  +  Long) 

### ScreenAction NovaPesquisaOnClick
_Limpa os resultados e volta a mostrar os filtros._
#2 ATRIBUI [Manter o raio, voltar à lista]
    RaioInicial = Client.MaxKm
    VerMapa = False
    PraiaNoMapa = -1
    ZoomMapa = 0
    CentroMapa = ""
    EmResultados = False
    FiltrosAbertos = False
#3 CHAMA ListClear = ListClear(List: GetListaPraias_Search.List)
#4 FIM

### ScreenAction OceanOnChange
#2 ATRIBUI []
    Client.BeachRiver = False
#3 FIM

### ScreenAction OnScrollEnding
- LocalVariable **IncrementRecords**: Integer = 20
#2 SE [IsDataFetched?] `GetListaPraias_Search.IsDataFetched`
  SIM:
    #3 SE [] `GetListaPraias_Search.List.Length >= MaxRecords - IncrementRecords`
      SIM:
        #4 ATRIBUI [MaxRecords += IncrementRecords]
            MaxRecords = MaxRecords + IncrementRecords
        #5 REFRESH GetListaPraias_Search
        #6 FIM
      NÃO:
        #7 FIM
  NÃO:
    #8 FIM
NOTA: Avoid calls after all data is fetched.

### ScreenAction RiverOnChange
#2 ATRIBUI []
    Client.BeachOcean = False
#3 FIM

### ScreenAction VistaOnChange
_Ao trocar entre lista e mapa, fecha a praia aberta, volta a enquadrar todas as praias e vê se há internet._
#2 CHAMA GetNetworkStatus = GetNetworkStatus()
#3 ATRIBUI [Rede, praia aberta e mapa]
    SemRede = not GetNetworkStatus.IsOnline
    PraiaNoMapa = -1
    ZoomMapa = 0
    CentroMapa = ""
#4 FIM

## Árvore de widgets
- Block Layout
  - Placeholder #Bottom
    - Block BottomBar (ActiveItem: 0)
  - Placeholder #Title
    - Text "Pesquisar Praias" {CustomStyle=font-style: normal; font-weight: normal;}
  - Placeholder #HeaderRight
    - Link
        ⚡OnClick → Pesquisar()
        @aria-label = Traduzir("Ir para a pesquisa")
      - Icon {Icon=search}
  - Placeholder #Content
    - If {Condition=not EmResultados; DesignMode=DesignMode.ShowTrueOrPreview}
      SIM:
        - Container #ProcurarPorNome {CustomStyle=position: relative; margin-left: 16px; margin-right: 16px;; Style="margin-top-base"}
          - Container {CustomStyle=position: absolute; left: 0; top: 0; width: 44px; height: 100%; display: flex; align-items: center; justify-content: center; z-index: 1; pointer-events: none; color: var(--color-neutral-7);}
            - Icon {Icon=search; IconSize=NRWidgets.IconSize.FontSize}
          - Input #InputNome {MaxLength=60; Prompt=Traduzir("Procurar pelo nome da praia"); Variable=TextoProcura}
              ⚡OnChange → NomeOnChange()
              @aria-label = Traduzir("Procurar pelo nome da praia")
              @autocomplete = "off"
              @enterkeyhint = "search"
              @style = "padding-left: 44px; padding-right: 44px;"
          - If {Condition=TextoProcura <> ""}
            SIM:
              - Link #LimparNome
                  ⚡OnClick → LimparNomeOnClick()
                  @aria-label = Traduzir("Limpar")
                  @style = "position: absolute; right: 0; top: 0; width: 44px; height: 100%; display: flex; align-items: center; justify-content: center;"
                - Icon {Icon=times; IconSize=NRWidgets.IconSize.FontSize}
        - If {Condition=AProcurarNome}
          SIM:
            - Container #ResultadosNome {CustomStyle=text-align: left;; Style="margin-top-base"}
              - If {Condition=PraiasPorNome.Empty; DesignMode=DesignMode.ShowFalse}
                SIM:
                  - If {Condition=GetTodasPraias.IsDataFetched}
                    SIM:
                      - Container #SemPraiasComNome {CustomStyle=text-align: center; padding: 0 16px;}
                        - If {Condition=GetTodasPraias.List.Empty}
                          SIM:
                            - Text "Ainda não tem as praias guardadas no telefone."
                            - Container {Style="margin-top-base"}
                              - Button {Style="btn btn-primary"}
                                  ⚡OnClick → Informacao()
                                - Text "Sincronizar praias"
                          NÃO:
                            - Text "Nenhuma praia com esse nome."
                NÃO:
                  - Expression #TotalPorNome {CustomStyle=display: block; padding: 0 16px 8px 16px; font-size: 13px; color: var(--color-neutral-7);; Value=If(PraiasPorNome.Length = 1, Traduzir("1 praia"), PraiasPorNome.Length + Traduzir(" praias")) + If(Client.UltimaLatitude = 0 and Client.UltimaLongitude = 0, "", Traduzir(" · distâncias desde a sua última localização"))}
                  - List #ListaPorNome {AnimateItems=false; Source=PraiasPorNome}
                    - ListItem #PraiaPorNome {ExpandedInWebEditor=true}
                        ⚡OnClick → DetalhePraia(Distancia: DecimalToText(Round(PraiasPorNome.Current.Distancia, 3)), PraiaId: PraiasPorNome.Current.Id)
                      - Expression {CustomStyle=display: block; font-size: 16px;; Style="bold"; Value=PraiasPorNome.Current.NomePraia}
                      - Expression {CustomStyle=display: block; margin-top: 4px; margin-left: 0; font-size: 14px;; Style="bold text-primary"; Value=If(PraiasPorNome.Current.PorConfirmar, Traduzir("Avaliação por confirmar"), "BeachScore: " + FormatDecimal(PraiasPorNome.Current.BeachScore, 2, Traduzir(","), "")) + If(PraiasPorNome.Current.Distancia >= 0, Traduzir(" · a ") + FormatDecimal(PraiasPorNome.Current.Distancia, 1, Traduzir(","), "") + " km", "")}
                      - Expression {CustomStyle=display: block; margin-top: 4px; margin-left: 0; font-size: 14px;; Value=If(PraiasPorNome.Current.Fluvial = 1, Traduzir("Praia fluvial"), Traduzir("Praia de mar")) + Traduzir(" · Água: ") + Traduzir(If(PraiasPorNome.Current.ClasseDeQualidade = "", "sem dados", PraiasPorNome.Current.ClasseDeQualidade))}
        - Container #OndeProcurar {Animate=true; CustomStyle=margin-left: 16px; margin-right: 16px; text-align: center;; Style="margin-top-base"; Visible=not AProcurarNome; VisibleWasExpression=true}
          - Container {CustomStyle=margin-bottom: 4px; font-size: 13px; color: var(--color-neutral-7);}
            - Text "Procurar praias"
          - ButtonGroup #PertoOuLocalidade {Variable=NoutraLocalidade}
            - ButtonGroupItem #PertoDeMim {Value=False}
              - Text "Perto de mim"
            - ButtonGroupItem #NoutroSitio {Value=True}
              - Text "Noutra localidade"
          - If {Condition=NoutraLocalidade}
            SIM:
              - Form #FormLocalidade {Style="form"}
                - Container #CampoLocalidade {CustomStyle=position: relative; margin-top: 12px;}
                  - Container {CustomStyle=position: absolute; left: 0; top: 0; width: 44px; height: 100%; display: flex; align-items: center; justify-content: center; z-index: 1; pointer-events: none; color: var(--color-neutral-7);}
                    - Icon {Icon=map-marker; IconSize=NRWidgets.IconSize.FontSize}
                  - Input #InputLocalidade {MaxLength=60; Prompt=Traduzir("Cidade, vila ou aldeia"); Variable=LocalidadeTexto}
                      ⚡OnChange → LocalidadeOnChange()
                      @aria-label = Traduzir("Localidade onde procurar praias")
                      @autocomplete = "off"
                      @enterkeyhint = "search"
                      @style = "margin: 0; padding-left: 44px; padding-right: 44px;"
                  - If {Condition=LocalidadeTexto <> ""}
                    SIM:
                      - Link #LimparLocalidade
                          ⚡OnClick → LimparLocalidadeOnClick() BuiltInValidations=ValidationBehavior.ValidateAndContinue
                          @aria-label = Traduzir("Limpar")
                          @style = "position: absolute; right: 0; top: 0; width: 44px; height: 100%; display: flex; align-items: center; justify-content: center;"
                        - Icon {Icon=times; IconSize=NRWidgets.IconSize.FontSize}
                - Button #ProcurarComEnter {Enabled=not IsLoading; IsDefault=true; Style="btn btn-primary"}
                    ⚡OnClick → ProcurarLocalidadeOnClick() BuiltInValidations=ValidationBehavior.ValidateAndContinue
                    @style = "display: none;"
                  - Text "Procurar"
              - If {Condition=Localidade <> "" and LocalidadeRegiao <> ""}
                SIM:
                  - Expression #LocalidadeEscolhida {CustomStyle=display: block; margin-top: 8px; margin-left: 0; font-size: 13px; color: var(--color-neutral-7);; Value=Localidade + ", " + TraduzirRegiao(LocalidadeRegiao)}
              - If {Condition=LocalidadeAviso <> ""}
                SIM:
                  - Container #AvisoLocalidade {CustomStyle=margin-top: 8px; padding: 8px 12px; border-radius: 8px; font-size: 14px; text-align: left; background-color: var(--aviso-fundo); color: var(--aviso-texto);}
                      @role = "alert"
                    - Expression {Value=LocalidadeAviso}
              - If {Condition=Localidades.Length > 1}
                SIM:
                  - Container #EscolherLocalidade {CustomStyle=margin-top: 12px; text-align: left;}
                    - Container {CustomStyle=margin-bottom: 8px; font-size: 14px; font-weight: bold;}
                      - Text "Qual destas localidades?"
                    - List #ListaLocalidades {AnimateItems=false; Source=Localidades}
                        @disable-virtualization = True
                      - Link #UsarLocalidade
                          ⚡OnClick → EscolherLocalidadeOnClick(Lon: Localidades.Current.Longitude, Nome: Localidades.Current.Nome, Lat: Localidades.Current.Latitude, Regiao: Localidades.Current.Regiao)
                          @style = "display: block; margin-bottom: 8px; border-radius: 12px;"
                        - Container {CustomStyle=display: flex; align-items: center; gap: 12px; padding: 12px 16px; color: var(--color-neutral-9); font-weight: normal; text-align: left;}
                          - Container {CustomStyle=flex: 1 1 0; width: auto; min-width: 0;}
                            - Expression {CustomStyle=display: block; font-size: 14px;; Style="bold"; Value=Localidades.Current.Nome}
                            - Expression {CustomStyle=display: block; margin-top: 4px; margin-left: 0; font-size: 13px; color: var(--color-neutral-7);; Value=TraduzirRegiao(Localidades.Current.Regiao)}
                          - Icon {Icon=angle-right}
        - Container {Animate=true; CustomStyle=margin-right: 16px;; Style="margin-top-base"; Visible=not AProcurarNome; VisibleWasExpression=true}
          - Text "Distância em km:" {StyleClasses="heading2"}
        - Container {Animate=true; CustomStyle=margin-top: 40px;; Visible=not AProcurarNome; VisibleWasExpression=true}
          - Block RangeSlider #Distancia (OptionalConfigs: { ShowFloatingLabel: True }, MinValue: 1, Size: 75, MaxValue: 80, StartingValue: RaioInicial, Orientation: Entities.Orientation.Horizontal)
              ⚡OnValueChange → DistanciaOnValueChange(RangeSliderId: RangeSliderId, Value: Value)
        - Container {Animate=true; CustomStyle=text-align: center;; Style="margin-top-xl"; Visible=not AProcurarNome; VisibleWasExpression=true}
          - Container {CustomStyle=text-align: center;; Width=6 col}
            - Checkbox #Checkbox1 {Variable=Client.BeachOcean}
                ⚡OnChange → OceanOnChange()
            - Label #TextoCheckbox1 {CustomStyle=display: block; margin: 0; text-align: center; color: inherit;; TargetWidget=Checkbox1}
              - Text "Praia Oceano"
          - Container {CustomStyle=text-align: center;; Width=6 col}
            - Checkbox #Checkbox2 {Variable=Client.BeachRiver}
                ⚡OnChange → RiverOnChange()
            - Label #TextoCheckbox2 {CustomStyle=display: block; margin: 0; text-align: center; color: inherit;; TargetWidget=Checkbox2}
              - Text "Praia Fluvial"
          - Container {CustomStyle=text-align: center;; Style="margin-top-base"; Width=6 col}
            - Checkbox #Checkbox3 {Variable=Client.BlueFlag}
            - Label #TextoCheckbox3 {CustomStyle=display: block; margin: 0; text-align: center; color: inherit;; TargetWidget=Checkbox3}
              - Text "Água Excelente"
          - Container {CustomStyle=text-align: center;; Style="margin-top-base"; Width=6 col}
            - Checkbox #CheckboxAguaBoa {Variable=Client.AguaBoa}
            - Label #TextoCheckboxAguaBoa {CustomStyle=display: block; margin: 0; text-align: center; color: inherit;; TargetWidget=CheckboxAguaBoa}
              - Text "Água Boa"
        - Container {Animate=true; CustomStyle=text-align: center;; Style="margin-top-base"; Visible=not AProcurarNome; VisibleWasExpression=true}
          - Checkbox #CheckboxTranquilas {Variable=Client.QuietBeach}
          - Container {CustomStyle=text-align: center;}
            - Label #TextoCheckboxTranquilas {CustomStyle=display: block; margin: 0; text-align: center; color: inherit;; TargetWidget=CheckboxTranquilas}
              - Text "Mais tranquilas"
          - Container {CustomStyle=text-align: center; font-size: 12px;}
            - Text "Boa água, boa avaliação e poucos votos no Google"
        - If {Animate=true; Condition=not IsLoading and not AProcurarNome}
          SIM:
            - Container {CustomStyle=margin-top: 40px; text-align: center;}
              - Button {Enabled=If(Client.MaxKm <> NullIdentifier(),True,False); Style="btn btn-primary"}
                  ⚡OnClick → LocalizarPraiasOnClick()
                - Text "Localizar Praias"
        - If {Animate=true; Condition=IsLoading}
          SIM:
            - Container {CustomStyle=text-align: center;; Style="margin-top-base"}
              - Block Animate (AnimationType: Entities.AnimationType.LeftToRight)
                - Placeholder #Content
                  - Block Animate (Delay: 1500, AnimationType: Entities.AnimationType.Bounce)
                    - Placeholder #Content
                      - Block Animate (Delay: 3000, AnimationType: Entities.AnimationType.Spinner)
                        - Placeholder #Content
                          - Image {CustomStyle=color: #19b5fe;; Image=surfing; Width=2 col}
      NÃO:
        - If {Animate=true; Condition=EmResultados}
          SIM:
            - Container {Style="margin-top-base text-align-center"}
              - Button
                  ⚡OnClick → NovaPesquisaOnClick()
                - Text "Nova pesquisa"
            - If {Condition=Localidade <> ""}
              SIM:
                - Container #PertoDe {CustomStyle=text-align: center;; Style="margin-top-base"}
                  - Expression {CustomStyle=display: block; font-size: 16px;; Style="bold"; Value=Traduzir("Praias perto de ") + Localidade}
                  - Expression {CustomStyle=display: block; margin-top: 4px; margin-left: 0; font-size: 13px; color: var(--color-neutral-7);; Value=TraduzirRegiao(LocalidadeRegiao)}
            - Container #EscolherVista {Style="margin-top-base text-align-center"}
              - ButtonGroup #ListaOuMapa {Variable=VerMapa}
                  ⚡OnChange → VistaOnChange()
                - ButtonGroupItem #VerLista {Value=False}
                  - Text "Lista"
                - ButtonGroupItem #VerNoMapa {Value=True}
                  - Text "Mapa"
            - Container #FiltrosDosResultados {CustomStyle=margin-top: 16px; padding: 12px 16px; text-align: left; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
              - Container {CustomStyle=display: flex; align-items: center; justify-content: space-between; gap: 12px;}
                - Container #ResumoFiltros {CustomStyle=flex: 1 1 0; width: auto; min-width: 0;}
                    @aria-live = "polite"
                  - Expression #TotalResultados {CustomStyle=display: block; font-size: 16px;; Style="bold"; Value=If(GetListaPraias_Search.List.Empty, Traduzir("Nenhuma praia"), If(GetListaPraias_Search.List.Length = 1, Traduzir("1 praia"), GetListaPraias_Search.List.Length + Traduzir(" praias")))}
                  - Expression #FiltrosAtivos {CustomStyle=display: block; margin-top: 2px; margin-left: 0; font-size: 13px; color: var(--color-neutral-7);; Value=Traduzir("Até ") + Client.MaxKm + " km" + If(Client.BeachOcean, Traduzir(" · mar"), If(Client.BeachRiver, Traduzir(" · fluviais"), "")) + If(Client.AguaBoa, Traduzir(" · água boa ou excelente"), If(Client.BlueFlag, Traduzir(" · água excelente"), "")) + If(Client.QuietBeach, Traduzir(" · tranquilas"), "")}
                - Button #Filtrar {CustomStyle=flex: 0 0 auto; margin-left: 0;; Style="btn btn-small"}
                    ⚡OnClick → FiltrarOnClick()
                    @aria-expanded = If(FiltrosAbertos, "true", "false")
                  - Expression {Value=If(FiltrosAbertos, Traduzir("Fechar"), Traduzir("Filtrar"))}
              - If {Condition=FiltrosAbertos}
                SIM:
                  - Container #TipoDePraia {CustomStyle=margin-top: 16px;}
                    - Container {CustomStyle=margin-bottom: 4px; font-size: 13px; color: var(--color-neutral-7);}
                      - Text "Tipo de praia"
                    - ButtonGroup #FiltroTipoDePraia {Variable=FiltroTipo}
                        ⚡OnChange → FiltroOnChange()
                        @aria-label = Traduzir("Tipo de praia")
                      - ButtonGroupItem #ButtonGroupItem1 {Value=0}
                        - Text "Todas"
                      - ButtonGroupItem #ButtonGroupItem2 {Value=1}
                        - Text "Mar"
                      - ButtonGroupItem #ButtonGroupItem3 {Value=2}
                        - Text "Fluvial"
                  - Container #QualidadeDaAgua {CustomStyle=margin-top: 16px;}
                    - Container {CustomStyle=margin-bottom: 4px; font-size: 13px; color: var(--color-neutral-7);}
                      - Text "Qualidade da água"
                    - ButtonGroup #FiltroQualidadeDaAgua {Variable=FiltroAgua}
                        ⚡OnChange → FiltroOnChange()
                        @aria-label = Traduzir("Qualidade da água")
                      - ButtonGroupItem #ButtonGroupItem4 {Value=0}
                        - Text "Todas"
                      - ButtonGroupItem #ButtonGroupItem5 {Value=1}
                        - Text "Boa ou melhor"
                      - ButtonGroupItem #ButtonGroupItem6 {Value=2}
                        - Text "Excelente"
                  - Container #DistanciaMaxima {CustomStyle=margin-top: 16px;}
                    - Container {CustomStyle=margin-bottom: 4px; font-size: 13px; color: var(--color-neutral-7);}
                      - Text "Distância máxima, em km"
                    - ButtonGroup #FiltroDistanciaMaxima {Variable=Client.MaxKm}
                        ⚡OnChange → FiltroOnChange()
                        @aria-label = Traduzir("Distância máxima, em km")
                      - ButtonGroupItem #ButtonGroupItem7 {Value=5}
                        - Text "5"
                      - ButtonGroupItem #ButtonGroupItem8 {Value=10}
                        - Text "10"
                      - ButtonGroupItem #ButtonGroupItem9 {Value=20}
                        - Text "20"
                      - ButtonGroupItem #ButtonGroupItem10 {Value=40}
                        - Text "40"
                      - ButtonGroupItem #ButtonGroupItem11 {Value=80}
                        - Text "80"
                  - Container #SoTranquilas {CustomStyle=display: flex; align-items: center; justify-content: space-between; gap: 12px; margin-top: 16px;}
                    - Container {CustomStyle=flex: 1 1 0; width: auto; min-width: 0;}
                      - Container {CustomStyle=font-size: 14px;}
                        - Text "Só praias tranquilas"
                      - Container {CustomStyle=margin-top: 2px; font-size: 12px; color: var(--color-neutral-7);}
                        - Text "Boa água, boa avaliação e poucos votos no Google"
                    - Switch #FiltroTranquilas {Variable=Client.QuietBeach}
                        ⚡OnChange → FiltroOnChange()
                        @aria-label = Traduzir("Só praias tranquilas")
            - If {Condition=GetListaPraias_Search.List.Empty}
              SIM:
                - Container #SemResultados {CustomStyle=margin-top: 24px; text-align: center; font-size: 14px;}
                  - Expression {CustomStyle=display: block;; Value=Traduzir("Não há praias assim num raio de ") + Client.MaxKm + " km" + If(Localidade = "", "", Traduzir(" de ") + Localidade) + Traduzir(". Aumente a distância ou tire os outros filtros.")}
                  - Container {CustomStyle=margin-top: 12px;}
                    - Button #LimparFiltros {Style="btn btn-primary"; Visible=Client.BeachOcean or Client.BeachRiver or Client.BlueFlag or Client.AguaBoa or Client.QuietBeach}
                        ⚡OnClick → LimparFiltrosOnClick()
                      - Text "Tirar os filtros"
            - If {Condition=not VerMapa}
              SIM:
                - If {Condition=GetListaPraias_Search.List.Length > 3 and SugestoesEstado > 0 and not (SugestoesEstado = 2 and Sugestoes.Empty)}
                  SIM:
                    - Container #MelhoresHoje {CustomStyle=margin-top: 16px; padding: 0 16px; text-align: left; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
                      - Container {CustomStyle=padding: 12px 0;}
                        - Container {CustomStyle=font-size: 16px; font-weight: bold;}
                          - Expression {Value=Traduzir("Melhores para ") + If(DiaEscolhido = 0, Traduzir("hoje"), If(DiaEscolhido = 1, Traduzir("amanhã"), Trim(Substr(Traduzir("domingo     segunda     terça       quarta      quinta      sexta       sábado      "), DayOfWeek(AddDays(Hoje, DiaEscolhido)) * 12, 12))))}
                        - Container {CustomStyle=margin-top: 2px; font-size: 13px; color: var(--color-neutral-7);}
                          - Expression {Value=Traduzir("Pelo BeachScore, distância, vento e tempo ") + If(DiaEscolhido = 0, Traduzir("agora"), Traduzir("previsto para esse dia"))}
                      - Container #EscolherDia {CustomStyle=width: auto;; Style="escolher-dia"}
                        - ButtonGroup #DiaDasSugestoes {Variable=DiaEscolhido}
                            ⚡OnChange → SugerirPraias()
                          - ButtonGroupItem #Dia0 {Value=0}
                            - Text "Hoje"
                          - ButtonGroupItem #Dia1 {Value=1}
                            - Text "Amanhã"
                          - ButtonGroupItem #Dia2 {Value=2}
                            - Expression {Value=Substr(Traduzir("DomSegTerQuaQuiSexSáb"), DayOfWeek(AddDays(Hoje, 2)) * 3, 3) + " " + Day(AddDays(Hoje, 2))}
                          - ButtonGroupItem #Dia3 {Value=3}
                            - Expression {Value=Substr(Traduzir("DomSegTerQuaQuiSexSáb"), DayOfWeek(AddDays(Hoje, 3)) * 3, 3) + " " + Day(AddDays(Hoje, 3))}
                          - ButtonGroupItem #Dia4 {Value=4}
                            - Expression {Value=Substr(Traduzir("DomSegTerQuaQuiSexSáb"), DayOfWeek(AddDays(Hoje, 4)) * 3, 3) + " " + Day(AddDays(Hoje, 4))}
                          - ButtonGroupItem #Dia5 {Value=5}
                            - Expression {Value=Substr(Traduzir("DomSegTerQuaQuiSexSáb"), DayOfWeek(AddDays(Hoje, 5)) * 3, 3) + " " + Day(AddDays(Hoje, 5))}
                          - ButtonGroupItem #Dia6 {Value=6}
                            - Expression {Value=Substr(Traduzir("DomSegTerQuaQuiSexSáb"), DayOfWeek(AddDays(Hoje, 6)) * 3, 3) + " " + Day(AddDays(Hoje, 6))}
                      - If {Condition=SugestoesEstado = 2}
                        SIM:
                          - List #ListaSugestoes {AnimateItems=false; Source=Sugestoes}
                              @disable-virtualization = True
                            - Link #AbrirSugestao
                                ⚡OnClick → AbrirPraiaOnClick(PraiaId: Sugestoes.Current.Id, DistanciaKm: Sugestoes.Current.Distancia)
                                @style = "display: block; margin: 0; border: 0; border-top: 1px solid var(--color-neutral-3); border-radius: 0;"
                              - Container {CustomStyle=display: flex; align-items: center; gap: 12px; padding: 12px 0; color: var(--color-neutral-9); font-weight: normal; text-align: left;}
                                - Container {CustomStyle=flex: 1 1 0; width: auto; min-width: 0;}
                                  - Expression {CustomStyle=display: block; font-size: 14px;; Style="bold"; Value=Sugestoes.Current.NomePraia}
                                  - Expression {CustomStyle=display: block; margin-top: 4px; margin-left: 0; font-size: 13px; color: var(--color-neutral-7);; Value=Replace(Traduzir("a # km · BeachScore "), "#", FormatDecimal(Sugestoes.Current.Distancia, 1, Traduzir(","), "")) + FormatDecimal(Sugestoes.Current.BeachScore, 2, Traduzir(","), "")}
                                  - Expression {CustomStyle=display: block; margin-top: 2px; margin-left: 0; font-size: 13px; color: var(--color-neutral-7);; Value=Sugestoes.Current.Tempo}
                                - Icon {Icon=angle-right}
                          - Container {CustomStyle=padding: 10px 0; font-size: 12px; border-top: 1px solid var(--color-neutral-3);}
                            - Link #FonteTempo
                                ⚡OnClick → RedirectToURL(URL: "https://open-meteo.com/")
                              - Text "Dados do tempo: Open-Meteo.com"
                        NÃO:
                          - If {Condition=SugestoesEstado = 3}
                            SIM:
                              - Container #SugestoesSemTempo {CustomStyle=padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
                                - Text "Não foi possível ver o tempo. Precisa de internet."
                                - Container {CustomStyle=margin-top: 8px;}
                                  - Link #TentarSugestoes
                                      ⚡OnClick → SugerirPraias()
                                    - Text "Tentar de novo"
                            NÃO:
                              - Container #SugestoesALer {CustomStyle=min-height: 260px; padding: 12px 0; font-size: 14px; color: var(--color-neutral-7); border-top: 1px solid var(--color-neutral-3);}
                                - Text "A ver o tempo em cada praia…"
                - Container #EscolherOrdem {Animate=true; Style="margin-top-base text-align-center"; Visible=not GetListaPraias_Search.List.Empty; VisibleWasExpression=true}
                  - Container {CustomStyle=margin-bottom: 4px; font-size: 13px; color: var(--color-neutral-7);}
                    - Text "Ordenar por"
                  - ButtonGroup #OrdenarLista {Variable=Client.OrdenarPor}
                      ⚡OnChange → FindBeaches()
                    - ButtonGroupItem #PorDistancia {Value=0}
                      - Text "Distância"
                    - ButtonGroupItem #PorBeachScore {Value=1}
                      - Text "BeachScore"
                    - ButtonGroupItem #PorAvaliacao {Value=2}
                      - Text "Avaliação"
                - Container {CustomStyle=text-align: left;; Style="margin-top-base"}
                  - List {Source=GetListaPraias_Search.List}
                      ⚡OnScrollEnding → OnScrollEnding()
                    - ListItem #ListItem1 {ExpandedInWebEditor=true}
                        ⇄ LeftActions (desliza o cartão para a direita; deslizar até ao fim dispara logo): Icon heart → FavouriteBeachOnClick()
                        ⇄ RightActions (desliza o cartão para a esquerda; deslizar até ao fim dispara logo): Icon map-marker, title=Traduzir("Navegar para Google Maps") → NavigateGPSOnClick(Lat, Long da praia)
                        ⚡OnClick → AbrirPraiaOnClick(DistanciaKm: GetListaPraias_Search.List.Current.Distancia, PraiaId: GetListaPraias_Search.List.Current.ListaPraias.Id)
                        @tabindex = "0"
                        @role = "link"
                      - Container {Style="image-container"; Width=4 col}
                        - If {Condition=GetListaPraias_Search.List.Current.ListaPraias.Fluvial = 1}
                          SIM:
                            - Image {Image=PraiaFluvialdeFozdEguaemPiodao_municipioarganil; Style="img-circle"; Width=(fill parent)}
                          NÃO:
                            - Image {Image=x643; Style="img-circle"; Width=(fill parent)}
                      - Container {CustomStyle=position: relative;; Width=8 col}
                        - Expression {CustomStyle=font-size: 16px; padding-right: 40px;; Style="bold margin-top-base"; Value=GetListaPraias_Search.List.Current.ListaPraias.NomePraia; Width=(fill parent)}
                        - If {Condition=GetListaPraias_Search.List.Current.Tranquila = 1}
                          SIM:
                            - Container {CustomStyle=display: inline-block; width: auto; margin-top: 4px; padding: 2px 10px; border-radius: 12px; font-size: 12px; font-weight: bold; background-color: var(--bom-fundo); color: var(--bom-texto);}
                              - Text "Praia tranquila"
                        - Expression {CustomStyle=font-size: 14px;; Style="margin-top-s bold text-primary"; Value="BeachScore: " + If(GetListaPraias_Search.List.Current.PorConfirmar = 1, Traduzir("por confirmar"), FormatDecimal(GetListaPraias_Search.List.Current.ListaPraias.BeachScore, 2, Traduzir(","), "")); Width=(fill parent)}
                        - Expression {CustomStyle=font-size: 14px;; Style="margin-top-s"; Value=Traduzir("Qualidade da água: ") + Traduzir(If(GetListaPraias_Search.List.Current.ListaPraias.ClasseDeQualidade = "", "sem dados", GetListaPraias_Search.List.Current.ListaPraias.ClasseDeQualidade)); Width=(fill parent)}
                        - Expression {CustomStyle=font-size: 14px;; Style="margin-top-s"; Value=Traduzir("Distância") + If(Localidade = "", "", Traduzir(" a ") + Localidade) + ": " + FormatDecimal(GetListaPraias_Search.List.Current.Distancia, 1, Traduzir(","), "") + " km"; Width=(fill parent)}
                        - Container {CustomStyle=text-align: left;; Style="margin-top-s"}
                          - Expression {CustomStyle=font-size: 14px;; Value=If(GetListaPraias_Search.List.Current.PorConfirmar = 1, Traduzir("Avaliação por confirmar"), Traduzir("Avaliação: ") + FormatDecimal(GetListaPraias_Search.List.Current.ListaPraias.Rating, 1, Traduzir(","), "") + " · " + GetListaPraias_Search.List.Current.ListaPraias.UserRatingsTotal + If(GetListaPraias_Search.List.Current.ListaPraias.UserRatingsTotal = 1, Traduzir(" voto"), Traduzir(" votos")))}
                        - Link #CoracaoFavorita {Style="cartao-coracao"}
                            ⚡OnClick → FavouriteBeachOnClick()
                            @aria-label = If(GetListaPraias_Search.List.Current.EhFavorita = 1, Traduzir("Remover dos favoritos: "), Traduzir("Adicionar aos favoritos: ")) + GetListaPraias_Search.List.Current.ListaPraias.NomePraia
                          - If {Condition=GetListaPraias_Search.List.Current.EhFavorita = 1}
                            SIM:
                              - Icon {Icon=heart; Style="icon text-error"}
                            NÃO:
                              - Icon {Icon=heart-o; Style="icon text-error"}
              NÃO:
                - If {Condition=SemRede}
                  SIM:
                    - Container #AvisoSemRede {CustomStyle=padding: 8px 12px; border-radius: 8px; font-size: 14px; background-color: var(--aviso-fundo); color: var(--aviso-texto);; Style="margin-top-base"}
                      - Text "Sem internet: o fundo do mapa pode não aparecer. As praias continuam marcadas."
                - Container #MapaResultados {CustomStyle=position: relative; z-index: 0; text-align: left;; Style="margin-top-base"}
                  - Block LeafletMap #MapaPraias (Center: If(CentroMapa = "", Latitude + "," + Longitude, CentroMapa), Height: "55vh", OptionalConfigs: { Zoom: IntegerToIdentifier(ZoomMapa) })
                      ⚡Map_Initialized → AgruparPraiasNoMapa()
                    - Placeholder #AddOns_Placeholder
                      - Block Marker #MarcadorPosicao (OptionalConfigs: ConfigMarcador(If(Localidade = "", Traduzir("A sua posição"), Localidade), "c92a2a", False), Position: Latitude + "," + Longitude)
                      - List #ListaMarcadores {AnimateItems=false; Source=GetListaPraias_Search.List}
                          @disable-virtualization = True
                        - Block Marker #MarcadorPraia (Position: GetListaPraias_Search.List.Current.ListaPraias.Latitude + "," + GetListaPraias_Search.List.Current.ListaPraias.Longitude, OptionalConfigs: ConfigMarcador(   GetListaPraias_Search.List.Current.ListaPraias.NomePraia,   If(GetListaPraias_Search.List.Current.Tranquila = 1, "2b8a3e", "0b7285"),   GetListaPraias_Search.List.Current.Tranquila = 1))
                            ⚡OnClick → MarcadorOnClick(Posicao: GetListaPraias_Search.List.CurrentRowNumber)
                  - If {Condition=PraiaNoMapa >= 0 and PraiaNoMapa < GetListaPraias_Search.List.Length}
                    SIM:
                      - Container #CartaoPraia {CustomStyle=position: absolute; left: 8px; right: 8px; bottom: 28px; width: auto; z-index: 1000; padding: 12px 16px; border-radius: 12px; background-color: var(--cartao); box-shadow: 0 2px 10px rgba(0, 0, 0, 0.3);}
                        - Link #FecharPraia
                            ⚡OnClick → MarcadorOnClick(Posicao: -1)
                            @style = "position: absolute; top: 0; right: 0; padding: 12px 16px;"
                            @aria-label = Traduzir("Fechar")
                          - Icon {Icon=times}
                        - Expression {CustomStyle=display: block; padding-right: 32px; font-size: 16px;; Style="bold"; Value=GetListaPraias_Search.List[PraiaNoMapa].ListaPraias.NomePraia}
                        - If {Condition=GetListaPraias_Search.List[PraiaNoMapa].Tranquila = 1}
                          SIM:
                            - Container {CustomStyle=display: inline-block; width: auto; margin-top: 4px; padding: 2px 10px; border-radius: 12px; font-size: 12px; font-weight: bold; background-color: var(--bom-fundo); color: var(--bom-texto);}
                              - Text "Praia tranquila"
                        - Expression {CustomStyle=display: block; margin-top: 4px; font-size: 14px;; Value=If(GetListaPraias_Search.List[PraiaNoMapa].PorConfirmar = 1, Traduzir("Avaliação por confirmar"), "BeachScore: " + FormatDecimal(GetListaPraias_Search.List[PraiaNoMapa].ListaPraias.BeachScore, 2, Traduzir(","), "")) + Traduzir(" · Distância") + If(Localidade = "", "", Traduzir(" a ") + Localidade) + ": " + FormatDecimal(GetListaPraias_Search.List[PraiaNoMapa].Distancia, 1, Traduzir(","), "") + " km"}
                        - Button #NavegarPraia {Style="btn btn-primary btn-small margin-top-s"}
                            ⚡OnClick → NavigateGPSOnClick(Long: GetListaPraias_Search.List[PraiaNoMapa].ListaPraias.Longitude, Lat: GetListaPraias_Search.List[PraiaNoMapa].ListaPraias.Latitude)
                          - Text "Navegar"
                        - Button #VerPraia {Style="btn btn-small margin-top-s margin-left-s"}
                            ⚡OnClick → AbrirPraiaOnClick(DistanciaKm: GetListaPraias_Search.List[PraiaNoMapa].Distancia, PraiaId: GetListaPraias_Search.List[PraiaNoMapa].ListaPraias.Id)
                          - Text "Ver detalhes"
                - Container #LegendaMapa {CustomStyle=text-align: center; font-size: 13px;; Style="margin-top-s"}
                  - Text "●" {CustomStyle=color: var(--marca-posicao);}
                  - Expression #LegendaCentro {CustomStyle=white-space: pre; margin-left: 0;; Value=" " + If(Localidade = "", Traduzir("A sua posição"), Localidade) + "   "}
                  - Text "●" {CustomStyle=color: var(--marca-praia);}
                  - Text " Praia   " {CustomStyle=white-space: pre;}
                  - Text "✔" {CustomStyle=color: var(--marca-tranquila);}
                  - Text " Praia tranquila" {CustomStyle=white-space: pre;}
                  - Container {CustomStyle=margin-top: 4px; margin-left: 0;}
                    - Text "5" {CustomStyle=display: inline-block; min-width: 18px; line-height: 18px; border-radius: 9px; font-size: 11px; font-weight: bold; text-align: center; background-color: var(--marca-praia); color: #ffffff;}
                    - Text " Várias praias juntas" {CustomStyle=white-space: pre;}
            - If {Condition=GetListaPraias_Search.IsDataFetched or GetListaPraias_Search.List.Empty}
              NÃO:
                - Container {Style="list-updating"}
    - Block VigiarRegresso #VigiarRegresso
        ⚡AoRegressar → AoRegressar(DiasPassados: DiasPassados)
