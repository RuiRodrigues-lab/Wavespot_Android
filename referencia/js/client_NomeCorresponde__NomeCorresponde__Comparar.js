var limpar = function (t) {
    return t.normalize('NFD').replace(/[̀-ͯ]/g, '').toLowerCase();
};
var nome = limpar($parameters.Nome);
$parameters.Corresponde = limpar($parameters.Texto).split(/\s+/).every(function (palavra) {
    return nome.indexOf(palavra) >= 0;
});
