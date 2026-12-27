import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dados/cliente_json.dart';
import '../dados/preferencias.dart';
import '../dominio/catalogo.dart';
import '../dominio/dias.dart';
import '../dominio/geo.dart';
import '../dominio/localidades.dart';
import '../dominio/pesquisa.dart';
import '../dominio/procura_nome.dart';
import '../dominio/sessao_pesquisa.dart';
import '../dominio/sugestoes.dart';
import 'catalogo.dart';
import 'dependencias.dart';
import 'hoje.dart';
import 'posicao.dart';

/// Como acabou uma pesquisa. O ecrã é que escolhe as palavras.
enum FimDaPesquisa {
  encontrou,
  semPraias,
  foraDoContinente,
  semPosicao,

  /// Falta a pessoa fazer algo, e o formulário já diz o quê.
  aEsperaDaPessoa,
}

enum AvisoDeLocalidade { semNome, naoEncontrada, semResposta }

@immutable
class EstadoPesquisa {
  const EstadoPesquisa({
    required this.criterios,
    required this.ordem,
    this.noutraLocalidade = false,
    this.localidade,
    this.localidades = const [],
    this.avisoDeLocalidade,
    this.ocupado = false,
    this.centro,
    this.verMapa = false,
    this.diaEscolhido,
  });

  final CriteriosPesquisa criterios;
  final Ordem ordem;

  /// Procurar à volta de uma localidade em vez da posição da pessoa.
  final bool noutraLocalidade;

  /// A localidade já reconhecida, enquanto não se escreve outra.
  final Localidade? localidade;

  /// Localidades com o mesmo nome, para a pessoa escolher.
  final List<Localidade> localidades;
  final AvisoDeLocalidade? avisoDeLocalidade;
  final bool ocupado;

  /// O centro dos resultados à vista, ou `null` no formulário.
  final CentroPesquisa? centro;
  final bool verMapa;

  /// Dia das sugestões, ou `null` para hoje. É um dia do calendário, por isso
  /// continua a ser o mesmo depois da meia-noite.
  final DateTime? diaEscolhido;

  bool get emResultados => centro != null;

  EstadoPesquisa copyWith({
    CriteriosPesquisa? criterios,
    Ordem? ordem,
    bool? noutraLocalidade,
    ValueGetter<Localidade?>? localidade,
    List<Localidade>? localidades,
    ValueGetter<AvisoDeLocalidade?>? avisoDeLocalidade,
    bool? ocupado,
    ValueGetter<CentroPesquisa?>? centro,
    bool? verMapa,
    ValueGetter<DateTime?>? diaEscolhido,
  }) => EstadoPesquisa(
    criterios: criterios ?? this.criterios,
    ordem: ordem ?? this.ordem,
    noutraLocalidade: noutraLocalidade ?? this.noutraLocalidade,
    localidade: localidade != null ? localidade() : this.localidade,
    localidades: localidades ?? this.localidades,
    avisoDeLocalidade: avisoDeLocalidade != null
        ? avisoDeLocalidade()
        : this.avisoDeLocalidade,
    ocupado: ocupado ?? this.ocupado,
    centro: centro != null ? centro() : this.centro,
    verMapa: verMapa ?? this.verMapa,
    diaEscolhido: diaEscolhido != null ? diaEscolhido() : this.diaEscolhido,
  );
}

final pesquisaProvider = NotifierProvider<PesquisaNotifier, EstadoPesquisa>(
  PesquisaNotifier.new,
);

class PesquisaNotifier extends Notifier<EstadoPesquisa> {
  /// Muda a cada pesquisa: uma resposta que chegue depois de outra não conta.
  int _pedido = 0;

  VistaDoMapa? _vista;

  /// O que o mapa mostrava, para o repor. `null` para enquadrar as praias.
  VistaDoMapa? get vistaDoMapa => _vista;

  Preferencias get _preferencias => ref.read(preferenciasProvider);
  DateTime _agora() => ref.read(relogioProvider)();

  /// Repõe a pesquisa se o sistema fechou a app há menos de 30 minutos.
  @override
  EstadoPesquisa build() {
    final preferencias = ref.watch(preferenciasProvider);
    final guardada = preferencias.sessao;
    final sessao = guardada != null && guardada.valida(_agora())
        ? guardada
        : null;
    _vista = sessao?.vista;
    final centro = sessao?.centro;
    final nome = centro?.localidade;
    return EstadoPesquisa(
      criterios: preferencias.criterios,
      ordem: preferencias.ordem,
      noutraLocalidade: nome != null,
      localidade: nome == null
          ? null
          : Localidade(
              nome: nome,
              regiao: centro!.regiao,
              coordenadas: centro.ponto,
            ),
      centro: centro,
      verMapa: sessao?.verMapa ?? false,
      diaEscolhido: sessao?.diaDasSugestoes,
    );
  }

  /// Muda os filtros. Nos resultados a lista responde logo, e o mapa volta a
  /// enquadrar as praias.
  void mudarCriterios(CriteriosPesquisa criterios) {
    _vista = null;
    _mudar(state.copyWith(criterios: criterios));
    unawaited(_preferencias.guardarCriterios(criterios));
  }

  void mudarOrdem(Ordem ordem) {
    state = state.copyWith(ordem: ordem);
    unawaited(_preferencias.guardarOrdem(ordem));
  }

  void procurarNoutraLocalidade({required bool noutra}) =>
      state = state.copyWith(noutraLocalidade: noutra);

  /// O nome mudou: a localidade escolhida antes deixa de valer.
  void esquecerLocalidade() {
    _pedido++;
    state = state.copyWith(
      localidade: () => null,
      localidades: const [],
      avisoDeLocalidade: () => null,
      ocupado: false,
    );
  }

  /// Procura à volta da pessoa. É o único sítio da pesquisa que usa o GPS.
  Future<FimDaPesquisa> pertoDeMim() async {
    if (state.ocupado) return FimDaPesquisa.aEsperaDaPessoa;
    final pedido = ++_pedido;
    state = state.copyWith(ocupado: true);
    final posicao = await ref.read(posicaoProvider.notifier).pedir();
    if (pedido != _pedido) return FimDaPesquisa.aEsperaDaPessoa;
    if (posicao == null) {
      state = state.copyWith(ocupado: false);
      return FimDaPesquisa.semPosicao;
    }
    return _procurarEm(CentroPesquisa(posicao));
  }

  /// Procura à volta da localidade escrita. Só o nome dela sai do telefone.
  Future<FimDaPesquisa> naLocalidade(String nome) async {
    if (state.ocupado) return FimDaPesquisa.aEsperaDaPessoa;
    if (state.localidade case final localidade?) {
      return escolherLocalidade(localidade);
    }
    if (!daParaProcurar(nome)) return _avisar(AvisoDeLocalidade.semNome);

    final pedido = ++_pedido;
    state = state.copyWith(
      ocupado: true,
      localidades: const [],
      avisoDeLocalidade: () => null,
    );
    final List<Localidade> encontradas;
    try {
      encontradas = await ref.read(tempoRepositorioProvider).localidades(nome);
    } on FalhaDoServico {
      return pedido == _pedido
          ? _avisar(AvisoDeLocalidade.semResposta)
          : FimDaPesquisa.aEsperaDaPessoa;
    }
    if (pedido != _pedido) return FimDaPesquisa.aEsperaDaPessoa;
    switch (encontradas) {
      case []:
        return _avisar(AvisoDeLocalidade.naoEncontrada);
      case [final unica]:
        return escolherLocalidade(unica);
      default:
        state = state.copyWith(localidades: encontradas, ocupado: false);
        return FimDaPesquisa.aEsperaDaPessoa;
    }
  }

  Future<FimDaPesquisa> escolherLocalidade(Localidade localidade) {
    _pedido++;
    state = state.copyWith(
      localidade: () => localidade,
      localidades: const [],
      avisoDeLocalidade: () => null,
      ocupado: true,
    );
    return _procurarEm(
      CentroPesquisa(
        localidade.coordenadas,
        localidade: localidade.nome,
        regiao: localidade.regiao,
      ),
    );
  }

  /// Volta ao formulário, com o raio e os filtros que estavam.
  void nova() {
    _pedido++;
    _vista = null;
    state = state.copyWith(centro: () => null, verMapa: false, ocupado: false);
    unawaited(_preferencias.esquecerSessao());
  }

  /// Troca entre lista e mapa, que volta a enquadrar todas as praias.
  void mudarVista({required bool mapa}) {
    _vista = null;
    _mudar(state.copyWith(verMapa: mapa));
  }

  void escolherDia(DateTime? dia) =>
      _mudar(state.copyWith(diaEscolhido: () => dia));

  /// Só fica guardada: o mapa já mostra o que mostra.
  void guardarVistaDoMapa(VistaDoMapa vista) {
    _vista = vista;
    _guardarSessao();
  }

  Future<FimDaPesquisa> _procurarEm(CentroPesquisa centro) async {
    final pedido = _pedido;
    final CatalogoPraias catalogo;
    try {
      catalogo = await ref.read(catalogoProvider.future);
    } on Object {
      if (pedido == _pedido) state = state.copyWith(ocupado: false);
      rethrow;
    }
    if (pedido != _pedido) return FimDaPesquisa.aEsperaDaPessoa;
    if (pesquisar(catalogo, centro.ponto, state.criterios).isEmpty) {
      state = state.copyWith(ocupado: false);
      return emPortugalContinental(centro.ponto)
          ? FimDaPesquisa.semPraias
          : FimDaPesquisa.foraDoContinente;
    }
    _vista = null;
    _mudar(state.copyWith(centro: () => centro, ocupado: false));
    return FimDaPesquisa.encontrou;
  }

  FimDaPesquisa _avisar(AvisoDeLocalidade aviso) {
    state = state.copyWith(avisoDeLocalidade: () => aviso, ocupado: false);
    return FimDaPesquisa.aEsperaDaPessoa;
  }

  void _mudar(EstadoPesquisa novo) {
    state = novo;
    _guardarSessao();
  }

  void _guardarSessao() {
    final centro = state.centro;
    if (centro == null) return;
    unawaited(
      _preferencias.guardarSessao(
        SessaoPesquisa(
          guardadaEm: _agora(),
          centro: centro,
          verMapa: state.verMapa,
          vista: _vista,
          diaDasSugestoes: state.diaEscolhido,
        ),
      ),
    );
  }
}

/// As praias da pesquisa à vista, por distância.
final resultadosProvider = Provider<List<PraiaEncontrada>>((ref) {
  final (centro, criterios) = ref.watch(
    pesquisaProvider.select((e) => (e.centro, e.criterios)),
  );
  final catalogo = ref.watch(catalogoProvider).value;
  if (centro == null || catalogo == null) return const [];
  return pesquisar(catalogo, centro.ponto, criterios);
});

/// As mesmas praias, pela ordem escolhida.
final resultadosOrdenadosProvider = Provider<List<PraiaEncontrada>>((ref) {
  final (centro, ordem) = ref.watch(
    pesquisaProvider.select((e) => (e.centro, e.ordem)),
  );
  final resultados = ref.watch(resultadosProvider);
  return centro == null ? resultados : ordenar(resultados, ordem, centro.ponto);
});

/// Quantos dias faltam para o dia das sugestões. Um que já passou vale hoje.
final diaDasSugestoesProvider = Provider<int>((ref) {
  final escolhido = ref.watch(pesquisaProvider.select((e) => e.diaEscolhido));
  if (escolhido == null) return 0;
  final dias = diasEntre(ref.watch(hojeProvider), escolhido);
  return dias > 0 && dias < diasDeSugestoes ? dias : 0;
});

/// As melhores praias da pesquisa para o dia escolhido.
///
/// Só saem do telefone as coordenadas das praias candidatas.
final sugestoesProvider = FutureProvider.autoDispose<List<Sugestao>>((
  ref,
) async {
  final resultados = ref.watch(resultadosProvider);
  final raio = ref.watch(pesquisaProvider.select((e) => e.criterios.raioKm));
  final dias = ref.watch(diaDasSugestoesProvider);
  final hoje = ref.watch(hojeProvider);
  if (resultados.length <= resultadosParaSugerir) return const [];
  final candidatas = escolherCandidatas(resultados, raio);
  final tempos = await ref.watch(tempoRepositorioProvider).dasPraias([
    for (final candidata in candidatas) candidata.encontrada.praia.coordenadas,
  ], dia: dias == 0 ? null : somarDias(hoje, dias));
  return escolherSugestoes(candidatas, tempos);
});
