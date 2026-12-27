// Sem return: a ação não espera pelos avisos
Promise.resolve($actions.LerAvisos()).catch(function () { });
