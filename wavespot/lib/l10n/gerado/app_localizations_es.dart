// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String totalPraias(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n playas',
      one: '1 playa',
      zero: 'Ninguna playa',
    );
    return '$_temp0';
  }

  @override
  String totalVotos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n votos',
      one: '1 voto',
    );
    return '$_temp0';
  }

  @override
  String avaliacaoValor(String nota) {
    return 'Valoración: $nota';
  }

  @override
  String removerDosFavoritosPraia(String praia) {
    return 'Quitar de favoritos: $praia';
  }

  @override
  String adicionarAosFavoritosPraia(String praia) {
    return 'Añadir a favoritos: $praia';
  }

  @override
  String removerVisitaPraia(String praia) {
    return 'Eliminar la visita a $praia';
  }

  @override
  String aguaClasse(String classe) {
    return 'Agua: $classe';
  }

  @override
  String qualidadeDaAguaClasse(String classe) {
    return 'Calidad del agua: $classe';
  }

  @override
  String distanciaKm(String km) {
    return 'Distancia: $km km';
  }

  @override
  String distanciaAKm(String local, String km) {
    return 'Distancia a $local: $km km';
  }

  @override
  String aKm(String km) {
    return 'a $km km';
  }

  @override
  String hojeDetalhe(String texto) {
    return 'Hoy, $texto';
  }

  @override
  String amanhaDetalhe(String texto) {
    return 'Mañana, $texto';
  }

  @override
  String tempoAgora(String tempo) {
    return 'Ahora: $tempo';
  }

  @override
  String visitadaEm(String data) {
    return 'Visitada el $data';
  }

  @override
  String visitadaEmMinuscula(String data) {
    return 'visitada el $data';
  }

  @override
  String linkCopiadoCom(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n playas',
      one: '1 playa',
    );
    return 'Enlace copiado, con $_temp0';
  }

  @override
  String praiasAdicionadas(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n playas añadidas a favoritos',
      one: '1 playa añadida a favoritos',
    );
    return '$_temp0';
  }

  @override
  String recebeuLista(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n playas',
      one: '1 playa',
    );
    return 'Ha recibido una lista con $_temp0';
  }

  @override
  String praiasDoLinkQueJaNaoExistem(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Otras $n playas del enlace ya no están en la lista de WaveSpot.',
      one: 'Otra playa del enlace ya no está en la lista de WaveSpot.',
    );
    return '$_temp0';
  }

  @override
  String adicionarPraiasAosFavoritos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n playas',
      one: '1 playa',
    );
    return 'Añadir $_temp0 a favoritos';
  }

  @override
  String praiaFoiRemovida(String praia) {
    return '$praia se ha quitado';
  }

  @override
  String praiasPertoDe(String local) {
    return 'Playas cerca de $local';
  }

  @override
  String ateKm(String km) {
    return 'Hasta $km km';
  }

  @override
  String get filtroMar => 'mar';

  @override
  String get filtroFluviais => 'fluviales';

  @override
  String get filtroAguaBoaOuExcelente => 'agua buena o excelente';

  @override
  String get filtroAguaExcelente => 'agua excelente';

  @override
  String get filtroTranquilas => 'tranquilas';

  @override
  String get distanciasDesdeUltimaLocalizacao =>
      'distancias desde su última ubicación';

  @override
  String semPraiasAssimNoRaio(String km) {
    return 'No hay playas así en un radio de $km km. Aumente la distancia o quite los demás filtros.';
  }

  @override
  String semPraiasAssimNoRaioDe(String km, String local) {
    return 'No hay playas así en un radio de $km km de $local. Aumente la distancia o quite los demás filtros.';
  }

  @override
  String semPraiasNoRaio(String km) {
    return 'No se han encontrado playas en un radio de $km km. Aumente la distancia o cambie los filtros.';
  }

  @override
  String semPraiasNoRaioDe(String km, String local) {
    return 'No se han encontrado playas en un radio de $km km de $local. Aumente la distancia o cambie los filtros.';
  }

  @override
  String melhoresPara(String dia) {
    return 'Las mejores para $dia';
  }

  @override
  String get criterioSugestoesHoje =>
      'Por BeachScore, distancia, viento y tiempo de ahora';

  @override
  String get criterioSugestoesOutroDia =>
      'Por BeachScore, distancia, viento y tiempo previstos para ese día';

  @override
  String diaDaSemana(String d) {
    String _temp0 = intl.Intl.selectLogic(d, {
      '0': 'el domingo',
      '1': 'el lunes',
      '2': 'el martes',
      '3': 'el miércoles',
      '4': 'el jueves',
      '5': 'el viernes',
      'other': 'el sábado',
    });
    return '$_temp0';
  }

  @override
  String diaDaSemanaCurto(String d) {
    String _temp0 = intl.Intl.selectLogic(d, {
      '0': 'Dom',
      '1': 'Lun',
      '2': 'Mar',
      '3': 'Mié',
      '4': 'Jue',
      '5': 'Vie',
      'other': 'Sáb',
    });
    return '$_temp0';
  }

  @override
  String localidadeNaoEncontrada(String texto) {
    return 'No hemos encontrado “$texto” en Portugal. Pruebe con una ciudad, un pueblo o una aldea.';
  }

  @override
  String avisosDoIpmaZona(String zona) {
    return 'Avisos del IPMA ($zona)';
  }

  @override
  String get naoFoiPossivelRemoverAPraiaDosFavoritos =>
      'No se ha podido quitar la playa de favoritos';

  @override
  String get naoFoiPossivelPartilharAsFavoritas =>
      'No se han podido compartir las favoritas';

  @override
  String get naoFoiPossivelSaberOndeEstaVerifiqueSe =>
      'No se ha podido saber dónde está. Compruebe que la ubicación esté activada.';

  @override
  String get visitaRemovida => 'Visita eliminada';

  @override
  String get linkDaPraiaCopiado => 'Enlace de la playa copiado';

  @override
  String get naoFoiPossivelPartilharAPraia =>
      'No se ha podido compartir la playa';

  @override
  String get praiaAdicionadaAosFavoritos => 'Playa añadida a favoritos';

  @override
  String get praiaRemovidaDosFavoritos => 'Playa quitada de favoritos';

  @override
  String get visitaGuardada => 'Visita guardada';

  @override
  String get escolhaADataDaVisitaNaoPodeSer =>
      'Elija la fecha de la visita. No puede ser futura.';

  @override
  String get naoFoiPossivelSaberOndeEstaLigueA =>
      'No se ha podido saber dónde está. Active la ubicación del teléfono y autorice a la aplicación a usarla, o busque en otra localidad.';

  @override
  String get semLigacaoAInternetLigueSeARede =>
      'Sin conexión a internet. Conéctese a la red para actualizar las playas.';

  @override
  String get naoFoiPossivelAtualizarAsPraiasOsDados =>
      'No se han podido actualizar las playas. Se han conservado los datos guardados.';

  @override
  String get asMinhasPraias => 'Mis playas';

  @override
  String get detalheDaPraia => 'Detalle de la playa';

  @override
  String get escrevaONomeDeUmaCidadeVilaOu =>
      'Escriba el nombre de una ciudad, un pueblo o una aldea.';

  @override
  String get pesquisarPraias => 'Buscar playas';

  @override
  String get informacao => 'Información';

  @override
  String get listaDePraiasRecebida => 'Lista de playas recibida';

  @override
  String get irParaAPesquisa => 'Ir a la búsqueda';

  @override
  String get voltar => 'Volver';

  @override
  String get lingua => 'Idioma';

  @override
  String get aindaNaoAdicionouNenhumaPraiaAosFavoritos =>
      'Todavía no ha añadido ninguna playa a favoritos';

  @override
  String get nesteTelefone => 'En este teléfono';

  @override
  String get praiasGuardadas => 'Playas guardadas';

  @override
  String get ultimaVerificacao => 'Última comprobación';

  @override
  String get favoritas => 'Favoritas';

  @override
  String get praiasVisitadas => 'Playas visitadas';

  @override
  String get fontesDosDados => 'Fuentes de los datos';

  @override
  String get praiasQualidadeDaAguaEBeachscore =>
      'Playas, calidad del agua y BeachScore';

  @override
  String get avaliacoesEVotos => 'Valoraciones y votos';

  @override
  String get tempoOndasMaresELocalidades =>
      'Tiempo, olas, mareas y localidades';

  @override
  String get avisosMeteorologicos => 'Avisos meteorológicos';

  @override
  String get mapa => 'Mapa';

  @override
  String get oOpenMeteoRecebeAsCoordenadasDasPraias =>
      'Open-Meteo recibe las coordenadas de las playas y el nombre de la localidad que escriba. Su ubicación no se le envía.';

  @override
  String get projectoDeGeoanalitica => 'Proyecto de Geoanalítica';

  @override
  String get aplicacaoMobileDeApoioAoTurismoBalnearSustentavel =>
      'Aplicación Móvil de Apoyo al Turismo de Playa Sostenible basada en Sistemas de Información Geográfica';

  @override
  String get anoLetivo => 'Año académico';

  @override
  String get docente => 'Docente';

  @override
  String get discente => 'Estudiantes';

  @override
  String get fechar => 'Cerrar';

  @override
  String get procurarPeloNomeDaPraia => 'Buscar por el nombre de la playa';

  @override
  String get pesquisar => 'Buscar';

  @override
  String get favoritos => 'Favoritos';

  @override
  String get visitadas => 'Visitadas';

  @override
  String get aindaNaoMarcouNenhumaPraiaComoVisitadaAbra =>
      'Todavía no ha marcado ninguna playa como visitada. Abra una playa y toque “Ya he visitado esta playa”.';

  @override
  String get anular => 'Deshacer';

  @override
  String get procurarPraias => 'Buscar playas';

  @override
  String get boaAguaBoaAvaliacaoEPoucosVotosNo =>
      'Buena agua, buena valoración y pocos votos en Google';

  @override
  String get avaliacoesPorConfirmar => 'Valoraciones por confirmar';

  @override
  String get reset => 'Restablecer';

  @override
  String get dadosDoProjeto => 'Datos del proyecto';

  @override
  String get limpar => 'Borrar';

  @override
  String get partilharAsFavoritas => 'Compartir las favoritas';

  @override
  String get mostrarADistanciaACadaPraia => 'Mostrar la distancia a cada playa';

  @override
  String get atualizarPraias => 'Actualizar playas';

  @override
  String get paraMoverOMapaUseDoisDedos => 'Para mover el mapa, use dos dedos.';

  @override
  String get aProcurarAPraia => 'Buscando la playa…';

  @override
  String get pertoDeMim => 'Cerca de mí';

  @override
  String get noutraLocalidade => 'En otra localidad';

  @override
  String get filtroPraiaOceano => 'Playa de mar';

  @override
  String get filtroPraiaFluvial => 'Playa fluvial';

  @override
  String get aguaExcelente => 'Agua excelente';

  @override
  String get aguaBoa => 'Agua buena';

  @override
  String get maisTranquilas => 'Más tranquilas';

  @override
  String get localizarPraias => 'Localizar playas';

  @override
  String get novaPesquisa => 'Nueva búsqueda';

  @override
  String get avisosDoIpma => 'Avisos del IPMA';

  @override
  String get jaEstaoTodasNosSeusFavoritos => 'Ya están todas en sus favoritos.';

  @override
  String get navegarAteAPraia => 'Cómo llegar';

  @override
  String get partilhar => 'Compartir';

  @override
  String get avaliacaoPorConfirmarEstaPraiaTemOMesmo =>
      'Valoración por confirmar: esta playa tiene el mismo código de Google que otra lejana, y los valores pueden ser de la otra.';

  @override
  String get qualidadeDaAgua => 'Calidad del agua';

  @override
  String get coordenadas => 'Coordenadas';

  @override
  String get semInternetOFundoDoMapaPodeNao =>
      'Sin internet: es posible que no aparezca el fondo del mapa.';

  @override
  String get procurar => 'Buscar';

  @override
  String get lista => 'Lista';

  @override
  String get ordenarPor => 'Ordenar por';

  @override
  String get semInternetOFundoDoMapaPodeNao2 =>
      'Sin internet: es posible que no aparezca el fondo del mapa. Las playas siguen marcadas.';

  @override
  String get remover => 'Eliminar';

  @override
  String get imagemIlustrativaDeUmaPraiaFluvial =>
      'Imagen ilustrativa de una playa fluvial';

  @override
  String get imagemIlustrativaDeUmaPraiaDeMar =>
      'Imagen ilustrativa de una playa de mar';

  @override
  String get tempoHoraAHora => 'El tiempo hora a hora';

  @override
  String get ondasHoraAHora => 'Olas hora a hora';

  @override
  String get localidadeOndeProcurarPraias => 'Localidad donde buscar playas';

  @override
  String get tipoDePraia => 'Tipo de playa';

  @override
  String get distanciaMaximaEmKm => 'Distancia máxima, en km';

  @override
  String get soPraiasTranquilas => 'Solo playas tranquilas';

  @override
  String get agoraNao => 'Ahora no';

  @override
  String get praiaTranquila => 'Playa tranquila';

  @override
  String get jaVisitada => 'Ya visitada';

  @override
  String get avaliacao => 'Valoración';

  @override
  String get votosNoGoogle => 'Votos en Google';

  @override
  String get emCadaHoraTemperaturaVentoProbabilidadeDeChuva =>
      'En cada hora: temperatura, viento, probabilidad de lluvia e índice UV.';

  @override
  String get ondasParaSurf => 'Olas para surf';

  @override
  String get emCadaHoraAlturaDasOndasPeriodoDe =>
      'En cada hora: altura de las olas, período, de dónde vienen y fuerza del viento. Valores mar adentro, calculados por un modelo. Cerca de la playa pueden ser diferentes.';

  @override
  String get aMinhaVisita => 'Mi visita';

  @override
  String get praiasPertoDesta => 'Playas cerca de esta';

  @override
  String get qualDestasLocalidades => '¿Cuál de estas localidades?';

  @override
  String get tirarOsFiltros => 'Quitar los filtros';

  @override
  String get distancia => 'Distancia';

  @override
  String get jaEFavorita => 'ya es favorita';

  @override
  String get tentarDeNovo => 'Intentar de nuevo';

  @override
  String get agoraTitulo => 'Ahora';

  @override
  String get minimaEMaxima => 'Mínima y máxima';

  @override
  String get vento => 'Viento';

  @override
  String get indiceUvMaximo => 'Índice UV máximo';

  @override
  String get alturaDasOndas => 'Altura de las olas';

  @override
  String get aguaDoMar => 'Agua del mar';

  @override
  String get proximaMareCheia => 'Próxima pleamar';

  @override
  String get proximaMareVazia => 'Próxima bajamar';

  @override
  String get maresAproximadasCalculadasPorUmModeloNaoServem =>
      'Mareas aproximadas, calculadas por un modelo. No sirven para la navegación.';

  @override
  String get dadosDoTempoOpenMeteoCom => 'Datos del tiempo: Open-Meteo.com';

  @override
  String get aLerOTempo => 'Leyendo el tiempo…';

  @override
  String get melhorHoraParaIr => 'Mejor hora para ir';

  @override
  String get as3HorasComMelhorTemperaturaVentoChuva =>
      'Las 3 horas con mejor temperatura, viento, lluvia e índice UV';

  @override
  String get proximos7Dias => 'Próximos 7 días';

  @override
  String get temperaturaVentoEIndiceUvMaximosDeCada =>
      'Temperatura, viento e índice UV máximos de cada día';

  @override
  String get data => 'Fecha';

  @override
  String get notaOpcional => 'Nota (opcional)';

  @override
  String get jaVisiteiEstaPraia => 'Ya he visitado esta playa';

  @override
  String get nenhumaPraiaComEsseNome => 'Ninguna playa con ese nombre.';

  @override
  String get todas => 'Todas';

  @override
  String get mar => 'Mar';

  @override
  String get fluvial => 'Fluvial';

  @override
  String get boaOuMelhor => 'Buena o mejor';

  @override
  String get classeExcelente => 'Excelente';

  @override
  String get navegar => 'Cómo llegar';

  @override
  String get verDetalhes => 'Ver detalles';

  @override
  String get nascerDoSol => 'Salida del sol';

  @override
  String get porDoSol => 'Puesta del sol';

  @override
  String get naoFoiPossivelLerOTempoPrecisaDe =>
      'No se ha podido leer el tiempo. Necesita conexión a internet.';

  @override
  String get cancelar => 'Cancelar';

  @override
  String get guardar => 'Guardar';

  @override
  String get removerVisita => 'Eliminar visita';

  @override
  String get editar => 'Editar';

  @override
  String get hojeTitulo => 'Hoy';

  @override
  String get amanhaTitulo => 'Mañana';

  @override
  String get naoFoiPossivelVerOTempoPrecisaDe =>
      'No se ha podido consultar el tiempo. Necesita conexión a internet.';

  @override
  String get aVerOTempoEmCadaPraia => 'Consultando el tiempo en cada playa…';

  @override
  String get aCarregar => 'Cargando';

  @override
  String get distanciaEmKm => 'Distancia en km:';

  @override
  String get naoFoiPossivelGuardarAAlteracaoTenteDe =>
      'No se ha podido guardar el cambio. Inténtelo de nuevo.';

  @override
  String get aAppSoTemPraiasDePortugalContinental =>
      'La aplicación solo tiene playas de Portugal continental. Busque en otra localidad.';

  @override
  String get filtrar => 'Filtrar';

  @override
  String get removerDosFavoritos => 'Quitar de favoritos';

  @override
  String get adicionarAosFavoritos => 'Añadir a favoritos';

  @override
  String get estaPraiaAindaNaoEstaNesteTelefoneE =>
      'Esta playa todavía no está en este teléfono y no se ha podido descargar. Compruebe la conexión a internet y abra el enlace de nuevo.';

  @override
  String get estaPraiaJaNaoEstaNaListaAtualize =>
      'Esta playa ya no está en la lista. Actualice las playas y busque de nuevo.';

  @override
  String get praiaFluvial => 'Playa fluvial';

  @override
  String get praiaDeMar => 'Playa de mar';

  @override
  String get fonteIpma => 'Fuente: IPMA';

  @override
  String get classeBoa => 'Buena';

  @override
  String get classeAceitavel => 'Suficiente';

  @override
  String get classeMa => 'Insuficiente';

  @override
  String get classeNaoIdentificada => 'Sin clasificar';

  @override
  String get classeSemDados => 'sin datos';

  @override
  String get tempoHoje => 'El tiempo hoy';

  @override
  String get tempoEMarHoje => 'El tiempo y el mar hoy';

  @override
  String get fraco => 'flojo';

  @override
  String get moderado => 'moderado';

  @override
  String get forte => 'fuerte';

  @override
  String get estacionamentoBarAguaFria => 'Aparcamiento, bar, agua fría…';

  @override
  String get removerEstaVisitaEANota => '¿Eliminar esta visita y la nota?';

  @override
  String get avaliacaoPorConfirmar => 'Valoración por confirmar';

  @override
  String get porConfirmar => 'por confirmar';

  @override
  String get estaPraiaJaNaoEstaNaListaAtualize2 =>
      'Esta playa ya no está en la lista. Actualice las playas en Información.';

  @override
  String get aLerAListaDePraiasQueRecebeu =>
      'Leyendo la lista de playas que ha recibido…';

  @override
  String get naoFoiPossivelLerAListaQueRecebeu =>
      'No se ha podido leer la lista que ha recibido';

  @override
  String get oLinkEstaIncompletoPecaAQuemO =>
      'El enlace está incompleto. Pida a quien se lo envió que lo comparta de nuevo.';

  @override
  String get aindaNao => 'todavía no';

  @override
  String get praiasAtualizadas => 'Playas actualizadas';

  @override
  String get asPraiasJaEstavamEmDia => 'Las playas ya estaban al día';

  @override
  String get cidadeVilaOuAldeia => 'Ciudad, pueblo o aldea';

  @override
  String get acores => 'Azores';

  @override
  String get hoje => 'hoy';

  @override
  String get amanha => 'mañana';

  @override
  String get agora => 'de ahora';

  @override
  String get aSuaPosicao => 'Su ubicación';

  @override
  String get naoFoiPossivelProcurarALocalidadeVerifiqueA =>
      'No se ha podido buscar la localidad. Compruebe la conexión a internet e inténtelo de nuevo.';

  @override
  String ceu(String estado) {
    String _temp0 = intl.Intl.selectLogic(estado, {
      'limpo': 'cielo despejado',
      'poucoNublado': 'poco nuboso',
      'parcialmenteNublado': 'parcialmente nublado',
      'encoberto': 'cielo cubierto',
      'nevoeiro': 'niebla',
      'chuvisco': 'llovizna',
      'chuva': 'lluvia',
      'neve': 'nieve',
      'aguaceiros': 'chubascos',
      'other': 'tormenta',
    });
    return '$_temp0';
  }

  @override
  String nivelUv(String nivel) {
    String _temp0 = intl.Intl.selectLogic(nivel, {
      'baixo': 'bajo',
      'moderado': 'moderado',
      'elevado': 'alto',
      'muitoElevado': 'muy alto',
      'other': 'extremo',
    });
    return '$_temp0';
  }

  @override
  String horaCurta(String h) {
    return '$h h';
  }

  @override
  String agoraAteAs(String fim) {
    return 'ahora hasta las $fim h';
  }

  @override
  String entreHoras(String inicio, String fim) {
    return 'de $inicio a $fim h';
  }

  @override
  String contraDaPraia(String contra) {
    String _temp0 = intl.Intl.selectLogic(contra, {
      'trovoada': 'tormenta',
      'chuva': 'lluvia probable',
      'vento': 'viento fuerte',
      'fresco': 'tiempo fresco',
      'other': 'mucho calor',
    });
    return '$_temp0';
  }

  @override
  String juntarUltimo(String antes, String ultimo) {
    return '$antes y $ultimo';
  }

  @override
  String mesmoAssimConteCom(String contras) {
    return 'Aun así, cuente con $contras.';
  }

  @override
  String get protejaSeDoSol => 'El índice UV es muy alto: protéjase del sol.';

  @override
  String resumoDoPeriodo(String media, String vento, String chuva, String uv) {
    return '$media °C · viento hasta $vento km/h · lluvia $chuva % · UV hasta $uv';
  }

  @override
  String descricaoDaHora(
    String hora,
    String temperatura,
    String vento,
    String chuva,
    String uv,
  ) {
    return '$hora: $temperatura °C, viento $vento km/h, lluvia $chuva %, UV $uv';
  }

  @override
  String percentagem(String n) {
    return '$n %';
  }

  @override
  String rumoPorExtenso(String rumo) {
    String _temp0 = intl.Intl.selectLogic(rumo, {
      'norte': 'del norte',
      'nordeste': 'del noreste',
      'este': 'del este',
      'sudeste': 'del sureste',
      'sul': 'del sur',
      'sudoeste': 'del suroeste',
      'oeste': 'del oeste',
      'other': 'del noroeste',
    });
    return '$_temp0';
  }

  @override
  String rumoSigla(String rumo) {
    String _temp0 = intl.Intl.selectLogic(rumo, {
      'norte': 'N',
      'nordeste': 'NE',
      'este': 'E',
      'sudeste': 'SE',
      'sul': 'S',
      'sudoeste': 'SO',
      'oeste': 'O',
      'other': 'NO',
    });
    return '$_temp0';
  }

  @override
  String cercaDeValor(String valor) {
    return 'unos $valor';
  }

  @override
  String entreValores(String menor, String maior) {
    return '$menor a $maior';
  }

  @override
  String ondasDe(String altura, String rumo) {
    return 'Olas de $altura, $rumo';
  }

  @override
  String periodoDasOndas(String periodo, String vento) {
    return 'Período de $periodo · $vento';
  }

  @override
  String get ventoSempreFraco => 'viento siempre flojo';

  @override
  String get semHorasDeVentoFraco => 'sin horas de viento flojo';

  @override
  String ventoFracoEntre(String horas) {
    return 'viento flojo $horas';
  }

  @override
  String ventoComForca(String forca) {
    String _temp0 = intl.Intl.selectLogic(forca, {
      'fraco': 'Viento flojo',
      'moderado': 'Viento moderado',
      'other': 'Viento fuerte',
    });
    return '$_temp0';
  }

  @override
  String descricaoDaOnda(
    String hora,
    String altura,
    String periodo,
    String rumo,
    String vento,
  ) {
    return '$hora: olas de $altura, período de $periodo segundos, $rumo. $vento';
  }

  @override
  String mareQuando(String dia, String h, String m) {
    String _temp0 = intl.Intl.selectLogic(h, {'01': 'la', 'other': 'las'});
    return '$dia, sobre $_temp0 $h:$m';
  }

  @override
  String ventoDe(String valor) {
    return 'Viento $valor';
  }

  @override
  String maximaDe(String temperatura) {
    return 'Máxima de $temperatura';
  }

  @override
  String tempoEVento(String tempo, String vento) {
    return '$tempo · viento $vento km/h';
  }

  @override
  String tempoEVentoAte(String tempo, String vento) {
    return '$tempo · viento hasta $vento km/h';
  }

  @override
  String avisoTitulo(String nivel, String tipo) {
    String _temp0 = intl.Intl.selectLogic(nivel, {
      'amarelo': 'amarillo',
      'laranja': 'naranja',
      'other': 'rojo',
    });
    return 'Aviso $_temp0: $tipo';
  }

  @override
  String tipoDeAviso(String tipo) {
    String _temp0 = intl.Intl.selectLogic(tipo, {
      'agitacaoMaritima': 'oleaje',
      'precipitacao': 'lluvia',
      'nevoeiro': 'niebla',
      'tempoQuente': 'tiempo caluroso',
      'tempoFrio': 'tiempo frío',
      'neve': 'nieve',
      'trovoada': 'tormentas',
      'other': 'viento',
    });
    return '$_temp0';
  }

  @override
  String avisoDiaComData(String d, String data) {
    String _temp0 = intl.Intl.selectLogic(d, {
      '0': 'el domingo',
      '1': 'el lunes',
      '2': 'el martes',
      '3': 'el miércoles',
      '4': 'el jueves',
      '5': 'el viernes',
      'other': 'el sábado',
    });
    return '$_temp0 $data';
  }

  @override
  String avisoEmVigor(String dia, String h, String m) {
    String _temp0 = intl.Intl.selectLogic(h, {'01': 'a la', 'other': 'a las'});
    return 'En vigor hasta $dia $_temp0 $h:$m';
  }

  @override
  String avisoNoMesmoDia(String dia, String inicio, String fim) {
    return '$dia, de $inicio a $fim';
  }

  @override
  String avisoEntreDias(
    String dia,
    String h,
    String m,
    String outroDia,
    String h2,
    String m2,
  ) {
    String _temp0 = intl.Intl.selectLogic(h, {'01': 'a la', 'other': 'a las'});
    String _temp1 = intl.Intl.selectLogic(h2, {'01': 'a la', 'other': 'a las'});
    return 'Desde $dia $_temp0 $h:$m hasta $outroDia $_temp1 $h2:$m2';
  }

  @override
  String distrito(String nome) {
    String _temp0 = intl.Intl.selectLogic(nome, {
      'aveiro': 'distrito de Aveiro',
      'braganca': 'distrito de Bragança',
      'beja': 'distrito de Beja',
      'braga': 'distrito de Braga',
      'casteloBranco': 'distrito de Castelo Branco',
      'coimbra': 'distrito de Coimbra',
      'evora': 'distrito de Évora',
      'faro': 'distrito de Faro',
      'guarda': 'distrito de Guarda',
      'leiria': 'distrito de Leiria',
      'lisboa': 'distrito de Lisboa',
      'portalegre': 'distrito de Portalegre',
      'porto': 'distrito de Oporto',
      'setubal': 'distrito de Setúbal',
      'santarem': 'distrito de Santarém',
      'vianaDoCastelo': 'distrito de Viana do Castelo',
      'viseu': 'distrito de Viseu',
      'other': 'distrito de Vila Real',
    });
    return '$_temp0';
  }

  @override
  String textoDoIpma(String texto) {
    return 'Texto del IPMA, en portugués: $texto';
  }

  @override
  String resumoDosAvisos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n avisos',
      one: '1 aviso',
      zero: 'Ninguno',
    );
    return '$_temp0';
  }

  @override
  String get avisosNaoVistos => 'No se han podido consultar';

  @override
  String get enderecoDosAvisos => 'https://www.ipma.pt/pt/otempo/prev-sam/';

  @override
  String conviteVerPraia(String praia) {
    return 'Mira esta playa: $praia';
  }

  @override
  String partilhaUmaFavorita(String praia) {
    return 'Mi playa favorita: $praia';
  }

  @override
  String partilhaVariasFavoritas(int n) {
    return 'Mis $n playas favoritas';
  }

  @override
  String grupoDePraias(int n) {
    return '$n playas. Toque para ver';
  }

  @override
  String get legendaPraia => 'Playa';

  @override
  String get legendaVariasPraias => 'Varias playas juntas';

  @override
  String get regiaoDistritoDe => 'Distrito de';

  @override
  String get classeDestaEpoca => 'Clasificada solo para esta temporada de baño';

  @override
  String get confirmarReset =>
      'Esto borra del teléfono su última ubicación y restaura la lista de playas incluida en la aplicación. Las favoritas y las visitadas se conservan. ¿Desea continuar?';

  @override
  String get resetFeito =>
      'Lista de playas restaurada y última ubicación borrada. Las favoritas y las visitadas siguen guardadas.';

  @override
  String get linkInvalido => 'No se ha podido abrir este enlace.';

  @override
  String get naoFoiPossivelAbrirOutraApp =>
      'No se ha podido abrir la otra aplicación.';

  @override
  String get naoFoiPossivelLerAsPraias =>
      'No se ha podido leer la lista de playas.';

  @override
  String get aproximarOMapa => 'Acercar el mapa';

  @override
  String get afastarOMapa => 'Alejar el mapa';

  @override
  String distanciaAoLocal(String local) {
    return 'Distancia a $local';
  }
}
