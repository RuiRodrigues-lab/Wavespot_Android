# Block VigiarRegresso

Não mostra nada. Avisa o ecrã quando a pessoa volta à app passada meia hora, ou noutro dia, para o ecrã voltar a ler o tempo e os avisos.

Propriedades: OnDestroy=OnDestroy; OnReady=OnReady

## Parâmetros e variáveis
- LocalVariable **Vigia**: NOT_IMPLEMENTED — Serve para parar a vigia quando o ecrã fecha.

## Eventos
- **AoRegressar**(DiasPassados) A pessoa voltou à app, ou ela está aberta, e já passou meia hora ou mudou o dia.

## Ações

### ScreenAction OnDestroy
#2 JAVASCRIPT Parar (Vigia: Vigia) → ficheiro js/block_VigiarRegresso__OnDestroy__Parar.js; saídas: 
#3 FIM

### ScreenAction OnReady
#2 JAVASCRIPT Vigiar () → ficheiro js/block_VigiarRegresso__OnReady__Vigiar.js; saídas: Vigia
#3 ATRIBUI [Guarda a vigia]
    Vigia = Vigiar.Vigia
#4 FIM

### ScreenAction Regressou
_Chamada pelo JavaScript da vigia. Avisa o ecrã._
- InputParameter **DiasPassados**: Integer
#2 DISPARA EVENTO AoRegressar(DiasPassados: DiasPassados)
#3 FIM
