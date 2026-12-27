// Sem mapa no ecrã devolve 0 e vazio, e o mapa volta a enquadrar todas as praias.
$parameters.Zoom = 0;
$parameters.Centro = "";
var api = window.OutSystems && window.OutSystems.Maps && window.OutSystems.Maps.MapAPI;
var mapa = api ? api.MapManager.GetActiveMap() : null;
if (mapa && mapa.provider && mapa.provider.getZoom) {
    var centro = mapa.provider.getCenter();
    $parameters.Zoom = Math.round(mapa.provider.getZoom());
    $parameters.Centro = centro.lat.toFixed(6) + "," + centro.lng.toFixed(6);
}
