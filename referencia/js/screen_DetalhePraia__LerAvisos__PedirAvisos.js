// Os textos seguem a língua da app (os Locales do módulo). Sem tradução, ficam em português.
var LINGUA = { 'en-GB': 'en', 'es-ES': 'es' }[$parameters.Lingua] || 'pt';
var maiuscula = function (texto) { return texto.charAt(0).toUpperCase() + texto.slice(1); };
var TEXTOS = {
    pt: {
        semana: ['domingo', 'segunda', 'terça', 'quarta', 'quinta', 'sexta', 'sábado'], hoje: 'hoje', amanha: 'amanhã',
        noDia: function (nome, dia) { return nome + ', ' + dia; },
        emVigor: function (dia, hora) { return 'Em vigor até ' + dia + ', às ' + hora; },
        noMesmoDia: function (dia, inicio, fim) { return maiuscula(dia) + ', das ' + inicio + ' às ' + fim; },
        entreDias: function (dia, inicio, outro, fim) { return 'De ' + dia + ', às ' + inicio + ', até ' + outro + ', às ' + fim; },
        distrito: function (nome) { return 'distrito ' + nome; },
        titulo: function (nivel, tipo) { return 'Aviso ' + nivel + ': ' + tipo.toLowerCase(); },
        texto: '', nenhum: 'Nenhum', um: '1 aviso', varios: ' avisos', falhou: 'Não foi possível ver'
    },
    en: {
        semana: ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'], hoje: 'today', amanha: 'tomorrow',
        noDia: function (nome, dia) { return nome + ' ' + dia; },
        emVigor: function (dia, hora) { return 'In force until ' + dia + ' at ' + hora; },
        noMesmoDia: function (dia, inicio, fim) { return maiuscula(dia) + ', ' + inicio + ' to ' + fim; },
        entreDias: function (dia, inicio, outro, fim) { return 'From ' + dia + ' at ' + inicio + ' until ' + outro + ' at ' + fim; },
        distrito: function (nome) { return nome.replace(/^d[aeo] /, '').replace('Lisboa', 'Lisbon') + ' district'; },
        niveis: { amarelo: 'Yellow', laranja: 'Orange', vermelho: 'Red' },
        tipos: {
            'Agitação Marítima': 'rough sea', 'Precipitação': 'rain', 'Nevoeiro': 'fog', 'Tempo Quente': 'hot weather',
            'Tempo Frio': 'cold weather', 'Neve': 'snow', 'Trovoada': 'thunderstorms', 'Vento': 'wind'
        },
        titulo: function (nivel, tipo) { return this.niveis[nivel] + ' warning: ' + (this.tipos[tipo] || tipo.toLowerCase()); },
        texto: 'IPMA text, in Portuguese: ', nenhum: 'None', um: '1 warning', varios: ' warnings', falhou: 'Could not be checked'
    },
    es: {
        semana: ['el domingo', 'el lunes', 'el martes', 'el miércoles', 'el jueves', 'el viernes', 'el sábado'], hoje: 'hoy', amanha: 'mañana',
        noDia: function (nome, dia) { return nome + ' ' + dia; },
        as: function (hora) { return (hora.slice(0, 2) === '01' ? ' a la ' : ' a las ') + hora; },
        emVigor: function (dia, hora) { return 'En vigor hasta ' + dia + this.as(hora); },
        noMesmoDia: function (dia, inicio, fim) { return maiuscula(dia) + ', de ' + inicio + ' a ' + fim; },
        entreDias: function (dia, inicio, outro, fim) { return 'Desde ' + dia + this.as(inicio) + ' hasta ' + outro + this.as(fim); },
        distrito: function (nome) { return 'distrito de ' + nome.replace(/^d[aeo] /, '').replace('Porto', 'Oporto'); },
        niveis: { amarelo: 'amarillo', laranja: 'naranja', vermelho: 'rojo' },
        tipos: {
            'Agitação Marítima': 'oleaje', 'Precipitação': 'lluvia', 'Nevoeiro': 'niebla', 'Tempo Quente': 'tiempo caluroso',
            'Tempo Frio': 'tiempo frío', 'Neve': 'nieve', 'Trovoada': 'tormentas', 'Vento': 'viento'
        },
        titulo: function (nivel, tipo) { return 'Aviso ' + this.niveis[nivel] + ': ' + (this.tipos[tipo] || tipo.toLowerCase()); },
        texto: 'Texto del IPMA, en portugués: ', nenhum: 'Ninguno', um: '1 aviso', varios: ' avisos', falhou: 'No se han podido consultar'
    }
}[LINGUA];

// Zona de aviso (distrito): a da referência mais próxima. As 120 referências foram tiradas dos limites oficiais dos distritos
// e acertam em todas as praias da lista. Cada uma é a latitude e a longitude a oeste, em milésimas de grau.
var DISTRITOS = {
    AVR: 'de Aveiro', BGC: 'de Bragança', BJA: 'de Beja', BRG: 'de Braga', CBO: 'de Castelo Branco', CBR: 'de Coimbra',
    EVR: 'de Évora', FAR: 'de Faro', GDA: 'da Guarda', LRA: 'de Leiria', LSB: 'de Lisboa', PTG: 'de Portalegre',
    PTO: 'do Porto', STB: 'de Setúbal', STM: 'de Santarém', VCT: 'de Viana do Castelo', VIS: 'de Viseu', VRL: 'de Vila Real'
};
var REFERENCIAS = {
    AVR: '40627 8360,41065 8263,40521 8783,40928 8467,40922 8129,41012 8646,40807 8271,40993 8213',
    BGC: '41177 7112,41641 7161,41077 6781,41567 7259',
    BJA: '37753 8808,37675 7494,38013 7935,37463 8797,38202 7486',
    BRG: '41539 8263,41452 8544,41599 8806,41426 8097,41377 7973,41767 8236,41385 8255,41636 8696,41594 7827,41594 8465,41474 8775,41516 7890',
    CBO: '40258 7581,39797 7951,40268 7144,40066 7805,39723 8108,40373 7467,40212 7745,39978 7960,39704 8223,40013 7799,39626 8162,40111 7717',
    CBR: '40090 7852,40490 8792,40265 7884,40100 8234,40047 7950,40347 7808,40036 8097,40058 8891,40046 7801,40249 8036,40290 8213,40085 7787,40026 8304',
    EVR: '38213 7522,38434 7350,38952 8166',
    FAR: '37439 8800,37472 7477',
    GDA: '40412 7467,40349 7093,40979 7099,40808 7390,40357 7781,40288 7710',
    LRA: '39919 8284,40003 8914,39293 9340,40021 8264',
    LSB: '38699 9252,38862 9052,39283 9336',
    PTG: '39488 7968,39121 8126',
    PTO: '41120 8241,41078 8517,41390 8245,41463 8776,41018 8644,41112 8065,41072 8260,41346 8467,41223 7897,41327 7978,41090 8175',
    STB: '37862 8794,38668 9020,38674 9233',
    STM: '39483 8002,38958 8522,39709 8014,39630 8253',
    VCT: '41921 8442,41636 8820,41615 8761,41701 8749,41650 8544',
    VIS: '40796 8256,40596 8236,41064 8008,40821 8012,41089 8179,41200 7406,40998 8171,40526 7967,41119 7914,41068 8261,40937 8104,40344 8124,40919 7514,41084 8142',
    VRL: '41754 7838,41360 7925,41378 7431,41159 7865,41632 7247,41563 7819,41637 7736,41236 7537,41249 7812'
};
var zonaDe = function (latitude, longitude) {
    var zona = '', menor = Infinity;
    Object.keys(REFERENCIAS).forEach(function (codigo) {
        REFERENCIAS[codigo].split(',').forEach(function (ponto) {
            var partes = ponto.split(' ');
            var norte = partes[0] / 1000 - latitude, oeste = (-partes[1] / 1000 - longitude) * 0.77;
            var distancia = norte * norte + oeste * oeste;
            if (distancia < menor) { menor = distancia; zona = codigo; }
        });
    });
    return menor < 1.5 ? zona : ''; // fora do continente não há zona
};

var CORES = { yellow: { nivel: 'amarelo', grau: 1 }, orange: { nivel: 'laranja', grau: 2 }, red: { nivel: 'vermelho', grau: 3 } };
var doisDigitos = function (valor) { return (valor < 10 ? '0' : '') + valor; };
var inicioDoDia = function (data) { return new Date(data.getFullYear(), data.getMonth(), data.getDate()).getTime(); };
var agora = new Date();
var nomeDoDia = function (data) {
    var dias = Math.round((inicioDoDia(data) - inicioDoDia(agora)) / 86400000);
    return dias === 0 ? TEXTOS.hoje : dias === 1 ? TEXTOS.amanha
        : TEXTOS.noDia(TEXTOS.semana[data.getDay()], doisDigitos(data.getDate()) + '/' + doisDigitos(data.getMonth() + 1));
};
var hora = function (data) { return doisDigitos(data.getHours()) + ':' + doisDigitos(data.getMinutes()); };
var quando = function (inicio, fim) {
    if (inicio <= agora) { return TEXTOS.emVigor(nomeDoDia(fim), hora(fim)); }
    if (inicioDoDia(inicio) === inicioDoDia(fim)) { return TEXTOS.noMesmoDia(nomeDoDia(inicio), hora(inicio), hora(fim)); }
    return TEXTOS.entreDias(nomeDoDia(inicio), hora(inicio), nomeDoDia(fim), hora(fim));
};
// O IPMA dá as horas em UTC. Aqui ficam na hora do telefone.
var lerData = function (texto) { return new Date(texto + 'Z'); };

var zona = zonaDe(Number($parameters.Latitude), Number($parameters.Longitude));
var acabar = function (avisos, resumo) {
    $parameters.Avisos = JSON.stringify(avisos);
    $parameters.Resumo = resumo;
    $parameters.Zona = zona ? TEXTOS.distrito(DISTRITOS[zona]) : '';
    $resolve();
};

// O ficheiro serve para todas as praias: guarda-se por 20 minutos
var MINUTOS = 20;
var buscar = function () {
    var guardado = window.waveSpotAvisos;
    if (guardado && Date.now() - guardado.quando < MINUTOS * 60000) { return Promise.resolve(guardado.lista); }
    var controlo = window.AbortController ? new AbortController() : null;
    var relogio = setTimeout(function () { if (controlo) { controlo.abort(); } }, 8000);
    return fetch('https://api.ipma.pt/open-data/forecast/warnings/warnings_www.json', controlo ? { signal: controlo.signal } : {})
    .then(function (resposta) {
        if (!resposta.ok) { throw new Error('HTTP ' + resposta.status); }
        return resposta.json();
    }).then(function (lista) {
        clearTimeout(relogio);
        window.waveSpotAvisos = { quando: Date.now(), lista: lista };
        return lista;
    }, function (erro) {
        clearTimeout(relogio);
        throw erro;
    });
};

if (!zona) {
    acabar([], '');
} else {
    var semResposta = false;
    buscar().catch(function (erro) {
        // Sem internet valem os avisos já lidos que ainda estejam em vigor
        if (!window.waveSpotAvisos) { throw erro; }
        semResposta = true;
        return window.waveSpotAvisos.lista;
    }).then(function (lista) {
        var avisos = lista.filter(function (aviso) {
            // Numa praia fluvial a agitação marítima não interessa
            return aviso.idAreaAviso === zona && CORES[aviso.awarenessLevelID] && lerData(aviso.endTime) > agora
                && ($parameters.Mar || aviso.awarenessTypeName !== 'Agitação Marítima');
        }).sort(function (a, b) {
            return CORES[b.awarenessLevelID].grau - CORES[a.awarenessLevelID].grau || lerData(a.startTime) - lerData(b.startTime);
        }).map(function (aviso) {
            // O nível fica em português: é ele que dá a cor ao aviso
            var nivel = CORES[aviso.awarenessLevelID].nivel;
            var texto = String(aviso.text || '').trim();
            return {
                Nivel: nivel,
                Titulo: TEXTOS.titulo(nivel, String(aviso.awarenessTypeName || '')),
                Quando: quando(lerData(aviso.startTime), lerData(aviso.endTime)),
                Texto: texto && TEXTOS.texto + texto
            };
        });
        acabar(avisos, avisos.length === 0 ? (semResposta ? TEXTOS.falhou : TEXTOS.nenhum) : avisos.length === 1 ? TEXTOS.um : avisos.length + TEXTOS.varios);
    }).catch(function () {
        acabar([], TEXTOS.falhou);
    });
}

