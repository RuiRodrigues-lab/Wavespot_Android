setTimeout(function () {
    var lista = document.querySelector('.lista-horas');
    var boa = lista && lista.querySelector('.hora-boa');
    if (boa) { lista.scrollLeft += boa.getBoundingClientRect().left - lista.getBoundingClientRect().left - 8; }
}, 100);
