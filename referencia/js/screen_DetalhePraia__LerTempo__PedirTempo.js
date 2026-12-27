// Os textos seguem a língua da app (os Locales do módulo). Sem tradução, ficam em português.
var LINGUA = { 'en-GB': 'en', 'es-ES': 'es' }[$parameters.Lingua] || 'pt';
var CEU = {
    pt: { limpo: 'céu limpo', pouco: 'céu pouco nublado', parte: 'parcialmente nublado', encoberto: 'céu encoberto', nevoeiro: 'nevoeiro', chuvisco: 'chuvisco', chuva: 'chuva', neve: 'neve', aguaceiros: 'aguaceiros', trovoada: 'trovoada' },
    en: { limpo: 'clear sky', pouco: 'mostly clear', parte: 'partly cloudy', encoberto: 'overcast', nevoeiro: 'fog', chuvisco: 'drizzle', chuva: 'rain', neve: 'snow', aguaceiros: 'showers', trovoada: 'thunderstorms' },
    es: { limpo: 'cielo despejado', pouco: 'poco nuboso', parte: 'parcialmente nublado', encoberto: 'cielo cubierto', nevoeiro: 'niebla', chuvisco: 'llovizna', chuva: 'lluvia', neve: 'nieve', aguaceiros: 'chubascos', trovoada: 'tormenta' }
}[LINGUA];
var TEXTOS = {
    pt: {
        virgula: ',', uv: ['baixo', 'moderado', 'elevado', 'muito elevado', 'extremo'],
        hoje: 'hoje', amanha: 'amanhã', cerca: function (h, m) { return ', cerca das ' + h + ':' + m; },
        semana: ['Domingo', 'Segunda', 'Terça', 'Quarta', 'Quinta', 'Sexta', 'Sábado'], vento: 'Vento ',
        hora: function (h) { return h + 'h'; },
        ate: function (fim) { return 'agora até às ' + fim + 'h'; },
        das: function (inicio, fim) { return 'das ' + inicio + 'h às ' + fim + 'h'; },
        contras: ['trovoada', 'chuva provável', 'vento forte', 'tempo fresco', 'muito calor'], e: ' e $1',
        mesmoAssim: 'Mesmo assim, conte com ', sol: 'O índice UV é muito elevado: proteja-se do sol.',
        periodo: function (h) { return h.media + ' °C · vento até ' + h.vento + ' km/h · chuva ' + h.chuva + ' % · UV até ' + h.uv; },
        umaHora: function (h) { return h.hora + ': ' + h.temperatura + ' °C, vento ' + h.vento + ' km/h, chuva ' + h.chuva + ' %, UV ' + h.uv; },
        rumos: ['de norte', 'de nordeste', 'de este', 'de sudeste', 'de sul', 'de sudoeste', 'de oeste', 'de noroeste'],
        siglas: ['N', 'NE', 'E', 'SE', 'S', 'SO', 'O', 'NO'],
        cercaDe: 'cerca de ', a: ' a ', ondas: 'Ondas de ', periodoDe: 'Período de ',
        sempreFraco: 'vento sempre fraco', semFraco: 'sem horas de vento fraco', fraco: 'vento fraco ',
        forca: { fraco: 'Vento fraco', moderado: 'Vento moderado', forte: 'Vento forte' },
        umaOnda: function (o) { return o.hora + ': ondas de ' + o.altura + ', período de ' + o.periodo + ' segundos, ' + o.rumo + '. ' + o.vento; }
    },
    en: {
        virgula: '.', uv: ['low', 'moderate', 'high', 'very high', 'extreme'],
        hoje: 'today', amanha: 'tomorrow', cerca: function (h, m) { return ', around ' + h + ':' + m; },
        semana: ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'], vento: 'Wind ',
        hora: function (h) { return h + ':00'; },
        ate: function (fim) { return 'now until ' + fim + ':00'; },
        das: function (inicio, fim) { return inicio + ':00 to ' + fim + ':00'; },
        contras: ['thunderstorms', 'likely rain', 'strong wind', 'cool weather', 'intense heat'], e: ' and $1',
        mesmoAssim: 'Even so, expect ', sol: 'The UV index is very high: protect yourself from the sun.',
        periodo: function (h) { return h.media + ' °C · wind up to ' + h.vento + ' km/h · rain ' + h.chuva + '% · UV up to ' + h.uv; },
        umaHora: function (h) { return h.hora + ': ' + h.temperatura + ' °C, wind ' + h.vento + ' km/h, rain ' + h.chuva + '%, UV ' + h.uv; },
        rumos: ['from the north', 'from the north-east', 'from the east', 'from the south-east', 'from the south', 'from the south-west', 'from the west', 'from the north-west'],
        siglas: ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'],
        cercaDe: 'about ', a: ' to ', ondas: 'Waves of ', periodoDe: 'Period of ',
        sempreFraco: 'light wind all day', semFraco: 'no hours of light wind', fraco: 'light wind ',
        forca: { fraco: 'Light wind', moderado: 'Moderate wind', forte: 'Strong wind' },
        umaOnda: function (o) { return o.hora + ': waves of ' + o.altura + ', period of ' + o.periodo + ' seconds, ' + o.rumo + '. ' + o.vento; }
    },
    es: {
        virgula: ',', uv: ['bajo', 'moderado', 'alto', 'muy alto', 'extremo'],
        hoje: 'hoy', amanha: 'mañana', cerca: function (h, m) { return (h === '01' ? ', sobre la ' : ', sobre las ') + h + ':' + m; },
        semana: ['Domingo', 'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado'], vento: 'Viento ',
        hora: function (h) { return h + ' h'; },
        ate: function (fim) { return 'ahora hasta las ' + fim + ' h'; },
        das: function (inicio, fim) { return 'de ' + inicio + ' a ' + fim + ' h'; },
        contras: ['tormenta', 'lluvia probable', 'viento fuerte', 'tiempo fresco', 'mucho calor'], e: ' y $1',
        mesmoAssim: 'Aun así, cuente con ', sol: 'El índice UV es muy alto: protéjase del sol.',
        periodo: function (h) { return h.media + ' °C · viento hasta ' + h.vento + ' km/h · lluvia ' + h.chuva + ' % · UV hasta ' + h.uv; },
        umaHora: function (h) { return h.hora + ': ' + h.temperatura + ' °C, viento ' + h.vento + ' km/h, lluvia ' + h.chuva + ' %, UV ' + h.uv; },
        rumos: ['del norte', 'del noreste', 'del este', 'del sureste', 'del sur', 'del suroeste', 'del oeste', 'del noroeste'],
        siglas: ['N', 'NE', 'E', 'SE', 'S', 'SO', 'O', 'NO'],
        cercaDe: 'unos ', a: ' a ', ondas: 'Olas de ', periodoDe: 'Período de ',
        sempreFraco: 'viento siempre flojo', semFraco: 'sin horas de viento flojo', fraco: 'viento flojo ',
        forca: { fraco: 'Viento flojo', moderado: 'Viento moderado', forte: 'Viento fuerte' },
        umaOnda: function (o) { return o.hora + ': olas de ' + o.altura + ', período de ' + o.periodo + ' segundos, ' + o.rumo + '. ' + o.vento; }
    }
}[LINGUA];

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
var textoUV = function (indice) {
    if (indice <= 2) { return TEXTOS.uv[0]; }
    if (indice <= 5) { return TEXTOS.uv[1]; }
    if (indice <= 7) { return TEXTOS.uv[2]; }
    if (indice <= 10) { return TEXTOS.uv[3]; }
    return TEXTOS.uv[4];
};
var numero = function (valor, casas, unidade) {
    if (typeof valor !== 'number' || !isFinite(valor)) { return ''; }
    var potencia = Math.pow(10, casas);
    return (Math.round(valor * potencia) / potencia + 0).toFixed(casas).replace('.', TEXTOS.virgula) + unidade;
};
var pedir = function (url) {
    var controlo = window.AbortController ? new AbortController() : null;
    var relogio = setTimeout(function () { if (controlo) { controlo.abort(); } }, 8000);
    return fetch(url, controlo ? { signal: controlo.signal } : {}).then(function (resposta) {
        if (!resposta.ok) { throw new Error('HTTP ' + resposta.status); }
        return resposta.json();
    }).then(function (dados) {
        clearTimeout(relogio);
        return dados;
    }, function (erro) {
        clearTimeout(relogio);
        throw erro;
    });
};

var doisDigitos = function (valor) { return (valor < 10 ? '0' : '') + valor; };

// O modelo dá as marés sempre mais cedo do que as tabelas de marés. Diferença típica de 34 a 37 minutos,
// medida em 290 marés de dezembro de 2026 em Lagos, Leixões e Ponta Delgada.
var ACERTO_MARES = 35 * 60;

// Próxima maré cheia (sentido 1) ou vazia (sentido -1), pela altura do mar prevista hora a hora.
// A hora certa fica entre duas horas: calcula-se com a parábola que passa nos três pontos à volta.
var proximaMare = function (dados, sentido) {
    var horas = (dados.hourly || {}).time || [];
    var alturas = ((dados.hourly || {}).sea_level_height_msl || []).map(function (altura) {
        return typeof altura === 'number' ? altura * sentido : null;
    });
    var lidas = alturas.filter(function (altura) { return altura !== null; });
    // Sem dados, ou mar quase sem maré: não se mostra
    if (lidas.length < 24 || Math.max.apply(null, lidas) - Math.min.apply(null, lidas) < 0.2) { return ''; }
    var fuso = dados.utc_offset_seconds || 0;
    var agora = Date.now() / 1000;
    for (var i = 1; i < alturas.length - 1; i++) {
        var a = alturas[i - 1], b = alturas[i], c = alturas[i + 1];
        if (a === null || b === null || c === null || b < a || b <= c) { continue; }
        var quando = horas[i] + 3600 * (a - c) / (2 * (a - 2 * b + c)) + ACERTO_MARES;
        if (quando <= agora) { continue; }
        // Arredonda a 10 minutos: o modelo não dá mais do que isso
        var local = Math.round((quando + fuso) / 600) * 600;
        var data = new Date(local * 1000);
        var dias = Math.floor(local / 86400) - Math.floor((agora + fuso) / 86400);
        var nome = dias === 0 ? TEXTOS.hoje : dias === 1 ? TEXTOS.amanha : doisDigitos(data.getUTCDate()) + '/' + doisDigitos(data.getUTCMonth() + 1);
        return nome + TEXTOS.cerca(doisDigitos(data.getUTCHours()), doisDigitos(data.getUTCMinutes()));
    }
    return '';
};

var preverDias = function (dia) {
    var maiuscula = function (texto) { return texto.charAt(0).toUpperCase() + texto.slice(1); };
    var valor = function (campo, i) { return dia[campo] ? dia[campo][i] : null; };
    return (dia.time || []).map(function (data, i) {
        var partes = data.split('-');
        var resumo = textoTempo(valor('weather_code', i));
        var vento = numero(valor('wind_speed_10m_max', i), 0, ' km/h');
        var uv = valor('uv_index_max', i);
        return {
            Dia: i === 0 ? maiuscula(TEXTOS.hoje) : i === 1 ? maiuscula(TEXTOS.amanha)
                : TEXTOS.semana[new Date(+partes[0], partes[1] - 1, +partes[2]).getDay()] + ', ' + partes[2] + '/' + partes[1],
            Resumo: maiuscula(resumo),
            Maxima: numero(valor('temperature_2m_max', i), 0, ' °C'),
            Detalhe: [vento && TEXTOS.vento + vento, typeof uv === 'number' ? 'UV ' + Math.round(uv) : ''].filter(Boolean).join(' · ')
        };
    }).filter(function (previsto) { return previsto.Maxima !== ''; });
};

// Horas de sol de hoje (a partir de agora) e de amanhã, com o período de 3 horas melhor para estar na praia.
var PERIODO = 3;
var PESO_HORA = { calor: 35, calma: 25, seco: 25, uv: 15 }; // soma 100
var entre0e1 = function (valor) { return Math.max(0, Math.min(1, valor)); };
var notaDaHora = function (h) {
    if (h.codigo >= 95) { return 0; } // trovoada
    var calor = h.temperatura <= 28 ? entre0e1((h.temperatura - 12) / 12) : entre0e1((40 - h.temperatura) / 12);
    var calma = 1 - entre0e1((h.vento - 10) / 30);
    var seco = 1 - entre0e1((h.chuva || 0) / 100);
    if (h.codigo >= 51 && h.codigo <= 86) { seco = Math.min(seco, 0.3); }
    var uv = 1 - entre0e1(((h.uv || 0) - 5) / 6);
    return PESO_HORA.calor * calor + PESO_HORA.calma * calma + PESO_HORA.seco * seco + PESO_HORA.uv * uv;
};
var preverHoras = function (horas, data, agora) {
    var linhas = (horas.time || []).map(function (quando, i) {
        var valor = function (campo) { return horas[campo] && typeof horas[campo][i] === 'number' ? horas[campo][i] : null; };
        return {
            data: quando.slice(0, 10), hora: +quando.slice(11, 13), sol: valor('is_day') === 1,
            temperatura: valor('temperature_2m'), vento: valor('wind_speed_10m'),
            chuva: valor('precipitation_probability'), uv: valor('uv_index'), codigo: valor('weather_code')
        };
    }).filter(function (h) {
        return h.data === data && h.sol && h.hora >= 8 && h.hora <= 20 && h.temperatura !== null && h.vento !== null;
    });
    if (!linhas.length) { return { Titulo: '', Detalhe: '', Aviso: '', Horas: [] }; }

    var tamanho = Math.min(PERIODO, linhas.length);
    var melhor = 0, melhorNota = -1;
    for (var i = 0; i + tamanho <= linhas.length; i++) {
        var soma = linhas.slice(i, i + tamanho).reduce(function (total, h) { return total + notaDaHora(h); }, 0);
        if (soma > melhorNota) { melhorNota = soma; melhor = i; }
    }
    var periodo = linhas.slice(melhor, melhor + tamanho);
    var maximo = function (campo) { return Math.max.apply(null, periodo.map(function (h) { return h[campo] || 0; })); };
    var media = periodo.reduce(function (total, h) { return total + h.temperatura; }, 0) / tamanho;
    var fim = periodo[tamanho - 1].hora + 1;
    var jaComecou = !!agora && agora.slice(0, 10) === data && +agora.slice(11, 13) === periodo[0].hora;

    var contras = [
        maximo('codigo') >= 95 && TEXTOS.contras[0],
        maximo('codigo') < 95 && maximo('chuva') >= 50 && TEXTOS.contras[1],
        maximo('vento') >= 30 && TEXTOS.contras[2],
        media < 18 && TEXTOS.contras[3],
        media > 34 && TEXTOS.contras[4]
    ].filter(Boolean);
    var avisos = [
        contras.length ? TEXTOS.mesmoAssim + contras.join(', ').replace(/, ([^,]*)$/, TEXTOS.e) + '.' : '',
        maximo('uv') >= 7.5 ? TEXTOS.sol : ''
    ].filter(Boolean);

    var inteiro = function (valor) { return valor === null ? '–' : String(Math.round(valor) + 0); };
    return {
        Titulo: jaComecou ? TEXTOS.ate(fim) : TEXTOS.das(periodo[0].hora, fim),
        Detalhe: TEXTOS.periodo({
            media: inteiro(media), vento: inteiro(maximo('vento')), chuva: inteiro(maximo('chuva')), uv: inteiro(maximo('uv'))
        }),
        Aviso: avisos.join(' '),
        Horas: linhas.map(function (h, i) {
            return {
                Hora: TEXTOS.hora(h.hora), Temperatura: inteiro(h.temperatura), Vento: inteiro(h.vento),
                Chuva: inteiro(h.chuva), UV: inteiro(h.uv), Boa: i >= melhor && i < melhor + tamanho,
                Descricao: TEXTOS.umaHora({
                    hora: TEXTOS.hora(h.hora), temperatura: inteiro(h.temperatura), vento: inteiro(h.vento),
                    chuva: inteiro(h.chuva), uv: inteiro(h.uv)
                })
            };
        })
    };
};

// Ondas hora a hora enquanto há luz, com a força do vento em cada hora.
// Vento com as classes do IPMA: fraco até 15 km/h, moderado até 35, forte daí para cima.
// Em Vento vai sempre o nome em português, que dá a cor de cada hora: o ecrã é que o traduz.
var preverOndas = function (dados, ventos, data) {
    var fuso = dados.utc_offset_seconds || 0;
    var mar = dados.hourly || {};
    var horas = (mar.time || []).map(function (quando, i) {
        var chave = new Date((quando + fuso) * 1000).toISOString().slice(0, 13);
        var valor = function (campo) { return mar[campo] && typeof mar[campo][i] === 'number' ? mar[campo][i] : null; };
        return {
            data: chave.slice(0, 10), hora: +chave.slice(11, 13), vento: ventos[chave],
            altura: valor('wave_height'), periodo: valor('wave_period'), graus: valor('wave_direction')
        };
    }).filter(function (h) {
        return h.data === data && h.vento && h.vento.sol && typeof h.vento.kmh === 'number'
            && h.altura !== null && h.periodo !== null && h.graus !== null;
    }).map(function (h) {
        h.rumo = Math.round(h.graus / 45) % 8;
        h.forca = h.vento.kmh < 15 ? 'fraco' : h.vento.kmh <= 35 ? 'moderado' : 'forte';
        return h;
    });
    if (!horas.length) { return { Resumo: '', Detalhe: '', Horas: [] }; }

    var entre = function (campo, casas, unidade) {
        var valores = horas.map(function (h) { return h[campo]; });
        var menor = numero(Math.min.apply(null, valores), casas, ''), maior = numero(Math.max.apply(null, valores), casas, '');
        return (menor === maior ? TEXTOS.cercaDe + maior : menor + TEXTOS.a + maior) + unidade;
    };
    // Rumo mais frequente e o maior período seguido de vento fraco
    var vezes = TEXTOS.rumos.map(function (nome, i) { return horas.filter(function (h) { return h.rumo === i; }).length; });
    var rumo = vezes.indexOf(Math.max.apply(null, vezes));
    var calmo = null, atual = null;
    horas.forEach(function (h) {
        if (h.forca !== 'fraco') { atual = null; return; }
        if (atual) { atual.fim = h.hora; } else { atual = { inicio: h.hora, fim: h.hora }; }
        if (!calmo || atual.fim - atual.inicio > calmo.fim - calmo.inicio) { calmo = atual; }
    });
    var sempreFraco = horas.every(function (h) { return h.forca === 'fraco'; });
    return {
        Resumo: TEXTOS.ondas + entre('altura', 1, ' m') + ', ' + TEXTOS.rumos[rumo],
        Detalhe: TEXTOS.periodoDe + entre('periodo', 0, ' s') + ' · ' + (sempreFraco ? TEXTOS.sempreFraco
            : calmo ? TEXTOS.fraco + TEXTOS.das(calmo.inicio, calmo.fim + 1) : TEXTOS.semFraco),
        Horas: horas.map(function (h) {
            return {
                Hora: TEXTOS.hora(h.hora), Altura: numero(h.altura, 1, ' m'), Periodo: numero(h.periodo, 0, ' s'),
                Direcao: TEXTOS.siglas[h.rumo], Vento: h.forca,
                Descricao: TEXTOS.umaOnda({
                    hora: TEXTOS.hora(h.hora), altura: numero(h.altura, 1, ' m'), periodo: numero(h.periodo, 0, ''),
                    rumo: TEXTOS.rumos[h.rumo], vento: TEXTOS.forca[h.forca] + ', ' + numero(h.vento.kmh, 0, ' km/h')
                })
            };
        })
    };
};

var onde = '?latitude=' + encodeURIComponent($parameters.Latitude) + '&longitude=' + encodeURIComponent($parameters.Longitude);

var tempo = pedir('https://api.open-meteo.com/v1/forecast' + onde
    + '&current=temperature_2m,wind_speed_10m,weather_code'
    + '&daily=weather_code,temperature_2m_max,temperature_2m_min,wind_speed_10m_max,uv_index_max,sunrise,sunset'
    // As próximas 48 horas chegam para o resto de hoje e o dia de amanhã
    + '&hourly=temperature_2m,precipitation_probability,weather_code,wind_speed_10m,uv_index,is_day&forecast_hours=48'
    + '&timezone=auto&forecast_days=7');

// Se o mar falhar, mostra-se só o tempo
var mar = $parameters.Mar
    ? pedir('https://marine-api.open-meteo.com/v1/marine' + onde + '&current=wave_height,sea_surface_temperature'
        + '&hourly=sea_level_height_msl,wave_height,wave_period,wave_direction&timezone=auto&timeformat=unixtime&forecast_days=3').catch(function () { return {}; })
    : Promise.resolve({});

$parameters.Agora = ''; $parameters.MinimaMaxima = ''; $parameters.Vento = '';
$parameters.IndiceUV = ''; $parameters.Ondas = ''; $parameters.Agua = '';
$parameters.MareCheia = ''; $parameters.MareVazia = ''; $parameters.Dias = '[]';
var semHoras = { Titulo: '', Detalhe: '', Aviso: '', Horas: [] };
$parameters.Horas = JSON.stringify({ Hoje: semHoras, Amanha: semHoras });
$parameters.NascerSol = ''; $parameters.PorSol = '';
var semOndas = { Resumo: '', Detalhe: '', Horas: [] };
$parameters.Surf = JSON.stringify({ Hoje: semOndas, Amanha: semOndas });

Promise.all([tempo, mar]).then(function (respostas) {
    var agora = respostas[0].current || {};
    var dia = respostas[0].daily || {};
    var noMar = respostas[1].current || {};
    var primeiro = function (lista) { return lista && lista.length ? lista[0] : null; };

    var graus = numero(agora.temperature_2m, 0, ' °C');
    var resumo = textoTempo(agora.weather_code);
    $parameters.Agora = graus && resumo ? graus + ', ' + resumo : graus;
    var minima = numero(primeiro(dia.temperature_2m_min), 0, '');
    var maxima = numero(primeiro(dia.temperature_2m_max), 0, '');
    $parameters.MinimaMaxima = minima && maxima ? minima + ' / ' + maxima + ' °C' : '';
    $parameters.Vento = numero(agora.wind_speed_10m, 0, ' km/h');
    var uv = primeiro(dia.uv_index_max);
    $parameters.IndiceUV = typeof uv === 'number' ? Math.round(uv) + ' (' + textoUV(Math.round(uv)) + ')' : '';
    $parameters.Ondas = numero(noMar.wave_height, 1, ' m');
    $parameters.Agua = numero(noMar.sea_surface_temperature, 0, ' °C');
    $parameters.MareCheia = proximaMare(respostas[1], 1);
    $parameters.MareVazia = proximaMare(respostas[1], -1);
    $parameters.Dias = JSON.stringify(preverDias(dia));
    var datas = dia.time || [];
    var porHoras = respostas[0].hourly || {};
    $parameters.Horas = JSON.stringify({
        Hoje: preverHoras(porHoras, datas[0], agora.time),
        Amanha: preverHoras(porHoras, datas[1], agora.time)
    });
    // As horas do sol já vêm na hora do sítio: 2026-12-23T07:52
    $parameters.NascerSol = String(primeiro(dia.sunrise) || '').slice(11, 16);
    $parameters.PorSol = String(primeiro(dia.sunset) || '').slice(11, 16);
    var ventos = {};
    (porHoras.time || []).forEach(function (quando, i) {
        ventos[quando.slice(0, 13)] = { kmh: (porHoras.wind_speed_10m || [])[i], sol: (porHoras.is_day || [])[i] === 1 };
    });
    $parameters.Surf = JSON.stringify({
        Hoje: preverOndas(respostas[1], ventos, datas[0]),
        Amanha: preverOndas(respostas[1], ventos, datas[1])
    });
    $parameters.Lido = graus !== '';
    $resolve();
}).catch(function () {
    $parameters.Lido = false;
    $resolve();
});
