# ClientAction OfflineDataSync

Action which executes the offline data synchronization.

Propriedades: Folder=OfflineDataSync

## Parâmetros e variáveis
- InputParameter **SyncUnit**: Text — What unit to sync. This parameter is set in explict synchronizations executed from the 'TriggerOfflineDataSync' client action.

## Fluxo
#2 SERVIDOR ServerDataSync = ServerDataSync(SyncUnit: SyncUnit)
#3 FIM
NOTA: To take advantage of this template to implement offline synchronization scenarios:  1. Implement your application’s data synchronization logic using the 'OfflineDataSync' and 'ServerDataSync' actions.            Right-click the Local Storage Entities to generate simple data synchronization patterns, or <a href="http://www.outsystems.com/DocRouter/Router.aspx?PlatformToolName=ServiceStudio&PlatformVersionNumber=10.0&HelpId=30087">check these examples</a>.  2. Base your application screens in the 'Layout' or 'LayoutBlank' blocks and trigger the synchronization logic.  To trigger synchronization:           Automatically — define the points when you want the synchronization logic to be triggered in                  'OfflineDataSyncConfiguration', such as when the device becomes online. The template implements                 logic that takes care of the rest.           Manually — invoke 'TriggerOfflineDataSync' to start the synchronization manually.  Except for the Login synchronization point, the process of data synchronization is carried out in the background. 
