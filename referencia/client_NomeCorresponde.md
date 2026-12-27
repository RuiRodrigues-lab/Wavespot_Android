# ClientAction NomeCorresponde

Diz se o nome tem todas as palavras do texto procurado, sem ligar a acentos nem a maiúsculas.

Propriedades: Function=true

## Parâmetros e variáveis
- InputParameter **Nome**: Text — Nome da praia.
- InputParameter **Texto**: Text — Texto procurado.
- OutputParameter **Corresponde**: Boolean

## Fluxo
#2 JAVASCRIPT Comparar (Texto: Texto, Nome: Nome) → ficheiro js/client_NomeCorresponde__NomeCorresponde__Comparar.js; saídas: Corresponde
#3 ATRIBUI [Resultado]
    Corresponde = Comparar.Corresponde
#4 FIM
