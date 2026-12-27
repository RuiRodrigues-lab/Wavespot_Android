// O componente do mapa enquadra as praias enquanto os marcadores ainda estão a mudar e fica com o zoom errado.
// Aqui espera-se que mudem e parem, e só então se mostram todas.
var api = window.OutSystems && window.OutSystems.Maps && window.OutSystems.Maps.MapAPI;
var mapa = api && api.MapManager.GetActiveMap();
var leaflet = mapa && mapa.provider;
if (!leaflet) { return; }

if (leaflet.waveSpotEspera) { clearInterval(leaflet.waveSpotEspera); }
var lerPosicoes = function () {
    return mapa.markers.map(function (item) { return item.provider ? String(item.provider.getLatLng()) : ''; }).join('|');
};
var inicio = lerPosicoes();
var anterior = inicio;
var voltas = 0;
leaflet.waveSpotEspera = setInterval(function () {
    voltas += 1;
    if (mapa.provider !== leaflet || voltas > 40) { clearInterval(leaflet.waveSpotEspera); return; }
    var agora = lerPosicoes();
    var parou = agora !== inicio && agora === anterior;
    anterior = agora;
    if (!parou) { return; }
    clearInterval(leaflet.waveSpotEspera);
    var limites = L.latLngBounds([]);
    mapa.markers.forEach(function (item) { if (item.provider) { limites.extend(item.provider.getLatLng()); } });
    if (limites.isValid()) { leaflet.fitBounds(limites, { maxZoom: 13, padding: [24, 24] }); }
}, 250);
