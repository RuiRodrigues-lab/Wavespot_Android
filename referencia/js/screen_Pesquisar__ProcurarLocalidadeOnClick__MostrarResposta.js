var id = $parameters.Id;
setTimeout(function () {
    var onde = document.getElementById(id);
    if (onde) { onde.scrollIntoView({ behavior: 'smooth', block: 'center' }); }
}, 100);
