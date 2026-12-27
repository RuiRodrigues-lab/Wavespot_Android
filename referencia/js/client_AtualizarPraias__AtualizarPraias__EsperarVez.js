// Só uma atualização de cada vez, para nunca guardar praias repetidas.
// Se a anterior ficar presa mais de 90 segundos, avança na mesma.
var tentar = function () {
    var desde = window.waveSpotAAtualizar;
    if (!desde || Date.now() - desde > 90000) {
        window.waveSpotAAtualizar = Date.now();
        $resolve();
    } else {
        setTimeout(tentar, 250);
    }
};
tentar();
