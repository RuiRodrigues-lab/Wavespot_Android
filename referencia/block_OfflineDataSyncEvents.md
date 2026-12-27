# Block OfflineDataSyncEvents

Used in Layout and Layout Blank, handles the synchronization requests and triggers the synchronization events.

## Eventos
- **OnSyncComplete**(SyncUnit) Event triggered when an asynchronous offline data sync completes with success.   To start a synchronization use the 'TriggerOfflineDataSync' client action, or configure automatic synchronizations in the 'OfflineDataSyncConfiguration' client action. 
- **OnSyncError**(SyncUnit, ErrorMessage) Event triggered when an asynchronous offline data sync fails.   To start a synchronization use the 'TriggerOfflineDataSync' client action, or configure automatic synchronizations in the 'OfflineDataSyncConfiguration' client action. 
- **OnSyncStart**(SyncUnit) Event triggered when when an asynchronous offline data sync starts.   To start a synchronization use the 'TriggerOfflineDataSync' client action, or configure automatic synchronizations in the 'OfflineDataSyncConfiguration' client action.

## Ações

### ScreenAction ActionHandler_OnSyncCompleteTrigger
- InputParameter **SyncUnit**: Text
#2 DISPARA EVENTO OnSyncComplete(SyncUnit: SyncUnit)
#3 FIM

### ScreenAction ActionHandler_OnSyncErrorTrigger
- InputParameter **ErrorMessage**: Text
- InputParameter **SyncUnit**: Text
#2 DISPARA EVENTO OnSyncError(SyncUnit: SyncUnit, ErrorMessage: ErrorMessage)
#3 FIM

### ScreenAction ActionHandler_OnSyncStartTrigger
- InputParameter **SyncUnit**: Text
#2 DISPARA EVENTO OnSyncStart(SyncUnit: SyncUnit)
#3 FIM

### ScreenAction OnConfigure
_Action executed on Initialize which sets the sync configuration parameters._
#2 CHAMA OfflineDataSyncConfiguration = OfflineDataSyncConfiguration()
#3 CHAMA ConfigureOfflineDataSync = ConfigureOfflineDataSync(SyncOnResume: OfflineDataSyncConfiguration.SyncOnResume, RetryOnError: OfflineDataSyncConfiguration.RetryOnError, SyncOnOnline: OfflineDataSyncConfiguration.SyncOnOnline, RetryIntervalInSeconds: OfflineDataSyncConfiguration.RetryIntervalInSeconds)
#4 FIM

### ScreenAction OnSync
_Action that executes 'OfflineDataSync' when any asynchronous trigger points are enabled in the 'OfflineDataSyncConfiguration' or when the synchronization is manually triggered._
- InputParameter **SyncUnit**: Text
#2 CHAMA DoOfflineDataSync = OfflineDataSync(SyncUnit: SyncUnit)
#3 CHAMA EndWithSuccess = EndOfflineDataSync(HasError: False)
#4 FIM
EM CASO DE ERRO (eSpace.AllExceptions):
  #5 ExceptionHandler AllExceptions Exception=eSpace.AllExceptions
  #6 CHAMA EndWithError = EndOfflineDataSync(HasError: True, ErrorMessage: AllExceptions.ExceptionMessage, AllowRetry: True)
  #7 FIM
EM CASO DE ERRO (eSpace.SecurityException):
  #8 ExceptionHandler SecurityException Exception=eSpace.SecurityException
  #9 CHAMA EndWithSecurityError = EndOfflineDataSync(AllowRetry: False, ErrorMessage: SecurityException.ExceptionMessage, HasError: True)
  #10 FIM

## Árvore de widgets
- If {Condition=False; DesignMode=DesignMode.ShowTrueOrPreview}
  NÃO:
    - Block OfflineDataSyncCore
        ⚡OnConfigure → OnConfigure()
        ⚡OnSyncComplete → ActionHandler_OnSyncCompleteTrigger(SyncUnit: SyncUnit)
        ⚡OnSyncError → ActionHandler_OnSyncErrorTrigger(ErrorMessage: ErrorMessage, SyncUnit: SyncUnit)
        ⚡OnSync → OnSync(SyncUnit: SyncUnit)
        ⚡OnSyncStart → ActionHandler_OnSyncStartTrigger(SyncUnit: SyncUnit)
