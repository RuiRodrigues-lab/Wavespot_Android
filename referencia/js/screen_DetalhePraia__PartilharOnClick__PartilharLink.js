// Os textos seguem a língua da app (os Locales do módulo). Sem tradução, ficam em português.
var LINGUA = { 'en-GB': 'en', 'es-ES': 'es' }[$parameters.Lingua] || 'pt';
var CONVITE = { pt: 'Vê esta praia: ', en: 'Take a look at this beach: ', es: 'Mira esta playa: ' }[LINGUA];
var url = window.location.origin + window.location.pathname
    + '?Nome=' + encodeURIComponent($parameters.Nome)
    + '&Codigo=' + encodeURIComponent($parameters.Codigo)
    + '&Lat=' + encodeURIComponent($parameters.Lat)
    + '&Lon=' + encodeURIComponent($parameters.Lon);

var acabar = function (copiado, falhou) {
    $parameters.Copiado = copiado;
    $parameters.Falhou = falhou;
    $resolve();
};

// Para telefones antigos, sem navigator.clipboard
var copiarAntigo = function () {
    var caixa = document.createElement('textarea');
    caixa.value = url;
    caixa.setAttribute('readonly', '');
    caixa.style.position = 'fixed';
    caixa.style.opacity = '0';
    document.body.appendChild(caixa);
    caixa.select();
    var copiado = false;
    try { copiado = document.execCommand('copy'); } catch (erro) { copiado = false; }
    document.body.removeChild(caixa);
    acabar(copiado, !copiado);
};

var copiar = function () {
    if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(url).then(function () { acabar(true, false); }, copiarAntigo);
    } else {
        copiarAntigo();
    }
};

if (navigator.share) {
    navigator.share({ title: $parameters.Nome, text: CONVITE + $parameters.Nome, url: url }).then(
        function () { acabar(false, false); },
        function (erro) {
            // AbortError: a pessoa fechou a partilha
            if (erro && erro.name === 'AbortError') { acabar(false, false); } else { copiar(); }
        });
} else {
    copiar();
}
