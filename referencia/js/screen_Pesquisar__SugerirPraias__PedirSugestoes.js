// Os textos seguem a língua da app (os Locales do módulo). Sem tradução, ficam em português.
var LINGUA = { 'en-GB': 'en', 'es-ES': 'es' }[$parameters.Lingua] || 'pt';
var CEU = {
    pt: { limpo: 'céu limpo', pouco: 'céu pouco nublado', parte: 'parcialmente nublado', encoberto: 'céu encoberto', nevoeiro: 'nevoeiro', chuvisco: 'chuvisco', chuva: 'chuva', neve: 'neve', aguaceiros: 'aguaceiros', trovoada: 'trovoada' },
    en: { limpo: 'clear sky', pouco: 'mostly clear', parte: 'partly cloudy', encoberto: 'overcast', nevoeiro: 'fog', chuvisco: 'drizzle', chuva: 'rain', neve: 'snow', aguaceiros: 'showers', trovoada: 'thunderstorms' },
    es: { limpo: 'cielo despejado', pouco: 'poco nuboso', parte: 'parcialmente nublado', encoberto: 'cielo cubierto', nevoeiro: 'niebla', chuvisco: 'llovizna', chuva: 'lluvia', neve: 'nieve', aguaceiros: 'chubascos', trovoada: 'tormenta' }
}[LINGUA];
var TEXTOS = {
    pt: { maxima: 'Máxima de ', vento: ' · vento ', ventoAte: ' · vento até ' },
    en: { maxima: 'High of ', vento: ' · wind ', ventoAte: ' · wind up to ' },
    es: { maxima: 'Máxima de ', vento: ' · viento ', ventoAte: ' · viento hasta ' }
}[LINGUA];
var MINUTOS_GUARDADAS = 15;
var CANDIDATAS = 12;
var PESO = { score: 40, distancia: 20, vento: 20, tempo: 20 }; // soma 100

var entre0e1 = function (valor) { return Math.max(0, Math.min(1, valor)); };
var tempoAgora = function (codigo) {
    if (codigo === 0) { return { texto: CEU.limpo, nota: 1 }; }
    if (codigo === 1) { return { texto: CEU.pouco, nota: 1 }; }
    if (codigo === 2) { return { texto: CEU.parte, nota: 0.85 }; }
    if (codigo === 3) { return { texto: CEU.encoberto, nota: 0.5 }; }
    if (codigo === 45 || codigo === 48) { return { texto: CEU.nevoeiro, nota: 0.3 }; }
    if (codigo >= 51 && codigo <= 57) { return { texto: CEU.chuvisco, nota: 0.1 }; }
    if (codigo >= 61 && codigo <= 67) { return { texto: CEU.chuva, nota: -0.5 }; }
    if ((codigo >= 71 && codigo <= 77) || codigo === 85 || codigo === 86) { return { texto: CEU.neve, nota: -0.5 }; }
    if (codigo >= 80 && codigo <= 82) { return { texto: CEU.aguaceiros, nota: -0.5 }; }
    if (codigo >= 95) { return { texto: CEU.trovoada, nota: -1 }; }
    return { texto: '', nota: 0.5 };
};
var acabar = function (lido, sugestoes) {
    $parameters.Lido = lido;
    $parameters.Sugestoes = JSON.stringify(sugestoes);
    $resolve();
};

// 1. Escolhe as candidatas só com o que está no telefone
var raio = Math.max(1, $parameters.Raio);
var candidatas = JSON.parse($parameters.Praias || '[]').filter(function (linha) {
    // Fora: avaliação que pode ser de outra praia e água má
    return Number(linha.PorConfirmar) !== 1 && linha.ListaPraias.ClasseDeQualidade !== 'Má' && Number(linha.ListaPraias.BeachScore) > 0;
}).map(function (linha) {
    var praia = linha.ListaPraias;
    var distancia = Number(linha.Distancia) || 0;
    return {
        Id: praia.Id, NomePraia: praia.NomePraia, Distancia: distancia, BeachScore: Number(praia.BeachScore),
        latitude: Number(praia.Latitude), longitude: Number(praia.Longitude),
        nota: PESO.score * entre0e1(Number(praia.BeachScore) / 10) + PESO.distancia * (1 - entre0e1(distancia / raio))
    };
}).sort(function (a, b) { return b.nota - a.nota; }).slice(0, CANDIDATAS);

// Uma entrada por pesquisa, dia e língua, para trocar de dia sem pedir outra vez
var todas = window.waveSpotSugestoes = window.waveSpotSugestoes || {};
var chave = $parameters.Chave + '|' + LINGUA;
var guardadas = todas[chave];
var hoje = !$parameters.Dia;
if (!candidatas.length) {
    acabar(true, []);
} else if (guardadas && Date.now() - guardadas.quando < MINUTOS_GUARDADAS * 60000) {
    // Ao voltar do detalhe de uma praia não é preciso pedir outra vez
    acabar(true, guardadas.sugestoes);
} else {
    var controlo = window.AbortController ? new AbortController() : null;
    var relogio = setTimeout(function () { if (controlo) { controlo.abort(); } }, 8000);
    var juntar = function (campo) { return candidatas.map(function (praia) { return praia[campo].toFixed(4); }).join(','); };

    // 2. Um só pedido para todas: o tempo agora ou, noutro dia, a previsão para o dia todo
    fetch('https://api.open-meteo.com/v1/forecast?latitude=' + juntar('latitude') + '&longitude=' + juntar('longitude')
        + (hoje ? '&current=temperature_2m,wind_speed_10m,weather_code'
            : '&daily=temperature_2m_max,wind_speed_10m_max,weather_code&start_date=' + $parameters.Dia + '&end_date=' + $parameters.Dia)
        + '&timezone=auto', controlo ? { signal: controlo.signal } : {})
    .then(function (resposta) {
        if (!resposta.ok) { throw new Error('HTTP ' + resposta.status); }
        return resposta.json();
    }).then(function (dados) {
        clearTimeout(relogio);
        var lugares = Array.isArray(dados) ? dados : [dados];
        candidatas.forEach(function (praia, i) {
            var dia = lugares[i].daily;
            var agora = hoje ? lugares[i].current : {
                temperature_2m: dia.temperature_2m_max[0], wind_speed_10m: dia.wind_speed_10m_max[0], weather_code: dia.weather_code[0]
            };
            if (typeof agora.temperature_2m !== 'number' || typeof agora.wind_speed_10m !== 'number') { throw new Error('Sem dados'); }
            var tempo = tempoAgora(agora.weather_code);
            // Até 10 km/h de vento não incomoda; a partir de 40 não soma nada
            praia.nota += PESO.vento * (1 - entre0e1((agora.wind_speed_10m - 10) / 30)) + PESO.tempo * tempo.nota;
            praia.Tempo = (hoje ? '' : TEXTOS.maxima) + [(Math.round(agora.temperature_2m) + 0) + ' °C', tempo.texto].filter(Boolean).join(', ')
                + (hoje ? TEXTOS.vento : TEXTOS.ventoAte) + Math.round(agora.wind_speed_10m) + ' km/h';
        });
        var sugestoes = candidatas.sort(function (a, b) { return b.nota - a.nota; }).slice(0, 3).map(function (praia) {
            return { Id: praia.Id, NomePraia: praia.NomePraia, Distancia: praia.Distancia, BeachScore: praia.BeachScore, Tempo: praia.Tempo };
        });
        todas[chave] = { quando: Date.now(), sugestoes: sugestoes };
        acabar(true, sugestoes);
    }).catch(function () {
        clearTimeout(relogio);
        acabar(false, []);
    });
}
