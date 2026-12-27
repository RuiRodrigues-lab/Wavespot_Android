# ClientAction VerCodigosRepetidos

Encontra os códigos do Google partilhados por praias distantes. Quando os dados forem corrigidos, deixam de aparecer sozinhos.

## Fluxo
#2 AGREGADO GetPraias 
    - Fonte: ListaPraias
#3 JSONSerialize JSONPraias Data=GetPraias.List; SerializeDefaultValues=true
#4 JAVASCRIPT ProcurarRepetidos (Praias: JSONPraias.JSON) → ficheiro js/client_VerCodigosRepetidos__VerCodigosRepetidos__ProcurarRepetidos.js; saídas: Codigos
#5 ATRIBUI [Guardar códigos]
    Client.CodigosPorConfirmar = ProcurarRepetidos.Codigos
#6 FIM
