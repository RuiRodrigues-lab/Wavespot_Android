# Screen Splash

Splash screen shown when the app is loading.

Propriedades: Title="Loading"; OnReady=OnReady

## Parâmetros e variáveis
- LocalVariable **Percentage**: Integer

## Ações

### ScreenAction OnLoadComplete
_Segue para o ecrã pedido. Quando o endereço pedido é o deste ecrã, segue para a pesquisa, senão nunca saía daqui._
- InputParameter **RedirectURL**: Text
#2 SE [É este ecrã?] `Index(ToLower(RedirectURL), "/splash") >= 0`
  SIM:
    #3 NAVEGA → Pesquisar() Transition=Fade
  NÃO:
    #4 NAVEGA → RedirectToURL(URL: RedirectURL) Transition=Fade

### ScreenAction OnReady
#2 FIM

### ScreenAction OnUpgradeProgress
- InputParameter **Completed**: Integer
- InputParameter **Total**: Integer
#2 ATRIBUI []
    Percentage = (Completed / Total) * 150
#3 FIM

## Árvore de widgets
- Block LayoutBlank
  - Placeholder #Content
    - Container #SplashContent {Style="login-screen background-neutral-0 full-height display-flex center flex-direction-column"}
      - Block Animate #Image (Speed: Entities.Speed.Slow, AnimationType: Entities.AnimationType.TopToBottom)
        - Placeholder #Content
          - Image {CustomStyle=height: 96px;; Image=Logo; Style="border-radius-soft shadow-s"; Width=96px}
              @alt = ""
      - Block Animate #Progress (AnimationType: Entities.AnimationType.BottomToTop, Speed: Entities.Speed.Slow)
        - Placeholder #Content
          - Container {Style="margin-top-xxl"; Width=200px}
            - Block ProgressBar (ProgressColor: Entities.Color.Primary, Thickness: 2, OptionalConfigs: { AnimateInitialProgress: False }, Progress: Percentage)
    - Block ApplicationLoadEvents (MinimumDisplayTimeMs: 1500)
        ⚡OnUpgradeProgress → OnUpgradeProgress(Total: Total, Completed: Completed)
        ⚡OnLoadComplete → OnLoadComplete(RedirectURL: RedirectURL)
