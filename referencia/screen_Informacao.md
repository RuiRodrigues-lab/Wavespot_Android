# Screen Informacao

Propriedades: Title="Informação"

## Parâmetros e variáveis
- LocalVariable **IsLoading**: Boolean = False — IsLoading

## Agregados do ecrã (leem do armazenamento local se Local=true)
### GetTotalFavoritas
Local=true; Description=Quantas favoritas há no telefone.; MaxRecords=1
- Fonte: PraiasFavoritas

### GetTotalPorConfirmar
Local=true; Description=Praias em que a avaliação pode ser de outra. Fica a 0 quando os dados forem corrigidos.; MaxRecords=1
- Fonte: ListaPraias
- Filtro: `ListaPraias.PlaceId <> "" and Index(Client.CodigosPorConfirmar, "|" + ListaPraias.PlaceId + "|") >= 0`

### GetTotalPraias
Local=true; Description=Quantas praias há no telefone.; MaxRecords=1
- Fonte: ListaPraias

### GetTotalVisitas
Local=true; Description=Quantas praias visitadas há no telefone.; MaxRecords=1
- Fonte: MinhasPraias

## Ações

### ScreenAction LinguaOnChange
_Aplica a língua escolhida. Os ecrãs mudam logo e a escolha fica guardada no telefone._
#2 CHAMA SetCurrentLocale = SetCurrentLocale(Locale: Client.Lingua)
#3 FIM

### ScreenAction ResetOnClick
_Apaga do telefone a última posição e a lista de praias descarregada, mas só com internet, para a poder voltar a descarregar. As favoritas e as visitadas ficam guardadas._
#2 CHAMA GetNetworkStatus = GetNetworkStatus()
#3 SE [Tem internet?] `GetNetworkStatus.IsOnline`
  SIM:
    #4 ATRIBUI [Esquecer a sincronização e a posição]
        Client.AlreadySync = False
        Client.VersaoPraias = ""
        Client.PraiasVistasEm = NullDate()
        Client.UltimaLatitude = 0
        Client.UltimaLongitude = 0
        Client.PesquisaLatitude = 0
        Client.PesquisaLongitude = 0
        Client.PesquisaLocalidade = ""
        Client.PesquisaRegiao = ""
        Client.UltimaVistaMapa = False
        Client.UltimoZoomMapa = 0
        Client.UltimoCentroMapa = ""
        Client.PraiaAbertaEm = NullDate()
    #5 CHAMA DeleteAllListaPraias = ListaPraias.DeleteAllAction()
    #6 REFRESH GetTotalPraias
    #7 REFRESH GetTotalPorConfirmar
    #8 MENSAGEM Success: Traduzir("Lista de praias e última posição apagadas. As favoritas e as visitadas continuam guardadas.")
    #9 FIM
  NÃO:
    #10 MENSAGEM Error: Traduzir("Sem ligação à internet. A lista não foi apagada, porque agora não a conseguia voltar a descarregar.")
    #11 FIM

### ScreenAction SincronizarPraiasOnClick
_Compara todas as praias do telefone com as do servidor e guarda as diferenças._
#2 CHAMA GetNetworkStatus = GetNetworkStatus()
#3 SE [Tem internet?] `GetNetworkStatus.IsOnline`
  SIM:
    #4 ATRIBUI []
        IsLoading = True
    #5 CHAMA AtualizarPraias = AtualizarPraias(Forcar: True)
    #6 ATRIBUI [Já acabou]
        IsLoading = False
    #7 REFRESH GetTotalPraias
    #8 REFRESH GetTotalPorConfirmar
    #9 SE [Atualizou?] `AtualizarPraias.Sucesso`
      SIM:
        #10 MENSAGEM Success: If(AtualizarPraias.Mudou, Traduzir("Praias atualizadas"), Traduzir("As praias já estavam em dia"))
        #11 FIM
      NÃO:
        #12 MENSAGEM Error: Traduzir("Não foi possível atualizar as praias. Os dados guardados foram mantidos.")
        #13 FIM
  NÃO:
    #14 MENSAGEM Error: Traduzir("Sem ligação à internet. Ligue-se à rede para atualizar as praias.")
    #15 FIM
EM CASO DE ERRO (eSpace.AllExceptions):
  #16 ExceptionHandler AllExceptions Exception=eSpace.AllExceptions
  #17 ATRIBUI []
      IsLoading = False
  #18 MENSAGEM Error: Traduzir("Não foi possível atualizar as praias. Os dados guardados foram mantidos.")
  #19 FIM

## Árvore de widgets
- Block Layout
  - Placeholder #Bottom
    - Block BottomBar (ActiveItem: 2)
  - Placeholder #Title
    - Text "Informação" {CustomStyle=font-weight: normal;}
  - Placeholder #HeaderRight
    - Link
        ⚡OnClick → Pesquisar()
        @aria-label = Traduzir("Ir para a pesquisa")
      - Icon {Icon=search}
  - Placeholder #Content
    - Container #EscolherLingua {CustomStyle=width: auto; margin: 16px 16px 0 16px; padding: 0 16px 16px 16px; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
      - Container {CustomStyle=padding: 12px 0; font-size: 16px; font-weight: bold;}
        - Text "Língua"
      - ButtonGroup #LinguaDaApp {Variable=Client.Lingua}
          ⚡OnChange → LinguaOnChange()
          @aria-label = Traduzir("Língua")
        - ButtonGroupItem #EmPortugues {Value="pt-PT"}
          - Text "Português"
        - ButtonGroupItem #EmIngles {Value="en-GB"}
          - Text "English"
        - ButtonGroupItem #EmEspanhol {Value="es-ES"}
          - Text "Español"
    - Container #NesteTelefone {CustomStyle=width: auto; margin: 16px 16px 0 16px; padding: 0 16px; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
      - Container {CustomStyle=padding: 12px 0; font-size: 16px; font-weight: bold;}
        - Text "Neste telefone"
      - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
        - Text "Praias guardadas" {CustomStyle=color: var(--color-neutral-7);}
        - Expression {CustomStyle=text-align: right;; Style="bold"; Value=If(GetTotalPraias.IsDataFetched, "" + GetTotalPraias.Count, "…")}
      - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
        - Text "Última verificação" {CustomStyle=color: var(--color-neutral-7);}
        - Expression {CustomStyle=text-align: right;; Style="bold"; Value=If(Client.PraiasVistasEm = NullDate(), Traduzir("ainda não"), FormatDateTime(Client.PraiasVistasEm, "dd/MM/yyyy HH:mm"))}
      - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
        - Text "Favoritas" {CustomStyle=color: var(--color-neutral-7);}
        - Expression {CustomStyle=text-align: right;; Style="bold"; Value=If(GetTotalFavoritas.IsDataFetched, "" + GetTotalFavoritas.Count, "…")}
      - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
        - Text "Praias visitadas" {CustomStyle=color: var(--color-neutral-7);}
        - Expression {CustomStyle=text-align: right;; Style="bold"; Value=If(GetTotalVisitas.IsDataFetched, "" + GetTotalVisitas.Count, "…")}
      - If {Condition=GetTotalPorConfirmar.Count > 0}
        SIM:
          - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
            - Text "Avaliações por confirmar" {CustomStyle=color: var(--color-neutral-7);}
            - Expression {CustomStyle=text-align: right;; Style="bold"; Value=GetTotalPorConfirmar.Count + If(GetTotalPorConfirmar.Count = 1, Traduzir(" praia"), Traduzir(" praias"))}
    - If {Animate=true; Condition=Client.AlreadySync and not IsLoading}
      SIM:
        - Container {Style="margin-top-m text-align-center"}
          - Container {Style="margin-bottom-base"}
            - Button {Style="btn btn-primary"}
                ⚡OnClick → SincronizarPraiasOnClick()
              - Text "Atualizar praias"
          - Button {ConfirmationMessage=Traduzir("Isto apaga do telefone a sua última posição e a lista de praias descarregada, que só volta com internet. As favoritas e as visitadas ficam guardadas. Deseja continuar?"); Style="btn btn-error"}
              ⚡OnClick → ResetOnClick()
              @title = Traduzir("Apagar a lista de praias descarregada")
            - Text "Reset"
      NÃO:
        - If {Animate=true; Condition=IsLoading; DesignMode=DesignMode.ShowFalse}
          SIM:
            - Container {Style="margin-top-m text-align-center"}
              - Block Animate (AnimationType: Entities.AnimationType.LeftToRight)
                - Placeholder #Content
                  - Block Animate (AnimationType: Entities.AnimationType.Bounce, Delay: 1500)
                    - Placeholder #Content
                      - Block Animate (Delay: 3000, AnimationType: Entities.AnimationType.Spinner)
                        - Placeholder #Content
                          - Image {CustomStyle=color: #19b5fe;; Image=surfing; Width=2 col}
          NÃO:
            - Container {Style="margin-top-m text-align-center"}
              - Button {Style="btn btn-primary"}
                  ⚡OnClick → SincronizarPraiasOnClick()
                  @title = Traduzir("Sincronizar Praias")
                - Text "Sincronizar Praias"
    - Container #FontesDosDados {CustomStyle=width: auto; margin: 24px 16px 0 16px; padding: 0 16px; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
      - Container {CustomStyle=padding: 12px 0; font-size: 16px; font-weight: bold;}
        - Text "Fontes dos dados"
      - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
        - Text "Praias, qualidade da água e BeachScore" {CustomStyle=color: var(--color-neutral-7);}
        - Container {CustomStyle=flex: 0 0 auto; width: auto; margin-left: 0; font-weight: bold; text-align: right;}
          - Text "Dados do projeto"
      - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
        - Text "Avaliações e votos" {CustomStyle=color: var(--color-neutral-7);}
        - Container {CustomStyle=flex: 0 0 auto; width: auto; margin-left: 0; font-weight: bold; text-align: right;}
          - Text "Google"
      - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
        - Text "Tempo, ondas, marés e localidades" {CustomStyle=color: var(--color-neutral-7);}
        - Container {CustomStyle=flex: 0 0 auto; width: auto; margin-left: 0; font-weight: bold; text-align: right;}
          - Link
              ⚡OnClick → RedirectToURL(URL: "https://open-meteo.com/")
            - Text "Open-Meteo.com"
      - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
        - Text "Avisos meteorológicos" {CustomStyle=color: var(--color-neutral-7);}
        - Container {CustomStyle=flex: 0 0 auto; width: auto; margin-left: 0; font-weight: bold; text-align: right;}
          - Link #FonteIPMA
              ⚡OnClick → RedirectToURL(URL: "https://www.ipma.pt/")
            - Text "IPMA"
      - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
        - Text "Mapa" {CustomStyle=color: var(--color-neutral-7);}
        - Container {CustomStyle=flex: 0 0 auto; width: auto; margin-left: 0; font-weight: bold; text-align: right;}
          - Link
              ⚡OnClick → RedirectToURL(URL: "https://www.openstreetmap.org/copyright")
            - Text "OpenStreetMap"
      - Container {CustomStyle=padding: 12px 0; font-size: 12px; border-top: 1px solid var(--color-neutral-3); color: var(--color-neutral-7);}
        - Text "O Open-Meteo recebe as coordenadas das praias e o nome da localidade que escrever. A sua posição não lhe é enviada."
    - Container #SobreOProjeto {CustomStyle=width: auto; margin: 16px 16px 24px 16px; padding: 0 16px; background-color: var(--cartao); border: 1px solid var(--color-neutral-3); border-radius: 12px;}
      - Container {CustomStyle=padding: 12px 0 4px 0; font-size: 16px; font-weight: bold;}
        - Text "Projecto de Geoanalítica"
      - Container {CustomStyle=padding: 0 0 12px 0; font-size: 14px;}
        - Text "Aplicação Mobile de Apoio ao Turismo Balnear Sustentável baseada em Sistemas de Informação Geográfica"
      - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
        - Text "Ano letivo" {CustomStyle=color: var(--color-neutral-7);}
        - Container {CustomStyle=flex: 0 0 auto; width: auto; margin-left: 0; font-weight: bold; text-align: right; line-height: 1.6;}
          - Container
            - Text "2025/2026"
      - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
        - Text "Docente" {CustomStyle=color: var(--color-neutral-7);}
        - Container {CustomStyle=flex: 0 0 auto; width: auto; margin-left: 0; font-weight: bold; text-align: right; line-height: 1.6;}
          - Container
            - Text "Pedro Sales"
      - Container {CustomStyle=display: flex; justify-content: space-between; gap: 16px; padding: 12px 0; font-size: 14px; border-top: 1px solid var(--color-neutral-3);}
        - Text "Discente" {CustomStyle=color: var(--color-neutral-7);}
        - Container {CustomStyle=flex: 0 0 auto; width: auto; margin-left: 0; font-weight: bold; text-align: right; line-height: 1.6;}
          - Container {CustomStyle=margin-bottom: 8px;}
            - Text "Rui Rodrigues"
