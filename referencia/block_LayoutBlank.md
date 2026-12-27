# Block LayoutBlank

Adds a basic layout with a single placeholder.

Propriedades: OnDestroy=OnDestroy; OnReady=OnReady

## Parâmetros e variáveis
- InputParameter **ExtendedClass**: Text — Add custom style classes to the Pattern. You define your custom style classes in your application using CSS.  Examples: - Blank - No custom styles are added (default value). - "myclass" - Adds the myclass style to the UI styles being applied. - "myclass1 myclass2" - Adds the myclass1 and myclass2 styles to the UI styles being applied.  You can also use the classes available on the OutSystems UI. For more information, see the OutSystems UI Cheat Sheet: https://outsystemsui.outsystems.com/OutsystemsUiWebsite/ResourcesPage
- InputParameter **EnableAccessibilityFeatures**: Boolean — When true the following Accessibility Features are enabled:   - Focus States - Skip To Content - Accessible Links - Enhanced Contrasts  These features are implemented in CSS using the "has-accessible-features" Selector

## Eventos
- **OnSyncComplete**(SyncUnit) Action to execute when when a background offline data sync completes with success.   To start a synchronization use the 'TriggerOfflineDataSync' client action, or configure automatic synchronizations in the 'OfflineDataSyncConfiguration' client action.
- **OnSyncError**(SyncUnit, ErrorMessage) Action to execute when when a background offline data sync fails.   To start a synchronization use the 'TriggerOfflineDataSync' client action, or configure automatic synchronizations in the 'OfflineDataSyncConfiguration' client action.
- **OnSyncStart**(SyncUnit) Action to execute when when a background offline data sync starts.   To start a synchronization use the 'TriggerOfflineDataSync' client action, or configure automatic synchronizations in the 'OfflineDataSyncConfiguration' client action.

## Ações

### ScreenAction ActionHandler_OnSyncCompleteTrigger
- InputParameter **SyncUnit**: Text
#2 DISPARA EVENTO OnSyncComplete(SyncUnit: SyncUnit)
#3 FIM

### ScreenAction OnDestroy
#2 CHAMA LayoutDestroy = LayoutDestroy()
#3 FIM

### ScreenAction OnReady
#2 CHAMA LayoutReady = LayoutReady()
#3 CHAMA SetLang = SetLang(Lang: GetCurrentLocale())
#4 CHAMA AddFavicon = AddFavicon(URL: "favicon.png")
#5 FIM

### ScreenAction ActionHandler_OnSyncErrorTrigger
- InputParameter **SyncUnit**: Text
- InputParameter **ErrorMessage**: Text
#2 DISPARA EVENTO OnSyncError(SyncUnit: SyncUnit, ErrorMessage: ErrorMessage)
#3 FIM

### ScreenAction ActionHandler_OnSyncStartTrigger
- InputParameter **SyncUnit**: Text
#2 DISPARA EVENTO OnSyncStart(SyncUnit: SyncUnit)
#3 FIM

## Árvore de widgets
- Container {Style="layout layout-native blank" + If(ExtendedClass = "", "", " " + ExtendedClass) + If(not EnableAccessibilityFeatures, "", " has-accessible-features")}
  - Container {Style="content"}
    - PlaceholderWidget #Content {Description=Drag widgets or aggregates here; StyleClasses="main-content"}
  - Container {Style="offline-data-sync"}
    - Block OfflineDataSyncEvents
        ⚡OnSyncComplete → ActionHandler_OnSyncCompleteTrigger(SyncUnit: SyncUnit)
        ⚡OnSyncStart → ActionHandler_OnSyncStartTrigger(SyncUnit: SyncUnit)
        ⚡OnSyncError → ActionHandler_OnSyncErrorTrigger(SyncUnit: SyncUnit, ErrorMessage: ErrorMessage)
