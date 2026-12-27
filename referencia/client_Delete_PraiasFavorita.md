# ClientAction Delete_PraiasFavorita

Propriedades: Folder=PraiasFavoritas

## Parâmetros e variáveis
- InputParameter **MinhasPraiasId**: PraiasFavoritas.Id
- OutputParameter **Output**: Output — Output

## Fluxo
#2 CHAMA DeletePraiasFavoritas = PraiasFavoritas.DeleteAction(Id: MinhasPraiasId)
#3 ATRIBUI [Output]
    Output.IsSuccess = True
#4 FIM
EM CASO DE ERRO (eSpace.AllExceptions):
  #5 ExceptionHandler AllExceptions Exception=eSpace.AllExceptions
  #6 ATRIBUI [Output]
      Output.IsSuccess = False
      Output.Message = AllExceptions.ExceptionMessage
  #7 FIM
