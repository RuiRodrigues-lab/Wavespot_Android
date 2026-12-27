// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String totalPraias(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n beaches',
      one: '1 beach',
      zero: 'No beaches',
    );
    return '$_temp0';
  }

  @override
  String totalVotos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n votes',
      one: '1 vote',
    );
    return '$_temp0';
  }

  @override
  String avaliacaoValor(String nota) {
    return 'Rating: $nota';
  }

  @override
  String removerDosFavoritosPraia(String praia) {
    return 'Remove from favourites: $praia';
  }

  @override
  String adicionarAosFavoritosPraia(String praia) {
    return 'Add to favourites: $praia';
  }

  @override
  String removerVisitaPraia(String praia) {
    return 'Remove the visit to $praia';
  }

  @override
  String aguaClasse(String classe) {
    return 'Water: $classe';
  }

  @override
  String qualidadeDaAguaClasse(String classe) {
    return 'Water quality: $classe';
  }

  @override
  String distanciaKm(String km) {
    return 'Distance: $km km';
  }

  @override
  String distanciaAKm(String local, String km) {
    return 'Distance to $local: $km km';
  }

  @override
  String aKm(String km) {
    return '$km km away';
  }

  @override
  String hojeDetalhe(String texto) {
    return 'Today, $texto';
  }

  @override
  String amanhaDetalhe(String texto) {
    return 'Tomorrow, $texto';
  }

  @override
  String tempoAgora(String tempo) {
    return 'Now: $tempo';
  }

  @override
  String visitadaEm(String data) {
    return 'Visited on $data';
  }

  @override
  String visitadaEmMinuscula(String data) {
    return 'visited on $data';
  }

  @override
  String linkCopiadoCom(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n beaches',
      one: '1 beach',
    );
    return 'Link copied, with $_temp0';
  }

  @override
  String praiasAdicionadas(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n beaches added to favourites',
      one: '1 beach added to favourites',
    );
    return '$_temp0';
  }

  @override
  String recebeuLista(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n beaches',
      one: '1 beach',
    );
    return 'You received a list with $_temp0';
  }

  @override
  String praiasDoLinkQueJaNaoExistem(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Another $n beaches in the link are no longer on the WaveSpot list.',
      one: 'Another beach in the link is no longer on the WaveSpot list.',
    );
    return '$_temp0';
  }

  @override
  String adicionarPraiasAosFavoritos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n beaches',
      one: '1 beach',
    );
    return 'Add $_temp0 to favourites';
  }

  @override
  String praiaFoiRemovida(String praia) {
    return '$praia was removed';
  }

  @override
  String praiasPertoDe(String local) {
    return 'Beaches near $local';
  }

  @override
  String ateKm(String km) {
    return 'Up to $km km';
  }

  @override
  String get filtroMar => 'ocean';

  @override
  String get filtroFluviais => 'river';

  @override
  String get filtroAguaBoaOuExcelente => 'good or excellent water';

  @override
  String get filtroAguaExcelente => 'excellent water';

  @override
  String get filtroTranquilas => 'quiet';

  @override
  String get distanciasDesdeUltimaLocalizacao =>
      'distances from your last location';

  @override
  String semPraiasAssimNoRaio(String km) {
    return 'There are no beaches like this within $km km. Increase the distance or remove the other filters.';
  }

  @override
  String semPraiasAssimNoRaioDe(String km, String local) {
    return 'There are no beaches like this within $km km of $local. Increase the distance or remove the other filters.';
  }

  @override
  String semPraiasNoRaio(String km) {
    return 'No beaches were found within $km km. Increase the distance or change the filters.';
  }

  @override
  String semPraiasNoRaioDe(String km, String local) {
    return 'No beaches were found within $km km of $local. Increase the distance or change the filters.';
  }

  @override
  String melhoresPara(String dia) {
    return 'Best for $dia';
  }

  @override
  String get criterioSugestoesHoje =>
      'By BeachScore, distance, wind and weather right now';

  @override
  String get criterioSugestoesOutroDia =>
      'By BeachScore, distance, wind and weather forecast for that day';

  @override
  String diaDaSemana(String d) {
    String _temp0 = intl.Intl.selectLogic(d, {
      '0': 'Sunday',
      '1': 'Monday',
      '2': 'Tuesday',
      '3': 'Wednesday',
      '4': 'Thursday',
      '5': 'Friday',
      'other': 'Saturday',
    });
    return '$_temp0';
  }

  @override
  String diaDaSemanaCurto(String d) {
    String _temp0 = intl.Intl.selectLogic(d, {
      '0': 'Sun',
      '1': 'Mon',
      '2': 'Tue',
      '3': 'Wed',
      '4': 'Thu',
      '5': 'Fri',
      'other': 'Sat',
    });
    return '$_temp0';
  }

  @override
  String localidadeNaoEncontrada(String texto) {
    return 'We could not find “$texto” in Portugal. Try a city, town or village.';
  }

  @override
  String avisosDoIpmaZona(String zona) {
    return 'IPMA warnings ($zona)';
  }

  @override
  String get naoFoiPossivelRemoverAPraiaDosFavoritos =>
      'The beach could not be removed from favourites';

  @override
  String get naoFoiPossivelPartilharAsFavoritas =>
      'Your favourites could not be shared';

  @override
  String get naoFoiPossivelSaberOndeEstaVerifiqueSe =>
      'Your location could not be found. Check that location is turned on.';

  @override
  String get visitaRemovida => 'Visit removed';

  @override
  String get linkDaPraiaCopiado => 'Beach link copied';

  @override
  String get naoFoiPossivelPartilharAPraia => 'The beach could not be shared';

  @override
  String get praiaAdicionadaAosFavoritos => 'Beach added to favourites';

  @override
  String get praiaRemovidaDosFavoritos => 'Beach removed from favourites';

  @override
  String get visitaGuardada => 'Visit saved';

  @override
  String get escolhaADataDaVisitaNaoPodeSer =>
      'Choose the date of your visit. It cannot be in the future.';

  @override
  String get naoFoiPossivelSaberOndeEstaLigueA =>
      'Your location could not be found. Turn on location on your phone and allow the app to use it, or search somewhere else.';

  @override
  String get semLigacaoAInternetLigueSeARede =>
      'No internet connection. Connect to update the beaches.';

  @override
  String get naoFoiPossivelAtualizarAsPraiasOsDados =>
      'The beaches could not be updated. The saved data was kept.';

  @override
  String get asMinhasPraias => 'My beaches';

  @override
  String get detalheDaPraia => 'Beach details';

  @override
  String get escrevaONomeDeUmaCidadeVilaOu =>
      'Type the name of a city, town or village.';

  @override
  String get pesquisarPraias => 'Search beaches';

  @override
  String get informacao => 'Information';

  @override
  String get listaDePraiasRecebida => 'List of beaches received';

  @override
  String get irParaAPesquisa => 'Go to search';

  @override
  String get voltar => 'Back';

  @override
  String get lingua => 'Language';

  @override
  String get aindaNaoAdicionouNenhumaPraiaAosFavoritos =>
      'You have not added any beaches to your favourites yet';

  @override
  String get nesteTelefone => 'On this phone';

  @override
  String get praiasGuardadas => 'Saved beaches';

  @override
  String get ultimaVerificacao => 'Last checked';

  @override
  String get favoritas => 'Favourites';

  @override
  String get praiasVisitadas => 'Visited beaches';

  @override
  String get fontesDosDados => 'Data sources';

  @override
  String get praiasQualidadeDaAguaEBeachscore =>
      'Beaches, water quality and BeachScore';

  @override
  String get avaliacoesEVotos => 'Ratings and votes';

  @override
  String get tempoOndasMaresELocalidades => 'Weather, waves, tides and places';

  @override
  String get avisosMeteorologicos => 'Weather warnings';

  @override
  String get mapa => 'Map';

  @override
  String get oOpenMeteoRecebeAsCoordenadasDasPraias =>
      'Open-Meteo receives the coordinates of the beaches and the name of the place you type. Your location is not sent to it.';

  @override
  String get projectoDeGeoanalitica => 'Geoanalytics Project';

  @override
  String get aplicacaoMobileDeApoioAoTurismoBalnearSustentavel =>
      'Mobile App to Support Sustainable Beach Tourism, based on Geographic Information Systems';

  @override
  String get anoLetivo => 'Academic year';

  @override
  String get docente => 'Lecturer';

  @override
  String get discente => 'Students';

  @override
  String get fechar => 'Close';

  @override
  String get procurarPeloNomeDaPraia => 'Search by beach name';

  @override
  String get pesquisar => 'Search';

  @override
  String get favoritos => 'Favourites';

  @override
  String get visitadas => 'Visited';

  @override
  String get aindaNaoMarcouNenhumaPraiaComoVisitadaAbra =>
      'You have not marked any beaches as visited yet. Open a beach and tap “I have been to this beach”.';

  @override
  String get anular => 'Undo';

  @override
  String get procurarPraias => 'Find beaches';

  @override
  String get boaAguaBoaAvaliacaoEPoucosVotosNo =>
      'Good water, good rating and few Google votes';

  @override
  String get avaliacoesPorConfirmar => 'Ratings to be confirmed';

  @override
  String get reset => 'Reset';

  @override
  String get dadosDoProjeto => 'Project data';

  @override
  String get limpar => 'Clear';

  @override
  String get partilharAsFavoritas => 'Share favourites';

  @override
  String get mostrarADistanciaACadaPraia => 'Show the distance to each beach';

  @override
  String get atualizarPraias => 'Update beaches';

  @override
  String get paraMoverOMapaUseDoisDedos => 'Use two fingers to move the map.';

  @override
  String get aProcurarAPraia => 'Looking for the beach…';

  @override
  String get pertoDeMim => 'Near me';

  @override
  String get noutraLocalidade => 'Somewhere else';

  @override
  String get filtroPraiaOceano => 'Ocean beach';

  @override
  String get filtroPraiaFluvial => 'River beach';

  @override
  String get aguaExcelente => 'Excellent water';

  @override
  String get aguaBoa => 'Good water';

  @override
  String get maisTranquilas => 'Quieter beaches';

  @override
  String get localizarPraias => 'Find beaches';

  @override
  String get novaPesquisa => 'New search';

  @override
  String get avisosDoIpma => 'IPMA warnings';

  @override
  String get jaEstaoTodasNosSeusFavoritos =>
      'They are all in your favourites already.';

  @override
  String get navegarAteAPraia => 'Get directions';

  @override
  String get partilhar => 'Share';

  @override
  String get avaliacaoPorConfirmarEstaPraiaTemOMesmo =>
      'Rating to be confirmed: this beach has the same Google code as another one far away, so the values may belong to the other beach.';

  @override
  String get qualidadeDaAgua => 'Water quality';

  @override
  String get coordenadas => 'Coordinates';

  @override
  String get semInternetOFundoDoMapaPodeNao =>
      'No internet: the map background may not appear.';

  @override
  String get procurar => 'Search';

  @override
  String get lista => 'List';

  @override
  String get ordenarPor => 'Sort by';

  @override
  String get semInternetOFundoDoMapaPodeNao2 =>
      'No internet: the map background may not appear. The beaches are still marked.';

  @override
  String get remover => 'Remove';

  @override
  String get imagemIlustrativaDeUmaPraiaFluvial =>
      'Illustrative image of a river beach';

  @override
  String get imagemIlustrativaDeUmaPraiaDeMar =>
      'Illustrative image of an ocean beach';

  @override
  String get tempoHoraAHora => 'Hourly weather';

  @override
  String get ondasHoraAHora => 'Hourly waves';

  @override
  String get localidadeOndeProcurarPraias =>
      'Place where you want to find beaches';

  @override
  String get tipoDePraia => 'Type of beach';

  @override
  String get distanciaMaximaEmKm => 'Maximum distance, in km';

  @override
  String get soPraiasTranquilas => 'Quiet beaches only';

  @override
  String get agoraNao => 'Not now';

  @override
  String get praiaTranquila => 'Quiet beach';

  @override
  String get jaVisitada => 'Already visited';

  @override
  String get avaliacao => 'Rating';

  @override
  String get votosNoGoogle => 'Google votes';

  @override
  String get emCadaHoraTemperaturaVentoProbabilidadeDeChuva =>
      'For each hour: temperature, wind, chance of rain and UV index.';

  @override
  String get ondasParaSurf => 'Waves for surfing';

  @override
  String get emCadaHoraAlturaDasOndasPeriodoDe =>
      'For each hour: wave height, period, where they come from and wind strength. Offshore values, calculated by a model. They may be different near the beach.';

  @override
  String get aMinhaVisita => 'My visit';

  @override
  String get praiasPertoDesta => 'Beaches near this one';

  @override
  String get qualDestasLocalidades => 'Which of these places?';

  @override
  String get tirarOsFiltros => 'Remove the filters';

  @override
  String get distancia => 'Distance';

  @override
  String get jaEFavorita => 'already a favourite';

  @override
  String get tentarDeNovo => 'Try again';

  @override
  String get agoraTitulo => 'Now';

  @override
  String get minimaEMaxima => 'Low and high';

  @override
  String get vento => 'Wind';

  @override
  String get indiceUvMaximo => 'Maximum UV index';

  @override
  String get alturaDasOndas => 'Wave height';

  @override
  String get aguaDoMar => 'Sea water';

  @override
  String get proximaMareCheia => 'Next high tide';

  @override
  String get proximaMareVazia => 'Next low tide';

  @override
  String get maresAproximadasCalculadasPorUmModeloNaoServem =>
      'Approximate tides, calculated by a model. Not suitable for navigation.';

  @override
  String get dadosDoTempoOpenMeteoCom => 'Weather data: Open-Meteo.com';

  @override
  String get aLerOTempo => 'Loading the weather…';

  @override
  String get melhorHoraParaIr => 'Best time to go';

  @override
  String get as3HorasComMelhorTemperaturaVentoChuva =>
      'The 3 hours with the best temperature, wind, rain and UV index';

  @override
  String get proximos7Dias => 'Next 7 days';

  @override
  String get temperaturaVentoEIndiceUvMaximosDeCada =>
      'Maximum temperature, wind and UV index for each day';

  @override
  String get data => 'Date';

  @override
  String get notaOpcional => 'Note (optional)';

  @override
  String get jaVisiteiEstaPraia => 'I have been to this beach';

  @override
  String get nenhumaPraiaComEsseNome => 'No beaches with that name.';

  @override
  String get todas => 'All';

  @override
  String get mar => 'Ocean';

  @override
  String get fluvial => 'River';

  @override
  String get boaOuMelhor => 'Good or better';

  @override
  String get classeExcelente => 'Excellent';

  @override
  String get navegar => 'Directions';

  @override
  String get verDetalhes => 'View details';

  @override
  String get nascerDoSol => 'Sunrise';

  @override
  String get porDoSol => 'Sunset';

  @override
  String get naoFoiPossivelLerOTempoPrecisaDe =>
      'The weather could not be loaded. You need an internet connection.';

  @override
  String get cancelar => 'Cancel';

  @override
  String get guardar => 'Save';

  @override
  String get removerVisita => 'Remove visit';

  @override
  String get editar => 'Edit';

  @override
  String get hojeTitulo => 'Today';

  @override
  String get amanhaTitulo => 'Tomorrow';

  @override
  String get naoFoiPossivelVerOTempoPrecisaDe =>
      'The weather could not be checked. You need an internet connection.';

  @override
  String get aVerOTempoEmCadaPraia => 'Checking the weather at each beach…';

  @override
  String get aCarregar => 'Loading';

  @override
  String get distanciaEmKm => 'Distance in km:';

  @override
  String get naoFoiPossivelGuardarAAlteracaoTenteDe =>
      'The change could not be saved. Please try again.';

  @override
  String get aAppSoTemPraiasDePortugalContinental =>
      'The app only has beaches in mainland Portugal. Search somewhere else.';

  @override
  String get filtrar => 'Filter';

  @override
  String get removerDosFavoritos => 'Remove from favourites';

  @override
  String get adicionarAosFavoritos => 'Add to favourites';

  @override
  String get estaPraiaAindaNaoEstaNesteTelefoneE =>
      'This beach is not on this phone yet and could not be downloaded. Check your internet connection and open the link again.';

  @override
  String get estaPraiaJaNaoEstaNaListaAtualize =>
      'This beach is no longer on the list. Update the beaches and search again.';

  @override
  String get praiaFluvial => 'River beach';

  @override
  String get praiaDeMar => 'Ocean beach';

  @override
  String get fonteIpma => 'Source: IPMA';

  @override
  String get classeBoa => 'Good';

  @override
  String get classeAceitavel => 'Sufficient';

  @override
  String get classeMa => 'Poor';

  @override
  String get classeNaoIdentificada => 'Not classified';

  @override
  String get classeSemDados => 'no data';

  @override
  String get tempoHoje => 'Weather today';

  @override
  String get tempoEMarHoje => 'Weather and sea today';

  @override
  String get fraco => 'light';

  @override
  String get moderado => 'moderate';

  @override
  String get forte => 'strong';

  @override
  String get estacionamentoBarAguaFria => 'Parking, bar, cold water…';

  @override
  String get removerEstaVisitaEANota => 'Remove this visit and its note?';

  @override
  String get avaliacaoPorConfirmar => 'Rating to be confirmed';

  @override
  String get porConfirmar => 'to be confirmed';

  @override
  String get estaPraiaJaNaoEstaNaListaAtualize2 =>
      'This beach is no longer on the list. Update the beaches in Information.';

  @override
  String get aLerAListaDePraiasQueRecebeu =>
      'Loading the list of beaches you received…';

  @override
  String get naoFoiPossivelLerAListaQueRecebeu =>
      'The list you received could not be read';

  @override
  String get oLinkEstaIncompletoPecaAQuemO =>
      'The link is incomplete. Ask the person who sent it to share it again.';

  @override
  String get aindaNao => 'not yet';

  @override
  String get praiasAtualizadas => 'Beaches updated';

  @override
  String get asPraiasJaEstavamEmDia => 'The beaches were already up to date';

  @override
  String get cidadeVilaOuAldeia => 'City, town or village';

  @override
  String get acores => 'Azores';

  @override
  String get hoje => 'today';

  @override
  String get amanha => 'tomorrow';

  @override
  String get agora => 'right now';

  @override
  String get aSuaPosicao => 'Your location';

  @override
  String get naoFoiPossivelProcurarALocalidadeVerifiqueA =>
      'The place could not be searched for. Check your internet connection and try again.';

  @override
  String ceu(String estado) {
    String _temp0 = intl.Intl.selectLogic(estado, {
      'limpo': 'clear sky',
      'poucoNublado': 'mostly clear',
      'parcialmenteNublado': 'partly cloudy',
      'encoberto': 'overcast',
      'nevoeiro': 'fog',
      'chuvisco': 'drizzle',
      'chuva': 'rain',
      'neve': 'snow',
      'aguaceiros': 'showers',
      'other': 'thunderstorms',
    });
    return '$_temp0';
  }

  @override
  String nivelUv(String nivel) {
    String _temp0 = intl.Intl.selectLogic(nivel, {
      'baixo': 'low',
      'moderado': 'moderate',
      'elevado': 'high',
      'muitoElevado': 'very high',
      'other': 'extreme',
    });
    return '$_temp0';
  }

  @override
  String horaCurta(String h) {
    return '$h:00';
  }

  @override
  String agoraAteAs(String fim) {
    return 'now until $fim:00';
  }

  @override
  String entreHoras(String inicio, String fim) {
    return '$inicio:00 to $fim:00';
  }

  @override
  String contraDaPraia(String contra) {
    String _temp0 = intl.Intl.selectLogic(contra, {
      'trovoada': 'thunderstorms',
      'chuva': 'likely rain',
      'vento': 'strong wind',
      'fresco': 'cool weather',
      'other': 'intense heat',
    });
    return '$_temp0';
  }

  @override
  String juntarUltimo(String antes, String ultimo) {
    return '$antes and $ultimo';
  }

  @override
  String mesmoAssimConteCom(String contras) {
    return 'Even so, expect $contras.';
  }

  @override
  String get protejaSeDoSol =>
      'The UV index is very high: protect yourself from the sun.';

  @override
  String resumoDoPeriodo(String media, String vento, String chuva, String uv) {
    return '$media °C · wind up to $vento km/h · rain $chuva% · UV up to $uv';
  }

  @override
  String descricaoDaHora(
    String hora,
    String temperatura,
    String vento,
    String chuva,
    String uv,
  ) {
    return '$hora: $temperatura °C, wind $vento km/h, rain $chuva%, UV $uv';
  }

  @override
  String percentagem(String n) {
    return '$n%';
  }

  @override
  String rumoPorExtenso(String rumo) {
    String _temp0 = intl.Intl.selectLogic(rumo, {
      'norte': 'from the north',
      'nordeste': 'from the north-east',
      'este': 'from the east',
      'sudeste': 'from the south-east',
      'sul': 'from the south',
      'sudoeste': 'from the south-west',
      'oeste': 'from the west',
      'other': 'from the north-west',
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
      'sudoeste': 'SW',
      'oeste': 'W',
      'other': 'NW',
    });
    return '$_temp0';
  }

  @override
  String cercaDeValor(String valor) {
    return 'about $valor';
  }

  @override
  String entreValores(String menor, String maior) {
    return '$menor to $maior';
  }

  @override
  String ondasDe(String altura, String rumo) {
    return 'Waves of $altura, $rumo';
  }

  @override
  String periodoDasOndas(String periodo, String vento) {
    return 'Period of $periodo · $vento';
  }

  @override
  String get ventoSempreFraco => 'light wind all day';

  @override
  String get semHorasDeVentoFraco => 'no hours of light wind';

  @override
  String ventoFracoEntre(String horas) {
    return 'light wind $horas';
  }

  @override
  String ventoComForca(String forca) {
    String _temp0 = intl.Intl.selectLogic(forca, {
      'fraco': 'Light wind',
      'moderado': 'Moderate wind',
      'other': 'Strong wind',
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
    return '$hora: waves of $altura, period of $periodo seconds, $rumo. $vento';
  }

  @override
  String mareQuando(String dia, String h, String m) {
    return '$dia, around $h:$m';
  }

  @override
  String ventoDe(String valor) {
    return 'Wind $valor';
  }

  @override
  String maximaDe(String temperatura) {
    return 'High of $temperatura';
  }

  @override
  String tempoEVento(String tempo, String vento) {
    return '$tempo · wind $vento km/h';
  }

  @override
  String tempoEVentoAte(String tempo, String vento) {
    return '$tempo · wind up to $vento km/h';
  }

  @override
  String avisoTitulo(String nivel, String tipo) {
    String _temp0 = intl.Intl.selectLogic(nivel, {
      'amarelo': 'Yellow',
      'laranja': 'Orange',
      'other': 'Red',
    });
    return '$_temp0 warning: $tipo';
  }

  @override
  String tipoDeAviso(String tipo) {
    String _temp0 = intl.Intl.selectLogic(tipo, {
      'agitacaoMaritima': 'rough sea',
      'precipitacao': 'rain',
      'nevoeiro': 'fog',
      'tempoQuente': 'hot weather',
      'tempoFrio': 'cold weather',
      'neve': 'snow',
      'trovoada': 'thunderstorms',
      'other': 'wind',
    });
    return '$_temp0';
  }

  @override
  String avisoDiaComData(String d, String data) {
    String _temp0 = intl.Intl.selectLogic(d, {
      '0': 'Sunday',
      '1': 'Monday',
      '2': 'Tuesday',
      '3': 'Wednesday',
      '4': 'Thursday',
      '5': 'Friday',
      'other': 'Saturday',
    });
    return '$_temp0 $data';
  }

  @override
  String avisoEmVigor(String dia, String h, String m) {
    return 'In force until $dia at $h:$m';
  }

  @override
  String avisoNoMesmoDia(String dia, String inicio, String fim) {
    return '$dia, $inicio to $fim';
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
    return 'From $dia at $h:$m until $outroDia at $h2:$m2';
  }

  @override
  String distrito(String nome) {
    String _temp0 = intl.Intl.selectLogic(nome, {
      'aveiro': 'Aveiro district',
      'braganca': 'Bragança district',
      'beja': 'Beja district',
      'braga': 'Braga district',
      'casteloBranco': 'Castelo Branco district',
      'coimbra': 'Coimbra district',
      'evora': 'Évora district',
      'faro': 'Faro district',
      'guarda': 'Guarda district',
      'leiria': 'Leiria district',
      'lisboa': 'Lisbon district',
      'portalegre': 'Portalegre district',
      'porto': 'Porto district',
      'setubal': 'Setúbal district',
      'santarem': 'Santarém district',
      'vianaDoCastelo': 'Viana do Castelo district',
      'viseu': 'Viseu district',
      'other': 'Vila Real district',
    });
    return '$_temp0';
  }

  @override
  String textoDoIpma(String texto) {
    return 'IPMA text, in Portuguese: $texto';
  }

  @override
  String resumoDosAvisos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n warnings',
      one: '1 warning',
      zero: 'None',
    );
    return '$_temp0';
  }

  @override
  String get avisosNaoVistos => 'Could not be checked';

  @override
  String get enderecoDosAvisos => 'https://www.ipma.pt/en/otempo/prev-sam/';

  @override
  String conviteVerPraia(String praia) {
    return 'Take a look at this beach: $praia';
  }

  @override
  String partilhaUmaFavorita(String praia) {
    return 'My favourite beach: $praia';
  }

  @override
  String partilhaVariasFavoritas(int n) {
    return 'My $n favourite beaches';
  }

  @override
  String grupoDePraias(int n) {
    return '$n beaches. Tap to view';
  }

  @override
  String get legendaPraia => 'Beach';

  @override
  String get legendaVariasPraias => 'Several beaches together';

  @override
  String get regiaoDistritoDe => 'District of';

  @override
  String get classeDestaEpoca => 'Classified only for this bathing season';

  @override
  String get confirmarReset =>
      'This deletes your last location from the phone and restores the list of beaches that comes with the app. Your favourites and visited beaches are kept. Do you want to continue?';

  @override
  String get resetFeito =>
      'List of beaches restored and last location deleted. Your favourites and visited beaches are still saved.';

  @override
  String get linkInvalido => 'This link could not be opened.';

  @override
  String get naoFoiPossivelAbrirOutraApp =>
      'The other app could not be opened.';

  @override
  String get naoFoiPossivelLerAsPraias =>
      'The list of beaches could not be read.';

  @override
  String get aproximarOMapa => 'Zoom in';

  @override
  String get afastarOMapa => 'Zoom out';

  @override
  String distanciaAoLocal(String local) {
    return 'Distance to $local';
  }
}
