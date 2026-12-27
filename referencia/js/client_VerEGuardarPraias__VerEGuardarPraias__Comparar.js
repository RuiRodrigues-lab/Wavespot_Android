// Devolve só o que mudou. Assim as praias iguais mantêm o Id e os ecrãs abertos continuam certos.
var textos = ['NomePraia', 'ClasseDeQualidade', 'PlaceId'];
var numeros = ['Latitude', 'Longitude', 'Fluvial', 'Rating', 'UserRatingsTotal', 'BeachScore', 'Oceano'];

var texto = function (valor) { return valor === null || valor === undefined ? '' : String(valor); };
var numero = function (valor) { return Number(valor) || 0; };
var chave = function (praia) { return texto(praia.NomePraia) + '|' + texto(praia.PlaceId); };
var iguais = function (a, b) {
    return textos.every(function (campo) { return texto(a[campo]) === texto(b[campo]); })
        && numeros.every(function (campo) { return Math.abs(numero(a[campo]) - numero(b[campo])) < 0.00002; });
};
var distancia = function (a, b) {
    return Math.abs(numero(a.Latitude) - numero(b.Latitude)) + Math.abs(numero(a.Longitude) - numero(b.Longitude));
};

// Faixas de Ids que continuam no servidor, por ordem: 1-500,502-900
var listaInteira = $parameters.ListaInteira;
var faixas = texto($parameters.IdsQueFicam).split(',').filter(Boolean).map(function (faixa) { return faixa.split('-').map(Number); });
var continua = function (id) {
    var de = 0, ate = faixas.length - 1;
    while (de <= ate) {
        var meio = Math.floor((de + ate) / 2);
        if (id < faixas[meio][0]) { ate = meio - 1; } else if (id > faixas[meio][1]) { de = meio + 1; } else { return true; }
    }
    return false;
};

// 1. As que continuam no servidor ficam como estão; as outras mudaram ou já não existem
var continuam = 0;
var noTelefone = Object.create(null);
JSON.parse($parameters.NoTelefone || '[]').forEach(function (linha) {
    var praia = linha.ListaPraias || linha;
    if (!listaInteira && continua(numero(praia.IdServidor))) { continuam++; return; }
    var grupo = noTelefone[chave(praia)] || (noTelefone[chave(praia)] = []);
    grupo.push(praia);
});

// 2. Das recebidas, as iguais também ficam como estão
var recebidas = JSON.parse($parameters.NoServidor || '[]');
var porGuardar = recebidas.filter(function (praia) {
    var grupo = noTelefone[chave(praia)] || [];
    for (var i = 0; i < grupo.length; i++) {
        if (numero(grupo[i].IdServidor) === numero(praia.Id) && iguais(praia, grupo[i])) { grupo.splice(i, 1); return false; }
    }
    return true;
});

// 3. As que mudaram ficam com o Id da mais próxima com o mesmo nome; as novas vão sem Id
var mudou = false;
var aGuardar = porGuardar.map(function (praia) {
    var grupo = noTelefone[chave(praia)] || [];
    grupo.sort(function (a, b) { return distancia(praia, a) - distancia(praia, b); });
    var antiga = grupo.shift();
    if (!antiga || !iguais(praia, antiga)) { mudou = true; }
    praia.IdServidor = praia.Id;
    praia.Id = antiga ? antiga.Id : 0;
    return { ListaPraias: praia };
});

// 4. As que sobram já não existem no servidor
var aApagar = [];
Object.keys(noTelefone).forEach(function (nome) {
    noTelefone[nome].forEach(function (praia) { aApagar.push(praia.Id); });
});

$parameters.AGuardar = JSON.stringify(aGuardar);
$parameters.AApagar = JSON.stringify(aApagar);
$parameters.Mudou = mudou || aApagar.length > 0;
$parameters.Completo = continuam + recebidas.length === numero($parameters.TotalNoServidor);
