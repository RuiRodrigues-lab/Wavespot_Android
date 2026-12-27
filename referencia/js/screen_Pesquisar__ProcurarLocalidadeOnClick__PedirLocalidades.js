var simples = function (texto) {
    return String(texto || '').normalize('NFD').replace(/[̀-ͯ]/g, '').trim().toLowerCase();
};
var controlo = window.AbortController ? new AbortController() : null;
var relogio = setTimeout(function () { if (controlo) { controlo.abort(); } }, 8000);

fetch('https://geocoding-api.open-meteo.com/v1/search?name=' + encodeURIComponent($parameters.Nome.trim())
    + '&count=20&language=pt&countryCode=PT&format=json', controlo ? { signal: controlo.signal } : {})
.then(function (resposta) {
    if (!resposta.ok) { throw new Error('HTTP ' + resposta.status); }
    return resposta.json();
}).then(function (dados) {
    clearTimeout(relogio);
    // Só povoações, ilhas e concelhos: ficam de fora aeroportos, parques e hotéis
    var lugares = (dados.results || []).filter(function (lugar) { return /^(PPL|ISL|ADM)/.test(lugar.feature_code || ''); });
    // Com o nome exato, os parecidos (Porto, Portomar) só atrapalham
    var exatos = lugares.filter(function (lugar) { return simples(lugar.name) === simples($parameters.Nome); });
    var vistos = Object.create(null);
    var lista = (exatos.length ? exatos : lugares).map(function (lugar) {
        var regiao = [lugar.admin2, lugar.admin1].filter(function (parte, i, partes) {
            return parte && parte !== lugar.name && partes.indexOf(parte) === i;
        }).join(', ');
        return { Nome: lugar.name, Regiao: regiao, Latitude: lugar.latitude, Longitude: lugar.longitude };
    }).filter(function (lugar) {
        var chave = lugar.Nome + '|' + lugar.Regiao;
        if (vistos[chave]) { return false; }
        vistos[chave] = true;
        return true;
    });
    $parameters.Localidades = JSON.stringify(lista.slice(0, 6));
    $parameters.Lido = true;
    $resolve();
}).catch(function () {
    clearTimeout(relogio);
    $parameters.Localidades = '[]';
    $parameters.Lido = false;
    $resolve();
});
