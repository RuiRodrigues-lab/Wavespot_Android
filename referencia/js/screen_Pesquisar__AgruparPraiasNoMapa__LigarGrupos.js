// Os textos seguem a língua da app (os Locales do módulo). Sem tradução, ficam em português.
var LINGUA = { 'en-GB': 'en', 'es-ES': 'es' }[$parameters.Lingua] || 'pt';
var TEXTOS = {
    pt: { praias: ' praias', toque: '. Toque para ver' },
    en: { praias: ' beaches', toque: '. Tap to view' },
    es: { praias: ' playas', toque: '. Toque para ver' }
}[LINGUA];
var DISTANCIA = 44;      // píxeis a partir dos quais dois marcadores deixam de se tapar
var ZOOM_SEM_GRUPOS = 17; // muito perto, cada praia aparece sozinha

var mapa = OutSystems.Maps.MapAPI.MapManager.GetActiveMap();
var leaflet = mapa && mapa.provider;
if (!leaflet || leaflet.waveSpotGrupos) { return; }

var grupos = L.layerGroup().addTo(leaflet);
leaflet.waveSpotGrupos = grupos;
var espera = null;
var fechado = false;

var mostrar = function (marcador, visivel) {
    [marcador.getElement(), marcador._shadow].forEach(function (elemento) {
        if (elemento) { elemento.style.display = visivel ? '' : 'none'; }
    });
};

var abrir = function (marcadores) {
    var limites = L.latLngBounds(marcadores.map(function (marcador) { return marcador.getLatLng(); }));
    var ideal = leaflet.getBoundsZoom(limites, false, L.point(60, 60));
    var zoom = Math.min(Math.max(ideal, leaflet.getZoom() + 1), ZOOM_SEM_GRUPOS);
    leaflet.setView(limites.getCenter(), zoom);
};

var criarCirculo = function (marcadores, onde) {
    var texto = marcadores.length + TEXTOS.praias;
    var circulo = L.marker(onde, {
        title: texto + TEXTOS.toque,
        alt: texto,
        icon: L.divIcon({
            className: '',
            iconSize: [40, 40],
            html: '<div style="box-sizing: border-box; width: 40px; height: 40px; line-height: 34px; border: 3px solid #ffffff; border-radius: 50%; background-color: #0b7285; color: #ffffff; font-size: 14px; font-weight: bold; text-align: center; box-shadow: 0 1px 5px rgba(0,0,0,.45);">' + marcadores.length + '</div>'
        })
    });
    circulo.waveSpotGrupo = true;
    circulo.on('click', function () { abrir(marcadores); });
    grupos.addLayer(circulo);
};

var agrupar = function () {
    espera = null;
    if (fechado) { return; }
    grupos.clearLayers();

    var semGrupos = leaflet.getZoom() >= ZOOM_SEM_GRUPOS;
    var juntos = [];
    mapa.markers.forEach(function (item) {
        var marcador = item.provider;
        // O marcador do centro da pesquisa (cor c92a2a) nunca é agrupado
        if (!marcador || !marcador.getElement || !leaflet.hasLayer(marcador) || (marcador.getElement() && String(marcador.getElement().src).indexOf('c92a2a') >= 0)) { return; }
        var ponto = leaflet.latLngToLayerPoint(marcador.getLatLng());
        var grupo = semGrupos ? null : juntos.find(function (outro) { return outro.ponto.distanceTo(ponto) < DISTANCIA; });
        if (grupo) {
            grupo.marcadores.push(marcador);
        } else {
            juntos.push({ ponto: ponto, onde: marcador.getLatLng(), marcadores: [marcador] });
        }
    });

    juntos.forEach(function (grupo) {
        var sozinho = grupo.marcadores.length === 1;
        grupo.marcadores.forEach(function (marcador) { mostrar(marcador, sozinho); });
        if (!sozinho) { criarCirculo(grupo.marcadores, grupo.onde); }
    });
};

// Os marcadores entram e saem um a um: espera que acabem e agrupa uma só vez
var pedir = function () {
    if (espera) { clearTimeout(espera); }
    espera = setTimeout(agrupar, 100);
};
var mudou = function (evento) {
    if (evento.layer instanceof L.Marker && !evento.layer.waveSpotGrupo) { pedir(); }
};

leaflet.on('zoomend', pedir);
leaflet.on('layeradd', mudou);
leaflet.on('layerremove', mudou);
leaflet.on('unload', function () { fechado = true; });
pedir();
