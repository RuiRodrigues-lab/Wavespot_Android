# ClientAction TriggerOfflineDataSync

Action where you can invoke OfflineDataSync asynchronously.

Propriedades: Folder=OfflineDataSync; Public=true; Shareable=true

## Parâmetros e variáveis
- InputParameter **SyncUnit**: Text — Allows you to specify what unit to sync. This parameter is available in the 'OfflineDataSync' action, so you can have finer grain control on what data to sync.
- InputParameter **DiscardPendingSyncUnits**: Boolean = False — Whether pending sync units should be discarded.

## Fluxo
#2 CHAMA StartOfflineDataSync = StartOfflineDataSync(SyncUnit: SyncUnit, DiscardPendingSyncUnits: DiscardPendingSyncUnits)
#3 FIM
NOTA: This action executes the 'OfflineDataSync' action in the background.  The 'OnSyncComplete' event is triggered when the synchronization is sucessful. If an error occurrs the 'OnSyncError' event is triggered.  Find these events in the 'Layout' or 'LayoutBlank' block of every screen.
