// A avaliação é só de uma das praias e não se sabe de qual, por isso nenhuma a mostra.
// Até 2 km conta como a mesma praia, registada mais de uma vez.
var KM = 2;
var grupos = Object.create(null);
JSON.parse($parameters.Praias || '[]').forEach(function (linha) {
    var praia = linha.ListaPraias || linha;
    if (!praia.PlaceId) { return; }
    (grupos[praia.PlaceId] = grupos[praia.PlaceId] || []).push(praia);
});

var longe = function (a, b) {
    var norte = (Number(a.Latitude) - Number(b.Latitude)) * 111.32;
    var este = (Number(a.Longitude) - Number(b.Longitude)) * 87;
    return Math.sqrt(norte * norte + este * este) > KM;
};
var codigos = Object.keys(grupos).filter(function (codigo) {
    return grupos[codigo].some(function (a, i) {
        return grupos[codigo].slice(i + 1).some(function (b) { return longe(a, b); });
    });
});

// Um só | quer dizer que já se viu e não há nenhum
$parameters.Codigos = codigos.length ? '|' + codigos.join('|') + '|' : '|';
