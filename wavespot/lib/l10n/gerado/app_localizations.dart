import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gerado/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// No description provided for @totalPraias.
  ///
  /// In pt, this message translates to:
  /// **'{n, plural, =0{Nenhuma praia} =1{1 praia} other{{n} praias}}'**
  String totalPraias(int n);

  /// No description provided for @totalVotos.
  ///
  /// In pt, this message translates to:
  /// **'{n, plural, =1{1 voto} other{{n} votos}}'**
  String totalVotos(int n);

  /// No description provided for @avaliacaoValor.
  ///
  /// In pt, this message translates to:
  /// **'Avaliação: {nota}'**
  String avaliacaoValor(String nota);

  /// No description provided for @removerDosFavoritosPraia.
  ///
  /// In pt, this message translates to:
  /// **'Remover dos favoritos: {praia}'**
  String removerDosFavoritosPraia(String praia);

  /// No description provided for @adicionarAosFavoritosPraia.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar aos favoritos: {praia}'**
  String adicionarAosFavoritosPraia(String praia);

  /// No description provided for @removerVisitaPraia.
  ///
  /// In pt, this message translates to:
  /// **'Remover a visita a {praia}'**
  String removerVisitaPraia(String praia);

  /// No description provided for @aguaClasse.
  ///
  /// In pt, this message translates to:
  /// **'Água: {classe}'**
  String aguaClasse(String classe);

  /// No description provided for @qualidadeDaAguaClasse.
  ///
  /// In pt, this message translates to:
  /// **'Qualidade da água: {classe}'**
  String qualidadeDaAguaClasse(String classe);

  /// No description provided for @distanciaKm.
  ///
  /// In pt, this message translates to:
  /// **'Distância: {km} km'**
  String distanciaKm(String km);

  /// No description provided for @distanciaAKm.
  ///
  /// In pt, this message translates to:
  /// **'Distância a {local}: {km} km'**
  String distanciaAKm(String local, String km);

  /// No description provided for @aKm.
  ///
  /// In pt, this message translates to:
  /// **'a {km} km'**
  String aKm(String km);

  /// No description provided for @hojeDetalhe.
  ///
  /// In pt, this message translates to:
  /// **'Hoje, {texto}'**
  String hojeDetalhe(String texto);

  /// No description provided for @amanhaDetalhe.
  ///
  /// In pt, this message translates to:
  /// **'Amanhã, {texto}'**
  String amanhaDetalhe(String texto);

  /// No description provided for @tempoAgora.
  ///
  /// In pt, this message translates to:
  /// **'Agora: {tempo}'**
  String tempoAgora(String tempo);

  /// No description provided for @visitadaEm.
  ///
  /// In pt, this message translates to:
  /// **'Visitada em {data}'**
  String visitadaEm(String data);

  /// No description provided for @visitadaEmMinuscula.
  ///
  /// In pt, this message translates to:
  /// **'visitada em {data}'**
  String visitadaEmMinuscula(String data);

  /// No description provided for @linkCopiadoCom.
  ///
  /// In pt, this message translates to:
  /// **'Link copiado, com {n, plural, =1{1 praia} other{{n} praias}}'**
  String linkCopiadoCom(int n);

  /// No description provided for @praiasAdicionadas.
  ///
  /// In pt, this message translates to:
  /// **'{n, plural, =1{1 praia adicionada aos favoritos} other{{n} praias adicionadas aos favoritos}}'**
  String praiasAdicionadas(int n);

  /// No description provided for @recebeuLista.
  ///
  /// In pt, this message translates to:
  /// **'Recebeu uma lista com {n, plural, =1{1 praia} other{{n} praias}}'**
  String recebeuLista(int n);

  /// No description provided for @praiasDoLinkQueJaNaoExistem.
  ///
  /// In pt, this message translates to:
  /// **'{n, plural, =1{Outra praia do link já não existe na lista do WaveSpot.} other{Outras {n} praias do link já não existem na lista do WaveSpot.}}'**
  String praiasDoLinkQueJaNaoExistem(int n);

  /// No description provided for @adicionarPraiasAosFavoritos.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar {n, plural, =1{1 praia} other{{n} praias}} aos favoritos'**
  String adicionarPraiasAosFavoritos(int n);

  /// No description provided for @praiaFoiRemovida.
  ///
  /// In pt, this message translates to:
  /// **'{praia} foi removida'**
  String praiaFoiRemovida(String praia);

  /// No description provided for @praiasPertoDe.
  ///
  /// In pt, this message translates to:
  /// **'Praias perto de {local}'**
  String praiasPertoDe(String local);

  /// No description provided for @ateKm.
  ///
  /// In pt, this message translates to:
  /// **'Até {km} km'**
  String ateKm(String km);

  /// No description provided for @filtroMar.
  ///
  /// In pt, this message translates to:
  /// **'mar'**
  String get filtroMar;

  /// No description provided for @filtroFluviais.
  ///
  /// In pt, this message translates to:
  /// **'fluviais'**
  String get filtroFluviais;

  /// No description provided for @filtroAguaBoaOuExcelente.
  ///
  /// In pt, this message translates to:
  /// **'água boa ou excelente'**
  String get filtroAguaBoaOuExcelente;

  /// No description provided for @filtroAguaExcelente.
  ///
  /// In pt, this message translates to:
  /// **'água excelente'**
  String get filtroAguaExcelente;

  /// No description provided for @filtroTranquilas.
  ///
  /// In pt, this message translates to:
  /// **'tranquilas'**
  String get filtroTranquilas;

  /// No description provided for @distanciasDesdeUltimaLocalizacao.
  ///
  /// In pt, this message translates to:
  /// **'distâncias desde a sua última localização'**
  String get distanciasDesdeUltimaLocalizacao;

  /// No description provided for @semPraiasAssimNoRaio.
  ///
  /// In pt, this message translates to:
  /// **'Não há praias assim num raio de {km} km. Aumente a distância ou tire os outros filtros.'**
  String semPraiasAssimNoRaio(String km);

  /// No description provided for @semPraiasAssimNoRaioDe.
  ///
  /// In pt, this message translates to:
  /// **'Não há praias assim num raio de {km} km de {local}. Aumente a distância ou tire os outros filtros.'**
  String semPraiasAssimNoRaioDe(String km, String local);

  /// No description provided for @semPraiasNoRaio.
  ///
  /// In pt, this message translates to:
  /// **'Não foram encontradas praias num raio de {km} km. Aumente a distância ou altere os filtros.'**
  String semPraiasNoRaio(String km);

  /// No description provided for @semPraiasNoRaioDe.
  ///
  /// In pt, this message translates to:
  /// **'Não foram encontradas praias num raio de {km} km de {local}. Aumente a distância ou altere os filtros.'**
  String semPraiasNoRaioDe(String km, String local);

  /// No description provided for @melhoresPara.
  ///
  /// In pt, this message translates to:
  /// **'Melhores para {dia}'**
  String melhoresPara(String dia);

  /// No description provided for @criterioSugestoesHoje.
  ///
  /// In pt, this message translates to:
  /// **'Pelo BeachScore, distância, vento e tempo agora'**
  String get criterioSugestoesHoje;

  /// No description provided for @criterioSugestoesOutroDia.
  ///
  /// In pt, this message translates to:
  /// **'Pelo BeachScore, distância, vento e tempo previsto para esse dia'**
  String get criterioSugestoesOutroDia;

  /// No description provided for @diaDaSemana.
  ///
  /// In pt, this message translates to:
  /// **'{d, select, 0{domingo} 1{segunda} 2{terça} 3{quarta} 4{quinta} 5{sexta} other{sábado}}'**
  String diaDaSemana(String d);

  /// No description provided for @diaDaSemanaCurto.
  ///
  /// In pt, this message translates to:
  /// **'{d, select, 0{Dom} 1{Seg} 2{Ter} 3{Qua} 4{Qui} 5{Sex} other{Sáb}}'**
  String diaDaSemanaCurto(String d);

  /// No description provided for @localidadeNaoEncontrada.
  ///
  /// In pt, this message translates to:
  /// **'Não encontrámos “{texto}” em Portugal. Experimente uma cidade, vila ou aldeia.'**
  String localidadeNaoEncontrada(String texto);

  /// No description provided for @avisosDoIpmaZona.
  ///
  /// In pt, this message translates to:
  /// **'Avisos do IPMA ({zona})'**
  String avisosDoIpmaZona(String zona);

  /// No description provided for @naoFoiPossivelRemoverAPraiaDosFavoritos.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível remover a praia dos favoritos'**
  String get naoFoiPossivelRemoverAPraiaDosFavoritos;

  /// No description provided for @naoFoiPossivelPartilharAsFavoritas.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível partilhar as favoritas'**
  String get naoFoiPossivelPartilharAsFavoritas;

  /// No description provided for @naoFoiPossivelSaberOndeEstaVerifiqueSe.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível saber onde está. Verifique se a localização está ligada.'**
  String get naoFoiPossivelSaberOndeEstaVerifiqueSe;

  /// No description provided for @visitaRemovida.
  ///
  /// In pt, this message translates to:
  /// **'Visita removida'**
  String get visitaRemovida;

  /// No description provided for @linkDaPraiaCopiado.
  ///
  /// In pt, this message translates to:
  /// **'Link da praia copiado'**
  String get linkDaPraiaCopiado;

  /// No description provided for @naoFoiPossivelPartilharAPraia.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível partilhar a praia'**
  String get naoFoiPossivelPartilharAPraia;

  /// No description provided for @praiaAdicionadaAosFavoritos.
  ///
  /// In pt, this message translates to:
  /// **'Praia adicionada aos favoritos'**
  String get praiaAdicionadaAosFavoritos;

  /// No description provided for @praiaRemovidaDosFavoritos.
  ///
  /// In pt, this message translates to:
  /// **'Praia removida dos favoritos'**
  String get praiaRemovidaDosFavoritos;

  /// No description provided for @visitaGuardada.
  ///
  /// In pt, this message translates to:
  /// **'Visita guardada'**
  String get visitaGuardada;

  /// No description provided for @escolhaADataDaVisitaNaoPodeSer.
  ///
  /// In pt, this message translates to:
  /// **'Escolha a data da visita. Não pode ser no futuro.'**
  String get escolhaADataDaVisitaNaoPodeSer;

  /// No description provided for @naoFoiPossivelSaberOndeEstaLigueA.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível saber onde está. Ligue a localização do telefone e autorize a app a usá-la, ou procure noutra localidade.'**
  String get naoFoiPossivelSaberOndeEstaLigueA;

  /// No description provided for @semLigacaoAInternetLigueSeARede.
  ///
  /// In pt, this message translates to:
  /// **'Sem ligação à internet. Ligue-se à rede para atualizar as praias.'**
  String get semLigacaoAInternetLigueSeARede;

  /// No description provided for @naoFoiPossivelAtualizarAsPraiasOsDados.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível atualizar as praias. Os dados guardados foram mantidos.'**
  String get naoFoiPossivelAtualizarAsPraiasOsDados;

  /// No description provided for @asMinhasPraias.
  ///
  /// In pt, this message translates to:
  /// **'As minhas praias'**
  String get asMinhasPraias;

  /// No description provided for @detalheDaPraia.
  ///
  /// In pt, this message translates to:
  /// **'Detalhe da praia'**
  String get detalheDaPraia;

  /// No description provided for @escrevaONomeDeUmaCidadeVilaOu.
  ///
  /// In pt, this message translates to:
  /// **'Escreva o nome de uma cidade, vila ou aldeia.'**
  String get escrevaONomeDeUmaCidadeVilaOu;

  /// No description provided for @pesquisarPraias.
  ///
  /// In pt, this message translates to:
  /// **'Pesquisar Praias'**
  String get pesquisarPraias;

  /// No description provided for @informacao.
  ///
  /// In pt, this message translates to:
  /// **'Informação'**
  String get informacao;

  /// No description provided for @listaDePraiasRecebida.
  ///
  /// In pt, this message translates to:
  /// **'Lista de praias recebida'**
  String get listaDePraiasRecebida;

  /// No description provided for @irParaAPesquisa.
  ///
  /// In pt, this message translates to:
  /// **'Ir para a pesquisa'**
  String get irParaAPesquisa;

  /// No description provided for @voltar.
  ///
  /// In pt, this message translates to:
  /// **'Voltar'**
  String get voltar;

  /// No description provided for @lingua.
  ///
  /// In pt, this message translates to:
  /// **'Língua'**
  String get lingua;

  /// No description provided for @aindaNaoAdicionouNenhumaPraiaAosFavoritos.
  ///
  /// In pt, this message translates to:
  /// **'Ainda não adicionou nenhuma praia aos favoritos'**
  String get aindaNaoAdicionouNenhumaPraiaAosFavoritos;

  /// No description provided for @nesteTelefone.
  ///
  /// In pt, this message translates to:
  /// **'Neste telefone'**
  String get nesteTelefone;

  /// No description provided for @praiasGuardadas.
  ///
  /// In pt, this message translates to:
  /// **'Praias guardadas'**
  String get praiasGuardadas;

  /// No description provided for @ultimaVerificacao.
  ///
  /// In pt, this message translates to:
  /// **'Última verificação'**
  String get ultimaVerificacao;

  /// No description provided for @favoritas.
  ///
  /// In pt, this message translates to:
  /// **'Favoritas'**
  String get favoritas;

  /// No description provided for @praiasVisitadas.
  ///
  /// In pt, this message translates to:
  /// **'Praias visitadas'**
  String get praiasVisitadas;

  /// No description provided for @fontesDosDados.
  ///
  /// In pt, this message translates to:
  /// **'Fontes dos dados'**
  String get fontesDosDados;

  /// No description provided for @praiasQualidadeDaAguaEBeachscore.
  ///
  /// In pt, this message translates to:
  /// **'Praias, qualidade da água e BeachScore'**
  String get praiasQualidadeDaAguaEBeachscore;

  /// No description provided for @avaliacoesEVotos.
  ///
  /// In pt, this message translates to:
  /// **'Avaliações e votos'**
  String get avaliacoesEVotos;

  /// No description provided for @tempoOndasMaresELocalidades.
  ///
  /// In pt, this message translates to:
  /// **'Tempo, ondas, marés e localidades'**
  String get tempoOndasMaresELocalidades;

  /// No description provided for @avisosMeteorologicos.
  ///
  /// In pt, this message translates to:
  /// **'Avisos meteorológicos'**
  String get avisosMeteorologicos;

  /// No description provided for @mapa.
  ///
  /// In pt, this message translates to:
  /// **'Mapa'**
  String get mapa;

  /// No description provided for @oOpenMeteoRecebeAsCoordenadasDasPraias.
  ///
  /// In pt, this message translates to:
  /// **'O Open-Meteo recebe as coordenadas das praias e o nome da localidade que escrever. A sua posição não lhe é enviada.'**
  String get oOpenMeteoRecebeAsCoordenadasDasPraias;

  /// No description provided for @projectoDeGeoanalitica.
  ///
  /// In pt, this message translates to:
  /// **'Projecto de Geoanalítica'**
  String get projectoDeGeoanalitica;

  /// No description provided for @aplicacaoMobileDeApoioAoTurismoBalnearSustentavel.
  ///
  /// In pt, this message translates to:
  /// **'Aplicação Mobile de Apoio ao Turismo Balnear Sustentável baseada em Sistemas de Informação Geográfica'**
  String get aplicacaoMobileDeApoioAoTurismoBalnearSustentavel;

  /// No description provided for @anoLetivo.
  ///
  /// In pt, this message translates to:
  /// **'Ano letivo'**
  String get anoLetivo;

  /// No description provided for @docente.
  ///
  /// In pt, this message translates to:
  /// **'Docente'**
  String get docente;

  /// No description provided for @discente.
  ///
  /// In pt, this message translates to:
  /// **'Discente'**
  String get discente;

  /// No description provided for @fechar.
  ///
  /// In pt, this message translates to:
  /// **'Fechar'**
  String get fechar;

  /// No description provided for @procurarPeloNomeDaPraia.
  ///
  /// In pt, this message translates to:
  /// **'Procurar pelo nome da praia'**
  String get procurarPeloNomeDaPraia;

  /// No description provided for @pesquisar.
  ///
  /// In pt, this message translates to:
  /// **'Pesquisar'**
  String get pesquisar;

  /// No description provided for @favoritos.
  ///
  /// In pt, this message translates to:
  /// **'Favoritos'**
  String get favoritos;

  /// No description provided for @visitadas.
  ///
  /// In pt, this message translates to:
  /// **'Visitadas'**
  String get visitadas;

  /// No description provided for @aindaNaoMarcouNenhumaPraiaComoVisitadaAbra.
  ///
  /// In pt, this message translates to:
  /// **'Ainda não marcou nenhuma praia como visitada. Abra uma praia e toque em “Já visitei esta praia”.'**
  String get aindaNaoMarcouNenhumaPraiaComoVisitadaAbra;

  /// No description provided for @anular.
  ///
  /// In pt, this message translates to:
  /// **'Anular'**
  String get anular;

  /// No description provided for @procurarPraias.
  ///
  /// In pt, this message translates to:
  /// **'Procurar praias'**
  String get procurarPraias;

  /// No description provided for @boaAguaBoaAvaliacaoEPoucosVotosNo.
  ///
  /// In pt, this message translates to:
  /// **'Boa água, boa avaliação e poucos votos no Google'**
  String get boaAguaBoaAvaliacaoEPoucosVotosNo;

  /// No description provided for @avaliacoesPorConfirmar.
  ///
  /// In pt, this message translates to:
  /// **'Avaliações por confirmar'**
  String get avaliacoesPorConfirmar;

  /// No description provided for @reset.
  ///
  /// In pt, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @dadosDoProjeto.
  ///
  /// In pt, this message translates to:
  /// **'Dados do projeto'**
  String get dadosDoProjeto;

  /// No description provided for @limpar.
  ///
  /// In pt, this message translates to:
  /// **'Limpar'**
  String get limpar;

  /// No description provided for @partilharAsFavoritas.
  ///
  /// In pt, this message translates to:
  /// **'Partilhar as favoritas'**
  String get partilharAsFavoritas;

  /// No description provided for @mostrarADistanciaACadaPraia.
  ///
  /// In pt, this message translates to:
  /// **'Mostrar a distância a cada praia'**
  String get mostrarADistanciaACadaPraia;

  /// No description provided for @atualizarPraias.
  ///
  /// In pt, this message translates to:
  /// **'Atualizar praias'**
  String get atualizarPraias;

  /// No description provided for @paraMoverOMapaUseDoisDedos.
  ///
  /// In pt, this message translates to:
  /// **'Para mover o mapa, use dois dedos.'**
  String get paraMoverOMapaUseDoisDedos;

  /// No description provided for @aProcurarAPraia.
  ///
  /// In pt, this message translates to:
  /// **'A procurar a praia…'**
  String get aProcurarAPraia;

  /// No description provided for @pertoDeMim.
  ///
  /// In pt, this message translates to:
  /// **'Perto de mim'**
  String get pertoDeMim;

  /// No description provided for @noutraLocalidade.
  ///
  /// In pt, this message translates to:
  /// **'Noutra localidade'**
  String get noutraLocalidade;

  /// No description provided for @filtroPraiaOceano.
  ///
  /// In pt, this message translates to:
  /// **'Praia Oceano'**
  String get filtroPraiaOceano;

  /// No description provided for @filtroPraiaFluvial.
  ///
  /// In pt, this message translates to:
  /// **'Praia Fluvial'**
  String get filtroPraiaFluvial;

  /// No description provided for @aguaExcelente.
  ///
  /// In pt, this message translates to:
  /// **'Água Excelente'**
  String get aguaExcelente;

  /// No description provided for @aguaBoa.
  ///
  /// In pt, this message translates to:
  /// **'Água Boa'**
  String get aguaBoa;

  /// No description provided for @maisTranquilas.
  ///
  /// In pt, this message translates to:
  /// **'Mais tranquilas'**
  String get maisTranquilas;

  /// No description provided for @localizarPraias.
  ///
  /// In pt, this message translates to:
  /// **'Localizar Praias'**
  String get localizarPraias;

  /// No description provided for @novaPesquisa.
  ///
  /// In pt, this message translates to:
  /// **'Nova pesquisa'**
  String get novaPesquisa;

  /// No description provided for @avisosDoIpma.
  ///
  /// In pt, this message translates to:
  /// **'Avisos do IPMA'**
  String get avisosDoIpma;

  /// No description provided for @jaEstaoTodasNosSeusFavoritos.
  ///
  /// In pt, this message translates to:
  /// **'Já estão todas nos seus favoritos.'**
  String get jaEstaoTodasNosSeusFavoritos;

  /// No description provided for @navegarAteAPraia.
  ///
  /// In pt, this message translates to:
  /// **'Navegar até à praia'**
  String get navegarAteAPraia;

  /// No description provided for @partilhar.
  ///
  /// In pt, this message translates to:
  /// **'Partilhar'**
  String get partilhar;

  /// No description provided for @avaliacaoPorConfirmarEstaPraiaTemOMesmo.
  ///
  /// In pt, this message translates to:
  /// **'Avaliação por confirmar: esta praia tem o mesmo código do Google que outra distante, e os valores podem ser da outra.'**
  String get avaliacaoPorConfirmarEstaPraiaTemOMesmo;

  /// No description provided for @qualidadeDaAgua.
  ///
  /// In pt, this message translates to:
  /// **'Qualidade da água'**
  String get qualidadeDaAgua;

  /// No description provided for @coordenadas.
  ///
  /// In pt, this message translates to:
  /// **'Coordenadas'**
  String get coordenadas;

  /// No description provided for @semInternetOFundoDoMapaPodeNao.
  ///
  /// In pt, this message translates to:
  /// **'Sem internet: o fundo do mapa pode não aparecer.'**
  String get semInternetOFundoDoMapaPodeNao;

  /// No description provided for @procurar.
  ///
  /// In pt, this message translates to:
  /// **'Procurar'**
  String get procurar;

  /// No description provided for @lista.
  ///
  /// In pt, this message translates to:
  /// **'Lista'**
  String get lista;

  /// No description provided for @ordenarPor.
  ///
  /// In pt, this message translates to:
  /// **'Ordenar por'**
  String get ordenarPor;

  /// No description provided for @semInternetOFundoDoMapaPodeNao2.
  ///
  /// In pt, this message translates to:
  /// **'Sem internet: o fundo do mapa pode não aparecer. As praias continuam marcadas.'**
  String get semInternetOFundoDoMapaPodeNao2;

  /// No description provided for @remover.
  ///
  /// In pt, this message translates to:
  /// **'Remover'**
  String get remover;

  /// No description provided for @imagemIlustrativaDeUmaPraiaFluvial.
  ///
  /// In pt, this message translates to:
  /// **'Imagem ilustrativa de uma praia fluvial'**
  String get imagemIlustrativaDeUmaPraiaFluvial;

  /// No description provided for @imagemIlustrativaDeUmaPraiaDeMar.
  ///
  /// In pt, this message translates to:
  /// **'Imagem ilustrativa de uma praia de mar'**
  String get imagemIlustrativaDeUmaPraiaDeMar;

  /// No description provided for @tempoHoraAHora.
  ///
  /// In pt, this message translates to:
  /// **'Tempo hora a hora'**
  String get tempoHoraAHora;

  /// No description provided for @ondasHoraAHora.
  ///
  /// In pt, this message translates to:
  /// **'Ondas hora a hora'**
  String get ondasHoraAHora;

  /// No description provided for @localidadeOndeProcurarPraias.
  ///
  /// In pt, this message translates to:
  /// **'Localidade onde procurar praias'**
  String get localidadeOndeProcurarPraias;

  /// No description provided for @tipoDePraia.
  ///
  /// In pt, this message translates to:
  /// **'Tipo de praia'**
  String get tipoDePraia;

  /// No description provided for @distanciaMaximaEmKm.
  ///
  /// In pt, this message translates to:
  /// **'Distância máxima, em km'**
  String get distanciaMaximaEmKm;

  /// No description provided for @soPraiasTranquilas.
  ///
  /// In pt, this message translates to:
  /// **'Só praias tranquilas'**
  String get soPraiasTranquilas;

  /// No description provided for @agoraNao.
  ///
  /// In pt, this message translates to:
  /// **'Agora não'**
  String get agoraNao;

  /// No description provided for @praiaTranquila.
  ///
  /// In pt, this message translates to:
  /// **'Praia tranquila'**
  String get praiaTranquila;

  /// No description provided for @jaVisitada.
  ///
  /// In pt, this message translates to:
  /// **'Já visitada'**
  String get jaVisitada;

  /// No description provided for @avaliacao.
  ///
  /// In pt, this message translates to:
  /// **'Avaliação'**
  String get avaliacao;

  /// No description provided for @votosNoGoogle.
  ///
  /// In pt, this message translates to:
  /// **'Votos no Google'**
  String get votosNoGoogle;

  /// No description provided for @emCadaHoraTemperaturaVentoProbabilidadeDeChuva.
  ///
  /// In pt, this message translates to:
  /// **'Em cada hora: temperatura, vento, probabilidade de chuva e índice UV.'**
  String get emCadaHoraTemperaturaVentoProbabilidadeDeChuva;

  /// No description provided for @ondasParaSurf.
  ///
  /// In pt, this message translates to:
  /// **'Ondas para surf'**
  String get ondasParaSurf;

  /// No description provided for @emCadaHoraAlturaDasOndasPeriodoDe.
  ///
  /// In pt, this message translates to:
  /// **'Em cada hora: altura das ondas, período, de onde vêm e força do vento. Valores ao largo, calculados por um modelo. Junto à praia podem ser diferentes.'**
  String get emCadaHoraAlturaDasOndasPeriodoDe;

  /// No description provided for @aMinhaVisita.
  ///
  /// In pt, this message translates to:
  /// **'A minha visita'**
  String get aMinhaVisita;

  /// No description provided for @praiasPertoDesta.
  ///
  /// In pt, this message translates to:
  /// **'Praias perto desta'**
  String get praiasPertoDesta;

  /// No description provided for @qualDestasLocalidades.
  ///
  /// In pt, this message translates to:
  /// **'Qual destas localidades?'**
  String get qualDestasLocalidades;

  /// No description provided for @tirarOsFiltros.
  ///
  /// In pt, this message translates to:
  /// **'Tirar os filtros'**
  String get tirarOsFiltros;

  /// No description provided for @distancia.
  ///
  /// In pt, this message translates to:
  /// **'Distância'**
  String get distancia;

  /// No description provided for @jaEFavorita.
  ///
  /// In pt, this message translates to:
  /// **'já é favorita'**
  String get jaEFavorita;

  /// No description provided for @tentarDeNovo.
  ///
  /// In pt, this message translates to:
  /// **'Tentar de novo'**
  String get tentarDeNovo;

  /// No description provided for @agoraTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Agora'**
  String get agoraTitulo;

  /// No description provided for @minimaEMaxima.
  ///
  /// In pt, this message translates to:
  /// **'Mínima e máxima'**
  String get minimaEMaxima;

  /// No description provided for @vento.
  ///
  /// In pt, this message translates to:
  /// **'Vento'**
  String get vento;

  /// No description provided for @indiceUvMaximo.
  ///
  /// In pt, this message translates to:
  /// **'Índice UV máximo'**
  String get indiceUvMaximo;

  /// No description provided for @alturaDasOndas.
  ///
  /// In pt, this message translates to:
  /// **'Altura das ondas'**
  String get alturaDasOndas;

  /// No description provided for @aguaDoMar.
  ///
  /// In pt, this message translates to:
  /// **'Água do mar'**
  String get aguaDoMar;

  /// No description provided for @proximaMareCheia.
  ///
  /// In pt, this message translates to:
  /// **'Próxima maré cheia'**
  String get proximaMareCheia;

  /// No description provided for @proximaMareVazia.
  ///
  /// In pt, this message translates to:
  /// **'Próxima maré vazia'**
  String get proximaMareVazia;

  /// No description provided for @maresAproximadasCalculadasPorUmModeloNaoServem.
  ///
  /// In pt, this message translates to:
  /// **'Marés aproximadas, calculadas por um modelo. Não servem para navegação.'**
  String get maresAproximadasCalculadasPorUmModeloNaoServem;

  /// No description provided for @dadosDoTempoOpenMeteoCom.
  ///
  /// In pt, this message translates to:
  /// **'Dados do tempo: Open-Meteo.com'**
  String get dadosDoTempoOpenMeteoCom;

  /// No description provided for @aLerOTempo.
  ///
  /// In pt, this message translates to:
  /// **'A ler o tempo…'**
  String get aLerOTempo;

  /// No description provided for @melhorHoraParaIr.
  ///
  /// In pt, this message translates to:
  /// **'Melhor hora para ir'**
  String get melhorHoraParaIr;

  /// No description provided for @as3HorasComMelhorTemperaturaVentoChuva.
  ///
  /// In pt, this message translates to:
  /// **'As 3 horas com melhor temperatura, vento, chuva e índice UV'**
  String get as3HorasComMelhorTemperaturaVentoChuva;

  /// No description provided for @proximos7Dias.
  ///
  /// In pt, this message translates to:
  /// **'Próximos 7 dias'**
  String get proximos7Dias;

  /// No description provided for @temperaturaVentoEIndiceUvMaximosDeCada.
  ///
  /// In pt, this message translates to:
  /// **'Temperatura, vento e índice UV máximos de cada dia'**
  String get temperaturaVentoEIndiceUvMaximosDeCada;

  /// No description provided for @data.
  ///
  /// In pt, this message translates to:
  /// **'Data'**
  String get data;

  /// No description provided for @notaOpcional.
  ///
  /// In pt, this message translates to:
  /// **'Nota (opcional)'**
  String get notaOpcional;

  /// No description provided for @jaVisiteiEstaPraia.
  ///
  /// In pt, this message translates to:
  /// **'Já visitei esta praia'**
  String get jaVisiteiEstaPraia;

  /// No description provided for @nenhumaPraiaComEsseNome.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma praia com esse nome.'**
  String get nenhumaPraiaComEsseNome;

  /// No description provided for @todas.
  ///
  /// In pt, this message translates to:
  /// **'Todas'**
  String get todas;

  /// No description provided for @mar.
  ///
  /// In pt, this message translates to:
  /// **'Mar'**
  String get mar;

  /// No description provided for @fluvial.
  ///
  /// In pt, this message translates to:
  /// **'Fluvial'**
  String get fluvial;

  /// No description provided for @boaOuMelhor.
  ///
  /// In pt, this message translates to:
  /// **'Boa ou melhor'**
  String get boaOuMelhor;

  /// No description provided for @classeExcelente.
  ///
  /// In pt, this message translates to:
  /// **'Excelente'**
  String get classeExcelente;

  /// No description provided for @navegar.
  ///
  /// In pt, this message translates to:
  /// **'Navegar'**
  String get navegar;

  /// No description provided for @verDetalhes.
  ///
  /// In pt, this message translates to:
  /// **'Ver detalhes'**
  String get verDetalhes;

  /// No description provided for @nascerDoSol.
  ///
  /// In pt, this message translates to:
  /// **'Nascer do sol'**
  String get nascerDoSol;

  /// No description provided for @porDoSol.
  ///
  /// In pt, this message translates to:
  /// **'Pôr do sol'**
  String get porDoSol;

  /// No description provided for @naoFoiPossivelLerOTempoPrecisaDe.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível ler o tempo. Precisa de internet.'**
  String get naoFoiPossivelLerOTempoPrecisaDe;

  /// No description provided for @cancelar.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get cancelar;

  /// No description provided for @guardar.
  ///
  /// In pt, this message translates to:
  /// **'Guardar'**
  String get guardar;

  /// No description provided for @removerVisita.
  ///
  /// In pt, this message translates to:
  /// **'Remover visita'**
  String get removerVisita;

  /// No description provided for @editar.
  ///
  /// In pt, this message translates to:
  /// **'Editar'**
  String get editar;

  /// No description provided for @hojeTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Hoje'**
  String get hojeTitulo;

  /// No description provided for @amanhaTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Amanhã'**
  String get amanhaTitulo;

  /// No description provided for @naoFoiPossivelVerOTempoPrecisaDe.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível ver o tempo. Precisa de internet.'**
  String get naoFoiPossivelVerOTempoPrecisaDe;

  /// No description provided for @aVerOTempoEmCadaPraia.
  ///
  /// In pt, this message translates to:
  /// **'A ver o tempo em cada praia…'**
  String get aVerOTempoEmCadaPraia;

  /// No description provided for @aCarregar.
  ///
  /// In pt, this message translates to:
  /// **'A carregar'**
  String get aCarregar;

  /// No description provided for @distanciaEmKm.
  ///
  /// In pt, this message translates to:
  /// **'Distância em km:'**
  String get distanciaEmKm;

  /// No description provided for @naoFoiPossivelGuardarAAlteracaoTenteDe.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível guardar a alteração. Tente de novo.'**
  String get naoFoiPossivelGuardarAAlteracaoTenteDe;

  /// No description provided for @aAppSoTemPraiasDePortugalContinental.
  ///
  /// In pt, this message translates to:
  /// **'A app só tem praias de Portugal continental. Procure noutra localidade.'**
  String get aAppSoTemPraiasDePortugalContinental;

  /// No description provided for @filtrar.
  ///
  /// In pt, this message translates to:
  /// **'Filtrar'**
  String get filtrar;

  /// No description provided for @removerDosFavoritos.
  ///
  /// In pt, this message translates to:
  /// **'Remover dos favoritos'**
  String get removerDosFavoritos;

  /// No description provided for @adicionarAosFavoritos.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar aos favoritos'**
  String get adicionarAosFavoritos;

  /// No description provided for @estaPraiaAindaNaoEstaNesteTelefoneE.
  ///
  /// In pt, this message translates to:
  /// **'Esta praia ainda não está neste telefone e não foi possível ir buscá-la. Verifique a internet e abra o link de novo.'**
  String get estaPraiaAindaNaoEstaNesteTelefoneE;

  /// No description provided for @estaPraiaJaNaoEstaNaListaAtualize.
  ///
  /// In pt, this message translates to:
  /// **'Esta praia já não está na lista. Atualize as praias e pesquise de novo.'**
  String get estaPraiaJaNaoEstaNaListaAtualize;

  /// No description provided for @praiaFluvial.
  ///
  /// In pt, this message translates to:
  /// **'Praia fluvial'**
  String get praiaFluvial;

  /// No description provided for @praiaDeMar.
  ///
  /// In pt, this message translates to:
  /// **'Praia de mar'**
  String get praiaDeMar;

  /// No description provided for @fonteIpma.
  ///
  /// In pt, this message translates to:
  /// **'Fonte: IPMA'**
  String get fonteIpma;

  /// No description provided for @classeBoa.
  ///
  /// In pt, this message translates to:
  /// **'Boa'**
  String get classeBoa;

  /// No description provided for @classeAceitavel.
  ///
  /// In pt, this message translates to:
  /// **'Aceitável'**
  String get classeAceitavel;

  /// No description provided for @classeMa.
  ///
  /// In pt, this message translates to:
  /// **'Má'**
  String get classeMa;

  /// No description provided for @classeNaoIdentificada.
  ///
  /// In pt, this message translates to:
  /// **'Não identificada'**
  String get classeNaoIdentificada;

  /// No description provided for @classeSemDados.
  ///
  /// In pt, this message translates to:
  /// **'sem dados'**
  String get classeSemDados;

  /// No description provided for @tempoHoje.
  ///
  /// In pt, this message translates to:
  /// **'Tempo hoje'**
  String get tempoHoje;

  /// No description provided for @tempoEMarHoje.
  ///
  /// In pt, this message translates to:
  /// **'Tempo e mar hoje'**
  String get tempoEMarHoje;

  /// No description provided for @fraco.
  ///
  /// In pt, this message translates to:
  /// **'fraco'**
  String get fraco;

  /// No description provided for @moderado.
  ///
  /// In pt, this message translates to:
  /// **'moderado'**
  String get moderado;

  /// No description provided for @forte.
  ///
  /// In pt, this message translates to:
  /// **'forte'**
  String get forte;

  /// No description provided for @estacionamentoBarAguaFria.
  ///
  /// In pt, this message translates to:
  /// **'Estacionamento, bar, água fria…'**
  String get estacionamentoBarAguaFria;

  /// No description provided for @removerEstaVisitaEANota.
  ///
  /// In pt, this message translates to:
  /// **'Remover esta visita e a nota?'**
  String get removerEstaVisitaEANota;

  /// No description provided for @avaliacaoPorConfirmar.
  ///
  /// In pt, this message translates to:
  /// **'Avaliação por confirmar'**
  String get avaliacaoPorConfirmar;

  /// No description provided for @porConfirmar.
  ///
  /// In pt, this message translates to:
  /// **'por confirmar'**
  String get porConfirmar;

  /// No description provided for @estaPraiaJaNaoEstaNaListaAtualize2.
  ///
  /// In pt, this message translates to:
  /// **'Esta praia já não está na lista. Atualize as praias em Informação.'**
  String get estaPraiaJaNaoEstaNaListaAtualize2;

  /// No description provided for @aLerAListaDePraiasQueRecebeu.
  ///
  /// In pt, this message translates to:
  /// **'A ler a lista de praias que recebeu…'**
  String get aLerAListaDePraiasQueRecebeu;

  /// No description provided for @naoFoiPossivelLerAListaQueRecebeu.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível ler a lista que recebeu'**
  String get naoFoiPossivelLerAListaQueRecebeu;

  /// No description provided for @oLinkEstaIncompletoPecaAQuemO.
  ///
  /// In pt, this message translates to:
  /// **'O link está incompleto. Peça a quem o enviou que o partilhe outra vez.'**
  String get oLinkEstaIncompletoPecaAQuemO;

  /// No description provided for @aindaNao.
  ///
  /// In pt, this message translates to:
  /// **'ainda não'**
  String get aindaNao;

  /// No description provided for @praiasAtualizadas.
  ///
  /// In pt, this message translates to:
  /// **'Praias atualizadas'**
  String get praiasAtualizadas;

  /// No description provided for @asPraiasJaEstavamEmDia.
  ///
  /// In pt, this message translates to:
  /// **'As praias já estavam em dia'**
  String get asPraiasJaEstavamEmDia;

  /// No description provided for @cidadeVilaOuAldeia.
  ///
  /// In pt, this message translates to:
  /// **'Cidade, vila ou aldeia'**
  String get cidadeVilaOuAldeia;

  /// No description provided for @acores.
  ///
  /// In pt, this message translates to:
  /// **'Açores'**
  String get acores;

  /// No description provided for @hoje.
  ///
  /// In pt, this message translates to:
  /// **'hoje'**
  String get hoje;

  /// No description provided for @amanha.
  ///
  /// In pt, this message translates to:
  /// **'amanhã'**
  String get amanha;

  /// No description provided for @agora.
  ///
  /// In pt, this message translates to:
  /// **'agora'**
  String get agora;

  /// No description provided for @aSuaPosicao.
  ///
  /// In pt, this message translates to:
  /// **'A sua posição'**
  String get aSuaPosicao;

  /// No description provided for @naoFoiPossivelProcurarALocalidadeVerifiqueA.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível procurar a localidade. Verifique a internet e tente de novo.'**
  String get naoFoiPossivelProcurarALocalidadeVerifiqueA;

  /// No description provided for @ceu.
  ///
  /// In pt, this message translates to:
  /// **'{estado, select, limpo{céu limpo} poucoNublado{céu pouco nublado} parcialmenteNublado{parcialmente nublado} encoberto{céu encoberto} nevoeiro{nevoeiro} chuvisco{chuvisco} chuva{chuva} neve{neve} aguaceiros{aguaceiros} other{trovoada}}'**
  String ceu(String estado);

  /// No description provided for @nivelUv.
  ///
  /// In pt, this message translates to:
  /// **'{nivel, select, baixo{baixo} moderado{moderado} elevado{elevado} muitoElevado{muito elevado} other{extremo}}'**
  String nivelUv(String nivel);

  /// No description provided for @horaCurta.
  ///
  /// In pt, this message translates to:
  /// **'{h}h'**
  String horaCurta(String h);

  /// No description provided for @agoraAteAs.
  ///
  /// In pt, this message translates to:
  /// **'agora até às {fim}h'**
  String agoraAteAs(String fim);

  /// No description provided for @entreHoras.
  ///
  /// In pt, this message translates to:
  /// **'das {inicio}h às {fim}h'**
  String entreHoras(String inicio, String fim);

  /// No description provided for @contraDaPraia.
  ///
  /// In pt, this message translates to:
  /// **'{contra, select, trovoada{trovoada} chuva{chuva provável} vento{vento forte} fresco{tempo fresco} other{muito calor}}'**
  String contraDaPraia(String contra);

  /// No description provided for @juntarUltimo.
  ///
  /// In pt, this message translates to:
  /// **'{antes} e {ultimo}'**
  String juntarUltimo(String antes, String ultimo);

  /// No description provided for @mesmoAssimConteCom.
  ///
  /// In pt, this message translates to:
  /// **'Mesmo assim, conte com {contras}.'**
  String mesmoAssimConteCom(String contras);

  /// No description provided for @protejaSeDoSol.
  ///
  /// In pt, this message translates to:
  /// **'O índice UV é muito elevado: proteja-se do sol.'**
  String get protejaSeDoSol;

  /// No description provided for @resumoDoPeriodo.
  ///
  /// In pt, this message translates to:
  /// **'{media} °C · vento até {vento} km/h · chuva {chuva} % · UV até {uv}'**
  String resumoDoPeriodo(String media, String vento, String chuva, String uv);

  /// No description provided for @descricaoDaHora.
  ///
  /// In pt, this message translates to:
  /// **'{hora}: {temperatura} °C, vento {vento} km/h, chuva {chuva} %, UV {uv}'**
  String descricaoDaHora(
    String hora,
    String temperatura,
    String vento,
    String chuva,
    String uv,
  );

  /// No description provided for @percentagem.
  ///
  /// In pt, this message translates to:
  /// **'{n} %'**
  String percentagem(String n);

  /// No description provided for @rumoPorExtenso.
  ///
  /// In pt, this message translates to:
  /// **'{rumo, select, norte{de norte} nordeste{de nordeste} este{de este} sudeste{de sudeste} sul{de sul} sudoeste{de sudoeste} oeste{de oeste} other{de noroeste}}'**
  String rumoPorExtenso(String rumo);

  /// No description provided for @rumoSigla.
  ///
  /// In pt, this message translates to:
  /// **'{rumo, select, norte{N} nordeste{NE} este{E} sudeste{SE} sul{S} sudoeste{SO} oeste{O} other{NO}}'**
  String rumoSigla(String rumo);

  /// No description provided for @cercaDeValor.
  ///
  /// In pt, this message translates to:
  /// **'cerca de {valor}'**
  String cercaDeValor(String valor);

  /// No description provided for @entreValores.
  ///
  /// In pt, this message translates to:
  /// **'{menor} a {maior}'**
  String entreValores(String menor, String maior);

  /// No description provided for @ondasDe.
  ///
  /// In pt, this message translates to:
  /// **'Ondas de {altura}, {rumo}'**
  String ondasDe(String altura, String rumo);

  /// No description provided for @periodoDasOndas.
  ///
  /// In pt, this message translates to:
  /// **'Período de {periodo} · {vento}'**
  String periodoDasOndas(String periodo, String vento);

  /// No description provided for @ventoSempreFraco.
  ///
  /// In pt, this message translates to:
  /// **'vento sempre fraco'**
  String get ventoSempreFraco;

  /// No description provided for @semHorasDeVentoFraco.
  ///
  /// In pt, this message translates to:
  /// **'sem horas de vento fraco'**
  String get semHorasDeVentoFraco;

  /// No description provided for @ventoFracoEntre.
  ///
  /// In pt, this message translates to:
  /// **'vento fraco {horas}'**
  String ventoFracoEntre(String horas);

  /// No description provided for @ventoComForca.
  ///
  /// In pt, this message translates to:
  /// **'{forca, select, fraco{Vento fraco} moderado{Vento moderado} other{Vento forte}}'**
  String ventoComForca(String forca);

  /// No description provided for @descricaoDaOnda.
  ///
  /// In pt, this message translates to:
  /// **'{hora}: ondas de {altura}, período de {periodo} segundos, {rumo}. {vento}'**
  String descricaoDaOnda(
    String hora,
    String altura,
    String periodo,
    String rumo,
    String vento,
  );

  /// No description provided for @mareQuando.
  ///
  /// In pt, this message translates to:
  /// **'{dia}, cerca das {h}:{m}'**
  String mareQuando(String dia, String h, String m);

  /// No description provided for @ventoDe.
  ///
  /// In pt, this message translates to:
  /// **'Vento {valor}'**
  String ventoDe(String valor);

  /// No description provided for @maximaDe.
  ///
  /// In pt, this message translates to:
  /// **'Máxima de {temperatura}'**
  String maximaDe(String temperatura);

  /// No description provided for @tempoEVento.
  ///
  /// In pt, this message translates to:
  /// **'{tempo} · vento {vento} km/h'**
  String tempoEVento(String tempo, String vento);

  /// No description provided for @tempoEVentoAte.
  ///
  /// In pt, this message translates to:
  /// **'{tempo} · vento até {vento} km/h'**
  String tempoEVentoAte(String tempo, String vento);

  /// No description provided for @avisoTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Aviso {nivel, select, amarelo{amarelo} laranja{laranja} other{vermelho}}: {tipo}'**
  String avisoTitulo(String nivel, String tipo);

  /// No description provided for @tipoDeAviso.
  ///
  /// In pt, this message translates to:
  /// **'{tipo, select, agitacaoMaritima{agitação marítima} precipitacao{precipitação} nevoeiro{nevoeiro} tempoQuente{tempo quente} tempoFrio{tempo frio} neve{neve} trovoada{trovoada} other{vento}}'**
  String tipoDeAviso(String tipo);

  /// No description provided for @avisoDiaComData.
  ///
  /// In pt, this message translates to:
  /// **'{d, select, 0{domingo} 1{segunda} 2{terça} 3{quarta} 4{quinta} 5{sexta} other{sábado}}, {data}'**
  String avisoDiaComData(String d, String data);

  /// No description provided for @avisoEmVigor.
  ///
  /// In pt, this message translates to:
  /// **'Em vigor até {dia}, às {h}:{m}'**
  String avisoEmVigor(String dia, String h, String m);

  /// No description provided for @avisoNoMesmoDia.
  ///
  /// In pt, this message translates to:
  /// **'{dia}, das {inicio} às {fim}'**
  String avisoNoMesmoDia(String dia, String inicio, String fim);

  /// No description provided for @avisoEntreDias.
  ///
  /// In pt, this message translates to:
  /// **'De {dia}, às {h}:{m}, até {outroDia}, às {h2}:{m2}'**
  String avisoEntreDias(
    String dia,
    String h,
    String m,
    String outroDia,
    String h2,
    String m2,
  );

  /// No description provided for @distrito.
  ///
  /// In pt, this message translates to:
  /// **'{nome, select, aveiro{distrito de Aveiro} braganca{distrito de Bragança} beja{distrito de Beja} braga{distrito de Braga} casteloBranco{distrito de Castelo Branco} coimbra{distrito de Coimbra} evora{distrito de Évora} faro{distrito de Faro} guarda{distrito da Guarda} leiria{distrito de Leiria} lisboa{distrito de Lisboa} portalegre{distrito de Portalegre} porto{distrito do Porto} setubal{distrito de Setúbal} santarem{distrito de Santarém} vianaDoCastelo{distrito de Viana do Castelo} viseu{distrito de Viseu} other{distrito de Vila Real}}'**
  String distrito(String nome);

  /// No description provided for @textoDoIpma.
  ///
  /// In pt, this message translates to:
  /// **'{texto}'**
  String textoDoIpma(String texto);

  /// No description provided for @resumoDosAvisos.
  ///
  /// In pt, this message translates to:
  /// **'{n, plural, =0{Nenhum} =1{1 aviso} other{{n} avisos}}'**
  String resumoDosAvisos(int n);

  /// No description provided for @avisosNaoVistos.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível ver'**
  String get avisosNaoVistos;

  /// No description provided for @enderecoDosAvisos.
  ///
  /// In pt, this message translates to:
  /// **'https://www.ipma.pt/pt/otempo/prev-sam/'**
  String get enderecoDosAvisos;

  /// No description provided for @conviteVerPraia.
  ///
  /// In pt, this message translates to:
  /// **'Vê esta praia: {praia}'**
  String conviteVerPraia(String praia);

  /// No description provided for @partilhaUmaFavorita.
  ///
  /// In pt, this message translates to:
  /// **'A minha praia favorita: {praia}'**
  String partilhaUmaFavorita(String praia);

  /// No description provided for @partilhaVariasFavoritas.
  ///
  /// In pt, this message translates to:
  /// **'As minhas {n} praias favoritas'**
  String partilhaVariasFavoritas(int n);

  /// No description provided for @grupoDePraias.
  ///
  /// In pt, this message translates to:
  /// **'{n} praias. Toque para ver'**
  String grupoDePraias(int n);

  /// No description provided for @legendaPraia.
  ///
  /// In pt, this message translates to:
  /// **'Praia'**
  String get legendaPraia;

  /// No description provided for @legendaVariasPraias.
  ///
  /// In pt, this message translates to:
  /// **'Várias praias juntas'**
  String get legendaVariasPraias;

  /// No description provided for @regiaoDistritoDe.
  ///
  /// In pt, this message translates to:
  /// **'Distrito de'**
  String get regiaoDistritoDe;

  /// No description provided for @classeDestaEpoca.
  ///
  /// In pt, this message translates to:
  /// **'Identificada apenas nesta época balnear'**
  String get classeDestaEpoca;

  /// No description provided for @confirmarReset.
  ///
  /// In pt, this message translates to:
  /// **'Isto apaga do telefone a sua última posição e repõe a lista de praias que vem com a app. As favoritas e as visitadas ficam guardadas. Deseja continuar?'**
  String get confirmarReset;

  /// No description provided for @resetFeito.
  ///
  /// In pt, this message translates to:
  /// **'Lista de praias reposta e última posição apagada. As favoritas e as visitadas continuam guardadas.'**
  String get resetFeito;

  /// No description provided for @linkInvalido.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível abrir este link.'**
  String get linkInvalido;

  /// No description provided for @naoFoiPossivelAbrirOutraApp.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível abrir a outra aplicação.'**
  String get naoFoiPossivelAbrirOutraApp;

  /// No description provided for @naoFoiPossivelLerAsPraias.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível ler a lista de praias.'**
  String get naoFoiPossivelLerAsPraias;

  /// No description provided for @aproximarOMapa.
  ///
  /// In pt, this message translates to:
  /// **'Aproximar o mapa'**
  String get aproximarOMapa;

  /// No description provided for @afastarOMapa.
  ///
  /// In pt, this message translates to:
  /// **'Afastar o mapa'**
  String get afastarOMapa;

  /// No description provided for @distanciaAoLocal.
  ///
  /// In pt, this message translates to:
  /// **'Distância a {local}'**
  String distanciaAoLocal(String local);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
