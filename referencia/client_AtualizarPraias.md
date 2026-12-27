# ClientAction AtualizarPraias

Põe as praias do telefone em dia com o servidor. Nunca dá erro: sem internet ou se o servidor falhar, devolve Sucesso a False e os dados guardados mantêm-se.

Propriedades: Folder=OfflineDataSync

## Parâmetros e variáveis
- InputParameter **Forcar**: Boolean — True quando o utilizador pediu a atualização. False vê no máximo uma vez por hora.
- OutputParameter **Sucesso**: Boolean
- OutputParameter **Mudou**: Boolean

## Fluxo
#2 JAVASCRIPT EsperarVez () → ficheiro js/client_AtualizarPraias__AtualizarPraias__EsperarVez.js; saídas: 
#3 CHAMA VerEGuardarPraias = VerEGuardarPraias(Forcar: Forcar)
#4 SE [Rever os códigos?] `VerEGuardarPraias.Mudou or Client.CodigosPorConfirmar = ""`
  SIM:
    #5 CHAMA VerCodigosRepetidos = VerCodigosRepetidos()
    #6 SE [Guardadas por rever?] `VerEGuardarPraias.Sucesso and Client.VersaoGuardadas <> Client.VersaoPraias`
      SIM:
        #7 CHAMA AtualizarGuardadas = AtualizarGuardadas()
        #8 JAVASCRIPT DarVez () → ficheiro js/client_AtualizarPraias__AtualizarPraias__DarVez.js; saídas: 
        #9 ATRIBUI [Resultado]
            Sucesso = VerEGuardarPraias.Sucesso
            Mudou = VerEGuardarPraias.Mudou
        #10 FIM
      NÃO:
        → vai para #8
  NÃO:
    → vai para #6
EM CASO DE ERRO (eSpace.AllExceptions):
  #11 ExceptionHandler AllExceptions AbortTransaction=false; Exception=eSpace.AllExceptions
  #12 JAVASCRIPT DarVezAposErro () → ficheiro js/client_AtualizarPraias__AtualizarPraias__DarVezAposErro.js; saídas: 
  #13 ATRIBUI [Não atualizou]
      Sucesso = False
      Mudou = False
  #14 FIM
