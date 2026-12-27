# Block Layout

Adds a layout for native mobile applications, the menu behavior can be configured for Tablet.

Propriedades: OnDestroy=OnDestroy; OnReady=OnReady

## Parâmetros e variáveis
- InputParameter **UsePullToRefresh**: Boolean = False — Enable pull to refresh behavior.  When the user swipes down the content of the screen, it will trigger the pull to refresh event, bind your user action to react to that event.
- InputParameter **HideHeaderOnScroll**: Boolean = False — Hide the header when scrolling down the screen, scrolling top displays the header again
- InputParameter **MenuBehavior**: SideMenuBehavior.Id = Entities.SideMenuBehavior.Overlay
- InputParameter **ExtendedClass**: Text — Add custom style classes to the Pattern. You define your custom style classes in your application using CSS.  Examples: - Blank - No custom styles are added (default value). - "myclass" - Adds the myclass style to the UI styles being applied. - "myclass1 myclass2" - Adds the myclass1 and myclass2 styles to the UI styles being applied.  You can also use the classes available on the OutSystems UI. For more information, see the OutSystems UI Cheat Sheet: https://outsystemsui.outsystems.com/OutsystemsUiWebsite/ResourcesPage
- InputParameter **EnableAccessibilityFeatures**: Boolean — When true the following Accessibility Features are enabled:   - Focus States - Skip To Content - Accessible Links - Enhanced Contrasts  These features are implemented in CSS using the "has-accessible-features" Selector

## Eventos
- **OnPullToRefresh**() Action to execute when users pull to refresh screen data
- **OnSyncComplete**(SyncUnit) Action to execute when when a background offline data sync completes with success.   To start a synchronization use the 'TriggerOfflineDataSync' client action, or configure automatic synchronizations in the 'OfflineDataSyncConfiguration' client action.
- **OnSyncError**(SyncUnit, ErrorMessage) Action to execute when when a background offline data sync fails.   To start a synchronization use the 'TriggerOfflineDataSync' client action, or configure automatic synchronizations in the 'OfflineDataSyncConfiguration' client action.
- **OnSyncStart**(SyncUnit) Action to execute when when a background offline data sync starts.   To start a synchronization use the 'TriggerOfflineDataSync' client action, or configure automatic synchronizations in the 'OfflineDataSyncConfiguration' client action.

## Ações

### ScreenAction ActionHandler_OnPullToRefreshTrigger
#2 DISPARA EVENTO OnPullToRefresh()
#3 FIM

### ScreenAction OnDestroy
#2 CHAMA LayoutDestroy = LayoutDestroy()
#3 FIM

### ScreenAction OnReady
#2 CHAMA LayoutReady = LayoutReady()
#3 CHAMA SetLang = SetLang(Lang: GetCurrentLocale())
#4 CHAMA AddFavicon = AddFavicon(URL: "favicon.png")
#5 FIM

### ScreenAction ActionHandler_OnSyncCompleteTrigger
- InputParameter **SyncUnit**: Text
#2 DISPARA EVENTO OnSyncComplete(SyncUnit: SyncUnit)
#3 FIM

### ScreenAction ActionHandler_OnSyncErrorTrigger
- InputParameter **SyncUnit**: Text
- InputParameter **ErrorMessage**: Text
#2 DISPARA EVENTO OnSyncError(ErrorMessage: ErrorMessage, SyncUnit: SyncUnit)
#3 FIM

### ScreenAction ActionHandler_OnSyncStartTrigger
- InputParameter **SyncUnit**: Text
#2 DISPARA EVENTO OnSyncStart(SyncUnit: SyncUnit)
#3 FIM

### ScreenAction SkipToContentOnClick
#2 CHAMA SkipToContent = SkipToContent(TargetId: MainContentWrapper.Id)
#3 FIM

## Árvore de widgets
- Container #LayoutWrapper {Style="layout layout-side layout-native ios-bounce " + If(not HideHeaderOnScroll, "", "hide-header-on-scroll ") + MenuBehavior + If(ExtendedClass = "", "", " " + ExtendedClass) + If(not EnableAccessibilityFeatures, "", " has-accessible-features")}
  - Link {Style="skip-nav"}
      ⚡OnClick → SkipToContentOnClick() Transition=None
      @aria-label = Traduzir("Skip to Content (Press Enter)")
      @data-showskipcontent = If(EnableAccessibilityFeatures, "true", "false")
    - Text "Saltar para o conteúdo (carregue em Enter)"
  - AdvancedHtml {Tag=aside}
      @role = "complementary"
      @class = "aside-navigation"
    - PlaceholderWidget #Navigation
      - Block
  - Container {Style="main"}
    - If {Condition=HideHeaderOnScroll}
      SIM:
        - Container {Style="sticky-observer"}
            @aria-hidden = "true"
    - AdvancedHtml #Header {Tag=header}
        @role = "banner"
        @class = "header"
      - Container {Style="header-top"}
        - Container {Style="header-content display-flex"}
          - Container {Style="display-flex align-items-center full-width"}
            - PlaceholderWidget #HeaderLeft {StyleClasses="header-left"}
              - Block
            - AdvancedHtml {Tag=h1}
                @class = "header-title"
              - PlaceholderWidget #Title {EffectiveWidth=EffectiveWidthType.InlineBlock}
            - PlaceholderWidget #HeaderRight {StyleClasses="header-right"}
    - If #PullToRefresh {Condition=UsePullToRefresh; DesignMode=DesignMode.ShowFalse}
      SIM:
        - Block PullToRefresh
            ⚡OnContentPull → ActionHandler_OnPullToRefreshTrigger()
    - Container #ContentWrapper {Style="content"}
      - Container #MainContentWrapper {Style="main-content ThemeGrid_Container"}
          @role = "main"
        - PlaceholderWidget #Content {StyleClasses="content-middle"}
    - AdvancedHtml {Tag=footer}
        @role = "contentinfo"
        @class = "content-bottom"
      - PlaceholderWidget #Bottom {StyleClasses="footer ph"}
        - Block BottomBar
  - Container {Style="offline-data-sync"}
    - Block OfflineDataSyncEvents
        ⚡OnSyncComplete → ActionHandler_OnSyncCompleteTrigger(SyncUnit: SyncUnit)
        ⚡OnSyncError → ActionHandler_OnSyncErrorTrigger(SyncUnit: SyncUnit, ErrorMessage: ErrorMessage)
        ⚡OnSyncStart → ActionHandler_OnSyncStartTrigger(SyncUnit: SyncUnit)
