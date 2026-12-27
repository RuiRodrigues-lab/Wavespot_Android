// Os textos seguem a língua da app (os Locales do módulo). Sem tradução, ficam em português.
var LINGUA = { 'en-GB': 'en', 'es-ES': 'es' }[$parameters.Lingua] || 'pt';
var CEU = {
    pt: { limpo: 'céu limpo', pouco: 'céu pouco nublado', parte: 'parcialmente nublado', encoberto: 'céu encoberto', nevoeiro: 'nevoeiro', chuvisco: 'chuvisco', chuva: 'chuva', neve: 'neve', aguaceiros: 'aguaceiros', trovoada: 'trovoada' },
    en: { limpo: 'clear sky', pouco: 'mostly clear', parte: 'partly cloudy', encoberto: 'overcast', nevoeiro: 'fog', chuvisco: 'drizzle', chuva: 'rain', neve: 'snow', aguaceiros: 'showers', trovoada: 'thunderstorms' },
    es: { limpo: 'cielo despejado', pouco: 'poco nuboso', parte: 'parcialmente nublado', encoberto: 'cielo cubierto', nevoeiro: 'niebla', chuvisco: 'llovizna', chuva: 'lluvia', neve: 'nieve', aguaceiros: 'chubascos', trovoada: 'tormenta' }
}[LINGUA];
var VENTO = { pt: ' · vento ', en: ' · wind ', es: ' · viento ' }[LINGUA];
// Tempo agora em cada favorita, num só pedido. Guarda as respostas 15 minutos, para não voltar a pedir
// quando a lista é lida outra vez (distâncias, remoções, mais praias).
var MINUTOS_GUARDADO = 15;
var guardado = window.waveSpotTempo = window.waveSpotTempo || {};
var praias = JSON.parse($parameters.Praias || '[]').map(function (praia) {
    return { Latitude: praia.Latitude, Longitude: praia.Longitude, chave: praia.Latitude + ',' + praia.Longitude + '|' + LINGUA };
});
var textoTempo = function (codigo) {
    if (codigo === 0) { return CEU.limpo; }
    if (codigo === 1) { return CEU.pouco; }
    if (codigo === 2) { return CEU.parte; }
    if (codigo === 3) { return CEU.encoberto; }
    if (codigo === 45 || codigo === 48) { return CEU.nevoeiro; }
    if (codigo >= 51 && codigo <= 57) { return CEU.chuvisco; }
    if (codigo >= 61 && codigo <= 67) { return CEU.chuva; }
    if ((codigo >= 71 && codigo <= 77) || codigo === 85 || codigo === 86) { return CEU.neve; }
    if (codigo >= 80 && codigo <= 82) { return CEU.aguaceiros; }
    if (codigo >= 95) { return CEU.trovoada; }
    return '';
};
var lerGuardado = function (chave) {
    var tempo = guardado[chave];
    return tempo && Date.now() - tempo.quando < MINUTOS_GUARDADO * 60000 ? tempo.texto : '';
};
var pedirEmFalta = function () {
    var emFalta = praias.filter(function (praia) {
        return !lerGuardado(praia.chave) && Number(praia.Latitude) && Number(praia.Longitude);
    });
    if (!emFalta.length) { return null; }
    var juntar = function (campo) { return emFalta.map(function (praia) { return Number(praia[campo]).toFixed(4); }).join(','); };
    var controlo = window.AbortController ? new AbortController() : null;
    var relogio = setTimeout(function () { if (controlo) { controlo.abort(); } }, 8000);
    return fetch('https://api.open-meteo.com/v1/forecast?latitude=' + juntar('Latitude') + '&longitude=' + juntar('Longitude')
        + '&current=temperature_2m,wind_speed_10m,weather_code&timezone=auto', controlo ? { signal: controlo.signal } : {})
    .then(function (resposta) {
        if (!resposta.ok) { throw new Error('HTTP ' + resposta.status); }
        return resposta.json();
    }).then(function (dados) {
        var lugares = Array.isArray(dados) ? dados : [dados];
        emFalta.forEach(function (praia, i) {
            var agora = lugares[i].current;
            guardado[praia.chave] = {
                quando: Date.now(),
                texto: [(Math.round(agora.temperature_2m) + 0) + ' °C', textoTempo(agora.weather_code)].filter(Boolean).join(', ')
                    + VENTO + Math.round(agora.wind_speed_10m) + ' km/h'
            };
        });
    }).finally(function () { clearTimeout(relogio); });
};

// Um pedido de cada vez: o segundo já encontra as respostas do primeiro
var pedido = (window.waveSpotTempoPedido || Promise.resolve()).then(pedirEmFalta).catch(function () { });
window.waveSpotTempoPedido = pedido;
pedido.then(function () {
    $parameters.Tempos = JSON.stringify(praias.map(function (praia) {
        return { Latitude: praia.Latitude, Longitude: praia.Longitude, Tempo: lerGuardado(praia.chave) };
    }));
    $resolve();
});
