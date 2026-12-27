import 'dart:async';

import 'package:drift/drift.dart';

import '../dominio/catalogo.dart';
import '../dominio/geo.dart';
import '../dominio/praia.dart';
import 'base_dados.dart';
import 'cliente_json.dart';
import 'favoritas_repositorio.dart';
import 'fonte_praias.dart';
import 'leitor_praias.dart';

enum ResultadoDaAtualizacao {
  atualizadas,
  emDia,

  /// Já se verificou há menos de uma hora.
  dispensada,

  /// Sem rede ou com uma lista inválida. Ficou tudo como estava.
  falhou,
}

/// A lista de praias guardada no telefone e a forma de a atualizar.
class PraiasRepositorio {
  PraiasRepositorio(
    this._bd, {
    required this._incluida,
    this._remota = _semRemota,
    this._relogio = DateTime.now,
  });

  static const intervalo = Duration(hours: 1);

  final BaseDados _bd;
  final FontePraias _incluida;

  /// Devolve `null` enquanto não houver onde alojar a lista. Pergunta-se de cada
  /// vez, porque o endereço pode mudar com a app aberta.
  final FontePraias? Function() _remota;
  final DateTime Function() _relogio;

  Future<void> _ultima = Future.value();

  /// As praias guardadas. Na primeira abertura, ou quando a app traz uma lista
  /// nova, guarda antes a que vem com a app.
  Future<CatalogoPraias> carregar() => _umaDeCadaVez(() async {
    final guardadas = await _ler();
    final estado = await _estado();
    try {
      final lista = await _incluida.ler(
        versaoAtual: guardadas.vazio ? null : estado?.versaoIncluida,
      );
      if (lista == null) return guardadas;
      await _trocar(lista.praias, versaoIncluida: lista.versao);
      return CatalogoPraias(lista.praias);
    } on ListaDePraiasInvalida {
      if (guardadas.vazio) rethrow;
      return guardadas;
    }
  });

  /// Procura uma lista mais recente. Com [forcar] não olha à última vez.
  Future<ResultadoDaAtualizacao> atualizar({bool forcar = false}) =>
      _umaDeCadaVez(() async {
        final estado = await _estado();
        final ultima = estado?.verificadaEm;
        if (!forcar && ultima != null) {
          final passou = _relogio().difference(ultima);
          // Se o relógio do telefone andou para trás, verifica-se outra vez.
          if (!passou.isNegative && passou < intervalo) {
            return ResultadoDaAtualizacao.dispensada;
          }
        }
        final remota = _remota();
        final ListaDePraias? lista;
        try {
          lista = remota != null
              ? await remota.ler(versaoAtual: estado?.versaoRemota)
              : await _incluida.ler(versaoAtual: estado?.versaoIncluida);
        } on FalhaDoServico {
          return ResultadoDaAtualizacao.falhou;
        } on ListaDePraiasInvalida {
          return ResultadoDaAtualizacao.falhou;
        }
        if (lista == null) {
          await _gravarEstado(
            EstadoDaListaCompanion(verificadaEm: Value(_relogio())),
          );
          return ResultadoDaAtualizacao.emDia;
        }
        final iguais = (await _ler()).temAsMesmasPraias(
          CatalogoPraias(lista.praias),
        );
        await _trocar(
          lista.praias,
          versaoIncluida: remota != null
              ? estado?.versaoIncluida
              : lista.versao,
          versaoRemota: remota != null ? lista.versao : null,
          verificadaEm: _relogio(),
        );
        return iguais
            ? ResultadoDaAtualizacao.emDia
            : ResultadoDaAtualizacao.atualizadas;
      });

  /// Volta à lista que vem com a app. Não precisa de internet.
  Future<void> repor() => _umaDeCadaVez(() async {
    final lista = (await _incluida.ler())!;
    await _trocar(lista.praias, versaoIncluida: lista.versao);
  });

  Stream<DateTime?> observarVerificacao() => _bd
      .select(_bd.estadoDaLista)
      .watchSingleOrNull()
      .map((estado) => estado?.verificadaEm?.toLocal());

  Future<CatalogoPraias> _ler() async {
    final linhas = await (_bd.select(
      _bd.praias,
    )..orderBy([(p) => OrderingTerm.asc(p.id)])).get();
    return CatalogoPraias(linhas.map(_dePraia));
  }

  Future<LinhaEstado?> _estado() =>
      _bd.select(_bd.estadoDaLista).getSingleOrNull();

  Future<void> _gravarEstado(EstadoDaListaCompanion estado) => _bd
      .into(_bd.estadoDaLista)
      .insertOnConflictUpdate(estado.copyWith(id: const Value(1)));

  /// Troca a lista, a versão e os valores das favoritas de uma só vez. Se algo
  /// falhar a meio, fica tudo como estava.
  Future<void> _trocar(
    List<Praia> praias, {
    String? versaoIncluida,
    String? versaoRemota,
    DateTime? verificadaEm,
  }) => _bd.transaction(() async {
    await _bd.delete(_bd.praias).go();
    await _bd.batch(
      (lote) => lote.insertAll(_bd.praias, praias.map(_paraLinha)),
    );
    await _atualizarFavoritas(CatalogoPraias(praias));
    await _gravarEstado(
      EstadoDaListaCompanion(
        versaoIncluida: Value(versaoIncluida),
        versaoRemota: Value(versaoRemota),
        verificadaEm: Value(verificadaEm),
      ),
    );
  });

  /// As favoritas ganham os valores novos. Uma que já não esteja na lista fica
  /// como estava e nunca é apagada.
  Future<void> _atualizarFavoritas(CatalogoPraias catalogo) async {
    for (final linha in await _bd.select(_bd.favoritas).get()) {
      final praia = linha.paraFavorita().praiaEm(catalogo);
      if (praia == null) continue;
      await (_bd.update(
        _bd.favoritas,
      )..where((f) => f.id.equals(linha.id))).write(
        FavoritasCompanion(
          tipo: Value(praia.tipo),
          rating: Value(praia.rating),
          votos: Value(praia.votos),
          beachScore: Value(praia.beachScore),
        ),
      );
    }
  }

  /// Uma leitura e uma troca ao mesmo tempo podiam misturar duas listas.
  Future<T> _umaDeCadaVez<T>(Future<T> Function() tarefa) {
    final anterior = _ultima;
    final acabou = Completer<void>();
    _ultima = acabou.future;
    return anterior.then((_) => tarefa()).whenComplete(acabou.complete);
  }

  static FontePraias? _semRemota() => null;

  static Praia _dePraia(LinhaPraia linha) => Praia(
    id: linha.id,
    nome: linha.nome,
    coordenadas: Coordenadas(linha.latitude, linha.longitude),
    tipo: linha.tipo,
    classeDeQualidade: linha.classeDeQualidade,
    rating: linha.rating,
    votos: linha.votos,
    placeId: linha.placeId,
    beachScore: linha.beachScore,
    porConfirmar: linha.porConfirmar,
  );

  static PraiasCompanion _paraLinha(Praia praia) => PraiasCompanion.insert(
    id: Value(praia.id),
    nome: praia.nome,
    latitude: praia.coordenadas.latitude,
    longitude: praia.coordenadas.longitude,
    tipo: praia.tipo,
    classeDeQualidade: praia.classeDeQualidade,
    rating: praia.rating,
    votos: praia.votos,
    placeId: praia.placeId,
    beachScore: praia.beachScore,
    porConfirmar: praia.porConfirmar,
  );
}
