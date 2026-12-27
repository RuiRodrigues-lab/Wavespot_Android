# ServerAction ServerDataSync

Action which executes your server-side offline data synchronization logic, such as retrieving data from the database to update the Local Storage.
ServerDataSync is  invoked by OfflineDataSync.

Propriedades: Folder=OfflineDataSync

## Parâmetros e variáveis
- InputParameter **SyncUnit**: Text — What unit to sync. This parameter is set in explict synchronizations executed from the 'TriggerOfflineDataSync' client action.

## Fluxo
#2 SERVIDOR CheckRegisteredRole = CheckRegisteredRole()
#3 SE [Is Registered?] `CheckRegisteredRole.HasRole`
  SIM:
    #4 SERVIDOR LogMessage = LogMessage(ModuleName: "OfflineDataSync", Message: "Executing ServerDataSync" + If(SyncUnit <> "", " for SyncUnit '" + SyncUnit  +"'", ""))
    #5 FIM
  NÃO:
    #6 RaiseException  Exception=eSpace.NotRegistered; ExceptionMessage="Offline data synchronization cannot be performed by anonymous users"
NOTA: This action is your server-side offline data synchronization logic.  Right-click the Local Storage Entities to generate simple data synchronization patterns, or <a href="http://www.outsystems.com/DocRouter/Router.aspx?PlatformToolName=ServiceStudio&PlatformVersionNumber=10.0&HelpId=30087">check these examples</a>.
NOTA: If all data synchronizations are meant to be done by registered users, this action should validate the user role to prevent unauthorized access to application data.
