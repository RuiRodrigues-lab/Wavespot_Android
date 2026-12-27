// Para o cartão não voltar a aparecer ao atualizar a página nem ao andar para trás
window.waveSpotListaTratada = $parameters.Lista.trim().toLowerCase();
window.history.replaceState(window.history.state, '', window.location.pathname);
