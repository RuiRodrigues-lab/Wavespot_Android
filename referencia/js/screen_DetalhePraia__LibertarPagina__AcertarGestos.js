var mapa = OutSystems.Maps.MapAPI.MapManager.GetActiveMap();
var leaflet = mapa && mapa.provider;
if (!leaflet || !leaflet.scrollWheelZoom) { return; }

// A roda do rato desce a página em vez de aproximar o mapa
leaflet.scrollWheelZoom.disable();

// Num ecrã tátil, um dedo desce a página. Com dois, o Leaflet continua a mover e a aproximar o mapa.
if (window.matchMedia('(pointer: coarse)').matches) { leaflet.dragging.disable(); }
