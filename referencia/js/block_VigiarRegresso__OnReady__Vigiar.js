// Com a app em segundo plano o telefone pode parar os relógios. Por isso vê também quando a app volta ao ecrã.
var MEIA_HORA = 30 * 60 * 1000;
var UM_DIA = 24 * 60 * 60 * 1000;
var ultima = Date.now();

function inicioDoDia(quando) {
    var data = new Date(quando);
    return new Date(data.getFullYear(), data.getMonth(), data.getDate()).getTime();
}

function ver() {
    if (document.visibilityState === 'hidden') { return; }
    var agora = Date.now();
    // Arredonda, porque os dias em que a hora muda têm 23 ou 25 horas
    var dias = Math.max(0, Math.round((inicioDoDia(agora) - inicioDoDia(ultima)) / UM_DIA));
    if (dias === 0 && agora - ultima < MEIA_HORA) { return; }
    ultima = agora;
    Promise.resolve($actions.Regressou(dias)).catch(function () { });
}

var relogio = setInterval(ver, 60000);
document.addEventListener('visibilitychange', ver);
document.addEventListener('resume', ver);

$parameters.Vigia = {
    parar: function () {
        clearInterval(relogio);
        document.removeEventListener('visibilitychange', ver);
        document.removeEventListener('resume', ver);
    }
};
