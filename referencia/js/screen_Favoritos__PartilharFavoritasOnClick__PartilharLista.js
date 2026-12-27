// Os textos seguem a língua da app (os Locales do módulo). Sem tradução, ficam em português.
var LINGUA = { 'en-GB': 'en', 'es-ES': 'es' }[$parameters.Lingua] || 'pt';
var TEXTOS = {
    pt: { uma: 'A minha praia favorita: ', varias: 'As minhas # praias favoritas', titulo: 'Praias favoritas' },
    en: { uma: 'My favourite beach: ', varias: 'My # favourite beaches', titulo: 'Favourite beaches' },
    es: { uma: 'Mi playa favorita: ', varias: 'Mis # playas favoritas', titulo: 'Playas favoritas' }
}[LINGUA];
// O link leva a versão (1), o número de praias (2 letras) e 10 letras por praia: latitude (4), longitude (4)
// e conferência do nome (2). Só o que é preciso para reconhecer cada praia no outro telefone.
var MAXIMO = 200; // um link maior pode ser recusado pelo servidor
var base36 = function (valor, casas) { return ('0000' + Math.round(valor).toString(36)).slice(-casas); };
var conferencia = function (nome) {
    var soma = 0;
    String(nome).normalize('NFC').trim().split('').forEach(function (letra) { soma = (soma * 31 + letra.charCodeAt(0)) % 1296; });
    return base36(soma, 2);
};
var todas = JSON.parse($parameters.Praias || '[]').map(function (linha) { return linha.PraiasFavoritas; });
var levadas = todas.slice(0, MAXIMO);
var url = window.location.origin + window.location.pathname + '?Lista=1' + base36(levadas.length, 2)
    + levadas.map(function (praia) {
        var numero = function (texto) { return Number(String(texto).replace(',', '.')); };
        return base36(numero(praia.Latitude) * 10000, 4) + base36(-numero(praia.Longitude) * 10000, 4) + conferencia(praia.BeachName);
    }).join('');
var texto = levadas.length === 1 ? TEXTOS.uma + levadas[0].BeachName
    : TEXTOS.varias.replace('#', levadas.length);
$parameters.Levou = levadas.length;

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
    navigator.share({ title: TEXTOS.titulo, text: texto, url: url }).then(
        function () { acabar(false, false); },
        function (erro) {
            // AbortError: a pessoa fechou a partilha
            if (erro && erro.name === 'AbortError') { acabar(false, false); } else { copiar(); }
        });
} else {
    copiar();
}

