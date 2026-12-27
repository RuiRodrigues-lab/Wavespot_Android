# ClientAction Traduzir

Devolve o texto em inglês ou espanhol, conforme a língua escolhida na app. Em português devolve o próprio texto. Serve para o que os Locales não traduzem: frases compostas, mensagens, avisos de confirmação e textos para leitores de ecrã.

Propriedades: Function=true

## Parâmetros e variáveis
- InputParameter **Texto**: Text — Texto em português, tal como está na lista do ProcurarTraducao.
- OutputParameter **Traducao**: Text — Texto na língua escolhida.

## Fluxo
#2 JAVASCRIPT ProcurarTraducao (Texto: Texto, Lingua: GetCurrentLocale()) → ficheiro js/client_Traduzir__Traduzir__ProcurarTraducao.js; saídas: Traducao
#3 ATRIBUI []
    Traducao = ProcurarTraducao.Traducao
#4 FIM
