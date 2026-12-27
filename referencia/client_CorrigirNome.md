# ClientAction CorrigirNome

Repõe as letras Á, Í, à e Ô que vêm estragadas no nome de algumas praias e tira o símbolo ilegível de outra. Os nomes certos ficam iguais. Igual a CorrigirNomePraia, para os nomes já guardados no telefone e para os links antigos.

Propriedades: Function=true

## Parâmetros e variáveis
- InputParameter **Nome**: Text
- OutputParameter **NomeCerto**: Text

## Fluxo
#2 ATRIBUI [Nome certo]
    NomeCerto = Trim(Replace(Replace(Replace(Replace(Replace(Nome,  Chr(195) + Chr(129), "Á"),  Chr(195) + Chr(141), "Í"),  Chr(195) + Chr(160), "à"),  Chr(195) + Chr(8221), "Ô"),  Chr(240) + Chr(376) + Chr(143) + Chr(8211), ""))
#3 FIM
