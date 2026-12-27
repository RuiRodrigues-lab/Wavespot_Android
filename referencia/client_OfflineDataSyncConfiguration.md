# ClientAction OfflineDataSyncConfiguration

Action that allows you to configure points which trigger the offline data synchronization automatically and other advanced settings.


Propriedades: Folder=OfflineDataSync

## Parâmetros e variáveis
- OutputParameter **SyncOnOnline**: Boolean — Returns True if offline data synchronization is triggered when the device becomes online.
- OutputParameter **SyncOnLogin**: Boolean — Returns True if offline data synchronization is triggered immediately after the user is logged in.
- OutputParameter **SyncOnResume**: Boolean — Returns True if offline data synchronization is triggered when the user resumes the application from background.
- OutputParameter **RetryOnError**: Boolean — Returns True if synchronization is retried in case of an error.
- OutputParameter **RetryIntervalInSeconds**: Integer — Returns the retry interval to wait before synchronization tries in seconds.

## Fluxo
#2 ATRIBUI []
    SyncOnOnline = False
#3 ATRIBUI []
    SyncOnLogin = False
#4 ATRIBUI []
    SyncOnResume = False
#5 ATRIBUI []
    RetryOnError = False
#6 ATRIBUI []
    RetryIntervalInSeconds = 30
#7 FIM
NOTA: This action enables you to configure points to start offline data synchronization automatically and other advanced settings.
NOTA: Change this assignment value to 'True' to trigger offline data synchronization when the device becomes online.
NOTA: Change this assignment value to 'True' to trigger offline data synchronization when the user logs in the application in the "Login" screen.  This synchronization runs immediately after the user is logged in. When finished, it opens default screen of the module.
NOTA: Change this assignment value to 'True' to trigger offline data synchronization when the user resumes the application from background.
NOTA: Change these assignment values to configure whether to retry in case of an error and the interval to wait before the next retry.
