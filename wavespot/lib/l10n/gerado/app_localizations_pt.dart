// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String totalPraias(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n praias',
      one: '1 praia',
      zero: 'Nenhuma praia',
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
    return 'Avaliação: $nota';
  }

  @override
  String removerDosFavoritosPraia(String praia) {
    return 'Remover dos favoritos: $praia';
  }

  @override
  String adicionarAosFavoritosPraia(String praia) {
    return 'Adicionar aos favoritos: $praia';
  }

  @override
  String removerVisitaPraia(String praia) {
    return 'Remover a visita a $praia';
  }

  @override
  String aguaClasse(String classe) {
    return 'Água: $classe';
  }

  @override
  String qualidadeDaAguaClasse(String classe) {
    return 'Qualidade da água: $classe';
  }

  @override
  String distanciaKm(String km) {
    return 'Distância: $km km';
  }

  @override
  String distanciaAKm(String local, String km) {
    return 'Distância a $local: $km km';
  }

  @override
  String aKm(String km) {
    return 'a $km km';
  }

  @override
  String hojeDetalhe(String texto) {
    return 'Hoje, $texto';
  }

  @override
  String amanhaDetalhe(String texto) {
    return 'Amanhã, $texto';
  }

  @override
  String tempoAgora(String tempo) {
    return 'Agora: $tempo';
  }

  @override
  String visitadaEm(String data) {
    return 'Visitada em $data';
  }

  @override
  String visitadaEmMinuscula(String data) {
    return 'visitada em $data';
  }

  @override
  String linkCopiadoCom(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n praias',
      one: '1 praia',
    );
    return 'Link copiado, com $_temp0';
  }

  @override
  String praiasAdicionadas(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n praias adicionadas aos favoritos',
      one: '1 praia adicionada aos favoritos',
    );
    return '$_temp0';
  }

  @override
  String recebeuLista(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n praias',
      one: '1 praia',
    );
    return 'Recebeu uma lista com $_temp0';
  }

  @override
  String praiasDoLinkQueJaNaoExistem(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Outras $n praias do link já não existem na lista do WaveSpot.',
      one: 'Outra praia do link já não existe na lista do WaveSpot.',
    );
    return '$_temp0';
  }

  @override
  String adicionarPraiasAosFavoritos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n praias',
      one: '1 praia',
    );
    return 'Adicionar $_temp0 aos favoritos';
  }

  @override
  String praiaFoiRemovida(String praia) {
    return '$praia foi removida';
  }

  @override
  String praiasPertoDe(String local) {
    return 'Praias perto de $local';
  }

  @override
  String ateKm(String km) {
    return 'Até $km km';
  }

  @override
  String get filtroMar => 'mar';

  @override
  String get filtroFluviais => 'fluviais';

  @override
  String get filtroAguaBoaOuExcelente => 'água boa ou excelente';

  @override
  String get filtroAguaExcelente => 'água excelente';

  @override
  String get filtroTranquilas => 'tranquilas';

  @override
  String get distanciasDesdeUltimaLocalizacao =>
      'distâncias desde a sua última localização';

  @override
  String semPraiasAssimNoRaio(String km) {
    return 'Não há praias assim num raio de $km km. Aumente a distância ou tire os outros filtros.';
  }

  @override
  String semPraiasAssimNoRaioDe(String km, String local) {
    return 'Não há praias assim num raio de $km km de $local. Aumente a distância ou tire os outros filtros.';
  }

  @override
  String semPraiasNoRaio(String km) {
    return 'Não foram encontradas praias num raio de $km km. Aumente a distância ou altere os filtros.';
  }

  @override
  String semPraiasNoRaioDe(String km, String local) {
    return 'Não foram encontradas praias num raio de $km km de $local. Aumente a distância ou altere os filtros.';
  }

  @override
  String melhoresPara(String dia) {
    return 'Melhores para $dia';
  }

  @override
  String get criterioSugestoesHoje =>
      'Pelo BeachScore, distância, vento e tempo agora';

  @override
  String get criterioSugestoesOutroDia =>
      'Pelo BeachScore, distância, vento e tempo previsto para esse dia';

  @override
  String diaDaSemana(String d) {
    String _temp0 = intl.Intl.selectLogic(d, {
      '0': 'domingo',
      '1': 'segunda',
      '2': 'terça',
      '3': 'quarta',
      '4': 'quinta',
      '5': 'sexta',
      'other': 'sábado',
    });
    return '$_temp0';
  }

  @override
  String diaDaSemanaCurto(String d) {
    String _temp0 = intl.Intl.selectLogic(d, {
      '0': 'Dom',
      '1': 'Seg',
      '2': 'Ter',
      '3': 'Qua',
      '4': 'Qui',
      '5': 'Sex',
      'other': 'Sáb',
    });
    return '$_temp0';
  }

  @override
  String localidadeNaoEncontrada(String texto) {
    return 'Não encontrámos “$texto” em Portugal. Experimente uma cidade, vila ou aldeia.';
  }

  @override
  String avisosDoIpmaZona(String zona) {
    return 'Avisos do IPMA ($zona)';
  }

  @override
  String get naoFoiPossivelRemoverAPraiaDosFavoritos =>
      'Não foi possível remover a praia dos favoritos';

  @override
  String get naoFoiPossivelPartilharAsFavoritas =>
      'Não foi possível partilhar as favoritas';

  @override
  String get naoFoiPossivelSaberOndeEstaVerifiqueSe =>
      'Não foi possível saber onde está. Verifique se a localização está ligada.';

  @override
  String get visitaRemovida => 'Visita removida';

  @override
  String get linkDaPraiaCopiado => 'Link da praia copiado';

  @override
  String get naoFoiPossivelPartilharAPraia =>
      'Não foi possível partilhar a praia';

  @override
  String get praiaAdicionadaAosFavoritos => 'Praia adicionada aos favoritos';

  @override
  String get praiaRemovidaDosFavoritos => 'Praia removida dos favoritos';

  @override
  String get visitaGuardada => 'Visita guardada';

  @override
  String get escolhaADataDaVisitaNaoPodeSer =>
      'Escolha a data da visita. Não pode ser no futuro.';

  @override
  String get naoFoiPossivelSaberOndeEstaLigueA =>
      'Não foi possível saber onde está. Ligue a localização do telefone e autorize a app a usá-la, ou procure noutra localidade.';

  @override
  String get semLigacaoAInternetLigueSeARede =>
      'Sem ligação à internet. Ligue-se à rede para atualizar as praias.';

  @override
  String get naoFoiPossivelAtualizarAsPraiasOsDados =>
      'Não foi possível atualizar as praias. Os dados guardados foram mantidos.';

  @override
  String get asMinhasPraias => 'As minhas praias';

  @override
  String get detalheDaPraia => 'Detalhe da praia';

  @override
  String get escrevaONomeDeUmaCidadeVilaOu =>
      'Escreva o nome de uma cidade, vila ou aldeia.';

  @override
  String get pesquisarPraias => 'Pesquisar Praias';

  @override
  String get informacao => 'Informação';

  @override
  String get listaDePraiasRecebida => 'Lista de praias recebida';

  @override
  String get irParaAPesquisa => 'Ir para a pesquisa';

  @override
  String get voltar => 'Voltar';

  @override
  String get lingua => 'Língua';

  @override
  String get aindaNaoAdicionouNenhumaPraiaAosFavoritos =>
      'Ainda não adicionou nenhuma praia aos favoritos';

  @override
  String get nesteTelefone => 'Neste telefone';

  @override
  String get praiasGuardadas => 'Praias guardadas';

  @override
  String get ultimaVerificacao => 'Última verificação';

  @override
  String get favoritas => 'Favoritas';

  @override
  String get praiasVisitadas => 'Praias visitadas';

  @override
  String get fontesDosDados => 'Fontes dos dados';

  @override
  String get praiasQualidadeDaAguaEBeachscore =>
      'Praias, qualidade da água e BeachScore';

  @override
  String get avaliacoesEVotos => 'Avaliações e votos';

  @override
  String get tempoOndasMaresELocalidades => 'Tempo, ondas, marés e localidades';

  @override
  String get avisosMeteorologicos => 'Avisos meteorológicos';

  @override
  String get mapa => 'Mapa';

  @override
  String get oOpenMeteoRecebeAsCoordenadasDasPraias =>
      'O Open-Meteo recebe as coordenadas das praias e o nome da localidade que escrever. A sua posição não lhe é enviada.';

  @override
  String get projectoDeGeoanalitica => 'Projecto de Geoanalítica';

  @override
  String get aplicacaoMobileDeApoioAoTurismoBalnearSustentavel =>
      'Aplicação Mobile de Apoio ao Turismo Balnear Sustentável baseada em Sistemas de Informação Geográfica';

  @override
  String get anoLetivo => 'Ano letivo';

  @override
  String get docente => 'Docente';

  @override
  String get discente => 'Discente';

  @override
  String get fechar => 'Fechar';

  @override
  String get procurarPeloNomeDaPraia => 'Procurar pelo nome da praia';

  @override
  String get pesquisar => 'Pesquisar';

  @override
  String get favoritos => 'Favoritos';

  @override
  String get visitadas => 'Visitadas';

  @override
  String get aindaNaoMarcouNenhumaPraiaComoVisitadaAbra =>
      'Ainda não marcou nenhuma praia como visitada. Abra uma praia e toque em “Já visitei esta praia”.';

  @override
  String get anular => 'Anular';

  @override
  String get procurarPraias => 'Procurar praias';

  @override
  String get boaAguaBoaAvaliacaoEPoucosVotosNo =>
      'Boa água, boa avaliação e poucos votos no Google';

  @override
  String get avaliacoesPorConfirmar => 'Avaliações por confirmar';

  @override
  String get reset => 'Reset';

  @override
  String get dadosDoProjeto => 'Dados do projeto';

  @override
  String get limpar => 'Limpar';

  @override
  String get partilharAsFavoritas => 'Partilhar as favoritas';

  @override
  String get mostrarADistanciaACadaPraia => 'Mostrar a distância a cada praia';

  @override
  String get atualizarPraias => 'Atualizar praias';

  @override
  String get paraMoverOMapaUseDoisDedos => 'Para mover o mapa, use dois dedos.';

  @override
  String get aProcurarAPraia => 'A procurar a praia…';

  @override
  String get pertoDeMim => 'Perto de mim';

  @override
  String get noutraLocalidade => 'Noutra localidade';

  @override
  String get filtroPraiaOceano => 'Praia Oceano';

  @override
  String get filtroPraiaFluvial => 'Praia Fluvial';

  @override
  String get aguaExcelente => 'Água Excelente';

  @override
  String get aguaBoa => 'Água Boa';

  @override
  String get maisTranquilas => 'Mais tranquilas';

  @override
  String get localizarPraias => 'Localizar Praias';

  @override
  String get novaPesquisa => 'Nova pesquisa';

  @override
  String get avisosDoIpma => 'Avisos do IPMA';

  @override
  String get jaEstaoTodasNosSeusFavoritos =>
      'Já estão todas nos seus favoritos.';

  @override
  String get navegarAteAPraia => 'Navegar até à praia';

  @override
  String get partilhar => 'Partilhar';

  @override
  String get avaliacaoPorConfirmarEstaPraiaTemOMesmo =>
      'Avaliação por confirmar: esta praia tem o mesmo código do Google que outra distante, e os valores podem ser da outra.';

  @override
  String get qualidadeDaAgua => 'Qualidade da água';

  @override
  String get coordenadas => 'Coordenadas';

  @override
  String get semInternetOFundoDoMapaPodeNao =>
      'Sem internet: o fundo do mapa pode não aparecer.';

  @override
  String get procurar => 'Procurar';

  @override
  String get lista => 'Lista';

  @override
  String get ordenarPor => 'Ordenar por';

  @override
  String get semInternetOFundoDoMapaPodeNao2 =>
      'Sem internet: o fundo do mapa pode não aparecer. As praias continuam marcadas.';

  @override
  String get remover => 'Remover';

  @override
  String get imagemIlustrativaDeUmaPraiaFluvial =>
      'Imagem ilustrativa de uma praia fluvial';

  @override
  String get imagemIlustrativaDeUmaPraiaDeMar =>
      'Imagem ilustrativa de uma praia de mar';

  @override
  String get tempoHoraAHora => 'Tempo hora a hora';

  @override
  String get ondasHoraAHora => 'Ondas hora a hora';

  @override
  String get localidadeOndeProcurarPraias => 'Localidade onde procurar praias';

  @override
  String get tipoDePraia => 'Tipo de praia';

  @override
  String get distanciaMaximaEmKm => 'Distância máxima, em km';

  @override
  String get soPraiasTranquilas => 'Só praias tranquilas';

  @override
  String get agoraNao => 'Agora não';

  @override
  String get praiaTranquila => 'Praia tranquila';

  @override
  String get jaVisitada => 'Já visitada';

  @override
  String get avaliacao => 'Avaliação';

  @override
  String get votosNoGoogle => 'Votos no Google';

  @override
  String get emCadaHoraTemperaturaVentoProbabilidadeDeChuva =>
      'Em cada hora: temperatura, vento, probabilidade de chuva e índice UV.';

  @override
  String get ondasParaSurf => 'Ondas para surf';

  @override
  String get emCadaHoraAlturaDasOndasPeriodoDe =>
      'Em cada hora: altura das ondas, período, de onde vêm e força do vento. Valores ao largo, calculados por um modelo. Junto à praia podem ser diferentes.';

  @override
  String get aMinhaVisita => 'A minha visita';

  @override
  String get praiasPertoDesta => 'Praias perto desta';

  @override
  String get qualDestasLocalidades => 'Qual destas localidades?';

  @override
  String get tirarOsFiltros => 'Tirar os filtros';

  @override
  String get distancia => 'Distância';

  @override
  String get jaEFavorita => 'já é favorita';

  @override
  String get tentarDeNovo => 'Tentar de novo';

  @override
  String get agoraTitulo => 'Agora';

  @override
  String get minimaEMaxima => 'Mínima e máxima';

  @override
  String get vento => 'Vento';

  @override
  String get indiceUvMaximo => 'Índice UV máximo';

  @override
  String get alturaDasOndas => 'Altura das ondas';

  @override
  String get aguaDoMar => 'Água do mar';

  @override
  String get proximaMareCheia => 'Próxima maré cheia';

  @override
  String get proximaMareVazia => 'Próxima maré vazia';

  @override
  String get maresAproximadasCalculadasPorUmModeloNaoServem =>
      'Marés aproximadas, calculadas por um modelo. Não servem para navegação.';

  @override
  String get dadosDoTempoOpenMeteoCom => 'Dados do tempo: Open-Meteo.com';

  @override
  String get aLerOTempo => 'A ler o tempo…';

  @override
  String get melhorHoraParaIr => 'Melhor hora para ir';

  @override
  String get as3HorasComMelhorTemperaturaVentoChuva =>
      'As 3 horas com melhor temperatura, vento, chuva e índice UV';

  @override
  String get proximos7Dias => 'Próximos 7 dias';

  @override
  String get temperaturaVentoEIndiceUvMaximosDeCada =>
      'Temperatura, vento e índice UV máximos de cada dia';

  @override
  String get data => 'Data';

  @override
  String get notaOpcional => 'Nota (opcional)';

  @override
  String get jaVisiteiEstaPraia => 'Já visitei esta praia';

  @override
  String get nenhumaPraiaComEsseNome => 'Nenhuma praia com esse nome.';

  @override
  String get todas => 'Todas';

  @override
  String get mar => 'Mar';

  @override
  String get fluvial => 'Fluvial';

  @override
  String get boaOuMelhor => 'Boa ou melhor';

  @override
  String get classeExcelente => 'Excelente';

  @override
  String get navegar => 'Navegar';

  @override
  String get verDetalhes => 'Ver detalhes';

  @override
  String get nascerDoSol => 'Nascer do sol';

  @override
  String get porDoSol => 'Pôr do sol';

  @override
  String get naoFoiPossivelLerOTempoPrecisaDe =>
      'Não foi possível ler o tempo. Precisa de internet.';

  @override
  String get cancelar => 'Cancelar';

  @override
  String get guardar => 'Guardar';

  @override
  String get removerVisita => 'Remover visita';

  @override
  String get editar => 'Editar';

  @override
  String get hojeTitulo => 'Hoje';

  @override
  String get amanhaTitulo => 'Amanhã';

  @override
  String get naoFoiPossivelVerOTempoPrecisaDe =>
      'Não foi possível ver o tempo. Precisa de internet.';

  @override
  String get aVerOTempoEmCadaPraia => 'A ver o tempo em cada praia…';

  @override
  String get aCarregar => 'A carregar';

  @override
  String get distanciaEmKm => 'Distância em km:';

  @override
  String get naoFoiPossivelGuardarAAlteracaoTenteDe =>
      'Não foi possível guardar a alteração. Tente de novo.';

  @override
  String get aAppSoTemPraiasDePortugalContinental =>
      'A app só tem praias de Portugal continental. Procure noutra localidade.';

  @override
  String get filtrar => 'Filtrar';

  @override
  String get removerDosFavoritos => 'Remover dos favoritos';

  @override
  String get adicionarAosFavoritos => 'Adicionar aos favoritos';

  @override
  String get estaPraiaAindaNaoEstaNesteTelefoneE =>
      'Esta praia ainda não está neste telefone e não foi possível ir buscá-la. Verifique a internet e abra o link de novo.';

  @override
  String get estaPraiaJaNaoEstaNaListaAtualize =>
      'Esta praia já não está na lista. Atualize as praias e pesquise de novo.';

  @override
  String get praiaFluvial => 'Praia fluvial';

  @override
  String get praiaDeMar => 'Praia de mar';

  @override
  String get fonteIpma => 'Fonte: IPMA';

  @override
  String get classeBoa => 'Boa';

  @override
  String get classeAceitavel => 'Aceitável';

  @override
  String get classeMa => 'Má';

  @override
  String get classeNaoIdentificada => 'Não identificada';

  @override
  String get classeSemDados => 'sem dados';

  @override
  String get tempoHoje => 'Tempo hoje';

  @override
  String get tempoEMarHoje => 'Tempo e mar hoje';

  @override
  String get fraco => 'fraco';

  @override
  String get moderado => 'moderado';

  @override
  String get forte => 'forte';

  @override
  String get estacionamentoBarAguaFria => 'Estacionamento, bar, água fria…';

  @override
  String get removerEstaVisitaEANota => 'Remover esta visita e a nota?';

  @override
  String get avaliacaoPorConfirmar => 'Avaliação por confirmar';

  @override
  String get porConfirmar => 'por confirmar';

  @override
  String get estaPraiaJaNaoEstaNaListaAtualize2 =>
      'Esta praia já não está na lista. Atualize as praias em Informação.';

  @override
  String get aLerAListaDePraiasQueRecebeu =>
      'A ler a lista de praias que recebeu…';

  @override
  String get naoFoiPossivelLerAListaQueRecebeu =>
      'Não foi possível ler a lista que recebeu';

  @override
  String get oLinkEstaIncompletoPecaAQuemO =>
      'O link está incompleto. Peça a quem o enviou que o partilhe outra vez.';

  @override
  String get aindaNao => 'ainda não';

  @override
  String get praiasAtualizadas => 'Praias atualizadas';

  @override
  String get asPraiasJaEstavamEmDia => 'As praias já estavam em dia';

  @override
  String get cidadeVilaOuAldeia => 'Cidade, vila ou aldeia';

  @override
  String get acores => 'Açores';

  @override
  String get hoje => 'hoje';

  @override
  String get amanha => 'amanhã';

  @override
  String get agora => 'agora';

  @override
  String get aSuaPosicao => 'A sua posição';

  @override
  String get naoFoiPossivelProcurarALocalidadeVerifiqueA =>
      'Não foi possível procurar a localidade. Verifique a internet e tente de novo.';

  @override
  String ceu(String estado) {
    String _temp0 = intl.Intl.selectLogic(estado, {
      'limpo': 'céu limpo',
      'poucoNublado': 'céu pouco nublado',
      'parcialmenteNublado': 'parcialmente nublado',
      'encoberto': 'céu encoberto',
      'nevoeiro': 'nevoeiro',
      'chuvisco': 'chuvisco',
      'chuva': 'chuva',
      'neve': 'neve',
      'aguaceiros': 'aguaceiros',
      'other': 'trovoada',
    });
    return '$_temp0';
  }

  @override
  String nivelUv(String nivel) {
    String _temp0 = intl.Intl.selectLogic(nivel, {
      'baixo': 'baixo',
      'moderado': 'moderado',
      'elevado': 'elevado',
      'muitoElevado': 'muito elevado',
      'other': 'extremo',
    });
    return '$_temp0';
  }

  @override
  String horaCurta(String h) {
    return '${h}h';
  }

  @override
  String agoraAteAs(String fim) {
    return 'agora até às ${fim}h';
  }

  @override
  String entreHoras(String inicio, String fim) {
    return 'das ${inicio}h às ${fim}h';
  }

  @override
  String contraDaPraia(String contra) {
    String _temp0 = intl.Intl.selectLogic(contra, {
      'trovoada': 'trovoada',
      'chuva': 'chuva provável',
      'vento': 'vento forte',
      'fresco': 'tempo fresco',
      'other': 'muito calor',
    });
    return '$_temp0';
  }

  @override
  String juntarUltimo(String antes, String ultimo) {
    return '$antes e $ultimo';
  }

  @override
  String mesmoAssimConteCom(String contras) {
    return 'Mesmo assim, conte com $contras.';
  }

  @override
  String get protejaSeDoSol =>
      'O índice UV é muito elevado: proteja-se do sol.';

  @override
  String resumoDoPeriodo(String media, String vento, String chuva, String uv) {
    return '$media °C · vento até $vento km/h · chuva $chuva % · UV até $uv';
  }

  @override
  String descricaoDaHora(
    String hora,
    String temperatura,
    String vento,
    String chuva,
    String uv,
  ) {
    return '$hora: $temperatura °C, vento $vento km/h, chuva $chuva %, UV $uv';
  }

  @override
  String percentagem(String n) {
    return '$n %';
  }

  @override
  String rumoPorExtenso(String rumo) {
    String _temp0 = intl.Intl.selectLogic(rumo, {
      'norte': 'de norte',
      'nordeste': 'de nordeste',
      'este': 'de este',
      'sudeste': 'de sudeste',
      'sul': 'de sul',
      'sudoeste': 'de sudoeste',
      'oeste': 'de oeste',
      'other': 'de noroeste',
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
    return 'cerca de $valor';
  }

  @override
  String entreValores(String menor, String maior) {
    return '$menor a $maior';
  }

  @override
  String ondasDe(String altura, String rumo) {
    return 'Ondas de $altura, $rumo';
  }

  @override
  String periodoDasOndas(String periodo, String vento) {
    return 'Período de $periodo · $vento';
  }

  @override
  String get ventoSempreFraco => 'vento sempre fraco';

  @override
  String get semHorasDeVentoFraco => 'sem horas de vento fraco';

  @override
  String ventoFracoEntre(String horas) {
    return 'vento fraco $horas';
  }

  @override
  String ventoComForca(String forca) {
    String _temp0 = intl.Intl.selectLogic(forca, {
      'fraco': 'Vento fraco',
      'moderado': 'Vento moderado',
      'other': 'Vento forte',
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
    return '$hora: ondas de $altura, período de $periodo segundos, $rumo. $vento';
  }

  @override
  String mareQuando(String dia, String h, String m) {
    return '$dia, cerca das $h:$m';
  }

  @override
  String ventoDe(String valor) {
    return 'Vento $valor';
  }

  @override
  String maximaDe(String temperatura) {
    return 'Máxima de $temperatura';
  }

  @override
  String tempoEVento(String tempo, String vento) {
    return '$tempo · vento $vento km/h';
  }

  @override
  String tempoEVentoAte(String tempo, String vento) {
    return '$tempo · vento até $vento km/h';
  }

  @override
  String avisoTitulo(String nivel, String tipo) {
    String _temp0 = intl.Intl.selectLogic(nivel, {
      'amarelo': 'amarelo',
      'laranja': 'laranja',
      'other': 'vermelho',
    });
    return 'Aviso $_temp0: $tipo';
  }

  @override
  String tipoDeAviso(String tipo) {
    String _temp0 = intl.Intl.selectLogic(tipo, {
      'agitacaoMaritima': 'agitação marítima',
      'precipitacao': 'precipitação',
      'nevoeiro': 'nevoeiro',
      'tempoQuente': 'tempo quente',
      'tempoFrio': 'tempo frio',
      'neve': 'neve',
      'trovoada': 'trovoada',
      'other': 'vento',
    });
    return '$_temp0';
  }

  @override
  String avisoDiaComData(String d, String data) {
    String _temp0 = intl.Intl.selectLogic(d, {
      '0': 'domingo',
      '1': 'segunda',
      '2': 'terça',
      '3': 'quarta',
      '4': 'quinta',
      '5': 'sexta',
      'other': 'sábado',
    });
    return '$_temp0, $data';
  }

  @override
  String avisoEmVigor(String dia, String h, String m) {
    return 'Em vigor até $dia, às $h:$m';
  }

  @override
  String avisoNoMesmoDia(String dia, String inicio, String fim) {
    return '$dia, das $inicio às $fim';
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
    return 'De $dia, às $h:$m, até $outroDia, às $h2:$m2';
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
      'guarda': 'distrito da Guarda',
      'leiria': 'distrito de Leiria',
      'lisboa': 'distrito de Lisboa',
      'portalegre': 'distrito de Portalegre',
      'porto': 'distrito do Porto',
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
    return '$texto';
  }

  @override
  String resumoDosAvisos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n avisos',
      one: '1 aviso',
      zero: 'Nenhum',
    );
    return '$_temp0';
  }

  @override
  String get avisosNaoVistos => 'Não foi possível ver';

  @override
  String get enderecoDosAvisos => 'https://www.ipma.pt/pt/otempo/prev-sam/';

  @override
  String conviteVerPraia(String praia) {
    return 'Vê esta praia: $praia';
  }

  @override
  String partilhaUmaFavorita(String praia) {
    return 'A minha praia favorita: $praia';
  }

  @override
  String partilhaVariasFavoritas(int n) {
    return 'As minhas $n praias favoritas';
  }

  @override
  String grupoDePraias(int n) {
    return '$n praias. Toque para ver';
  }

  @override
  String get legendaPraia => 'Praia';

  @override
  String get legendaVariasPraias => 'Várias praias juntas';

  @override
  String get regiaoDistritoDe => 'Distrito de';

  @override
  String get classeDestaEpoca => 'Identificada apenas nesta época balnear';

  @override
  String get confirmarReset =>
      'Isto apaga do telefone a sua última posição e repõe a lista de praias que vem com a app. As favoritas e as visitadas ficam guardadas. Deseja continuar?';

  @override
  String get resetFeito =>
      'Lista de praias reposta e última posição apagada. As favoritas e as visitadas continuam guardadas.';

  @override
  String get linkInvalido => 'Não foi possível abrir este link.';

  @override
  String get naoFoiPossivelAbrirOutraApp =>
      'Não foi possível abrir a outra aplicação.';

  @override
  String get naoFoiPossivelLerAsPraias =>
      'Não foi possível ler a lista de praias.';

  @override
  String get aproximarOMapa => 'Aproximar o mapa';

  @override
  String get afastarOMapa => 'Afastar o mapa';

  @override
  String distanciaAoLocal(String local) {
    return 'Distância a $local';
  }
}
