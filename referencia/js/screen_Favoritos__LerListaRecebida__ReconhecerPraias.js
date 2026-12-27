// Formato do link: ver PartilharLista, em PartilharFavoritasOnClick
var conferencia = function (nome) {
    var soma = 0;
    String(nome).normalize('NFC').trim().split('').forEach(function (letra) { soma = (soma * 31 + letra.charCodeAt(0)) % 1296; });
    return ('0' + soma.toString(36)).slice(-2);
};
var acabar = function (estado, recebidas, desconhecidas) {
    $parameters.Estado = estado;
    $parameters.Recebidas = JSON.stringify(recebidas);
    $parameters.Novas = recebidas.filter(function (praia) { return !praia.JaFavorita; }).length;
    $parameters.Desconhecidas = desconhecidas;
};
var numero = function (texto) { return Number(String(texto).replace(',', '.')); };
var perto = function (a, b, folga) {
    return Math.abs(a.latitude - b.latitude) < folga && Math.abs(a.longitude - b.longitude) < folga;
};

var lista = $parameters.Lista.trim().toLowerCase();
var praias = JSON.parse($parameters.Praias || '[]').map(function (linha) {
    var praia = linha.ListaPraias;
    return { dados: praia, latitude: numero(praia.Latitude), longitude: numero(praia.Longitude) };
});
var favoritas = JSON.parse($parameters.Favoritas || '[]').map(function (linha) {
    var praia = linha.PraiasFavoritas;
    return { nome: praia.BeachName, latitude: numero(praia.Latitude), longitude: numero(praia.Longitude) };
});

if (window.waveSpotListaTratada === lista) {
    // Já foi adicionada ou fechada: não volta a aparecer ao andar para trás
    acabar(0, [], 0);
} else if (!/^1[0-9a-z]{2}([0-9a-z]{10})+$/.test(lista) || lista.length !== 3 + 10 * parseInt(lista.slice(1, 3), 36)) {
    acabar(3, [], 0);
} else if (!praias.length) {
    acabar(4, [], 0);
} else {
    var vistas = {}, recebidas = [], desconhecidas = 0;
    lista.slice(3).match(/.{10}/g).forEach(function (parte) {
        var ponto = { latitude: parseInt(parte.slice(0, 4), 36) / 10000, longitude: -parseInt(parte.slice(4, 8), 36) / 10000 };
        var vizinhas = praias.filter(function (praia) { return perto(praia, ponto, 0.0006); });
        // Duas praias podem estar quase no mesmo sítio: decide o nome. Com uma só, o nome pode ter sido corrigido entretanto.
        var certas = vizinhas.filter(function (praia) { return conferencia(praia.dados.NomePraia) === parte.slice(8); });
        var praia = certas[0] || (vizinhas.length === 1 ? vizinhas[0] : null);
        if (!praia) { desconhecidas += 1; return; }
        if (vistas[praia.dados.Id]) { return; }
        vistas[praia.dados.Id] = true;
        recebidas.push({
            NomePraia: praia.dados.NomePraia, Latitude: String(praia.dados.Latitude), Longitude: String(praia.dados.Longitude),
            Rating: praia.dados.Rating, Votos: praia.dados.UserRatingsTotal, Fluvial: praia.dados.Fluvial, BeachScore: praia.dados.BeachScore,
            JaFavorita: favoritas.some(function (favorita) { return favorita.nome === praia.dados.NomePraia && perto(favorita, praia, 0.0005); })
        });
    });
    recebidas.sort(function (a, b) { return a.NomePraia.localeCompare(b.NomePraia, 'pt'); });
    acabar(recebidas.length ? 2 : 3, recebidas, desconhecidas);
}

