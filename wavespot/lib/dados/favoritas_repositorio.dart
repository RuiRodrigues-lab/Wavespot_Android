import 'package:collection/collection.dart';

import '../dominio/geo.dart';
import '../dominio/guardadas.dart';
import '../dominio/praia.dart';
import '../dominio/procura_nome.dart';
import 'base_dados.dart';

extension FavoritaDaLinha on LinhaFavorita {
  Favorita paraFavorita() => Favorita(
    id: id,
    nome: nome,
    coordenadas: Coordenadas(latitude, longitude),
    tipo: tipo,
    rating: rating,
    votos: votos,
    beachScore: beachScore,
  );
}

class FavoritasRepositorio {
  const FavoritasRepositorio(this._bd);

  final BaseDados _bd;

  /// As favoritas por ordem alfabética, sempre que mudam.
  Stream<List<Favorita>> observar() => _bd
      .select(_bd.favoritas)
      .watch()
      .map(
        (linhas) => linhas
            .map((linha) => linha.paraFavorita())
            .sorted((a, b) => compararNomes(a.nome, b.nome)),
      );

  /// Junta as [praias] que ainda não são favoritas e devolve quantas juntou.
  Future<int> adicionar(Iterable<Praia> praias) =>
      _juntar(praias.map(Favorita.dePraia));

  /// Volta a pôr uma favorita acabada de remover.
  Future<void> repor(Favorita favorita) => _juntar([favorita]);

  Future<void> remover(Favorita favorita) =>
      (_bd.delete(_bd.favoritas)..where((f) => f.id.equals(favorita.id!))).go();

  /// Muda o estado da [praia] e devolve `true` se passou a ser favorita.
  Future<bool> alternar(Praia praia) => _bd.transaction(() async {
    final atuais = await _ler();
    final iguais = atuais.where((f) => f.ehDe(praia)).toList();
    if (iguais.isEmpty) {
      await adicionar([praia]);
      return true;
    }
    for (final favorita in iguais) {
      await remover(favorita);
    }
    return false;
  });

  Future<int> _juntar(Iterable<Favorita> novas) => _bd.transaction(() async {
    final atuais = await _ler();
    var juntas = 0;
    for (final nova in novas) {
      if (atuais.any((atual) => atual.ehAMesmaQue(nova))) continue;
      await _bd
          .into(_bd.favoritas)
          .insert(
            FavoritasCompanion.insert(
              nome: nova.nome,
              latitude: nova.coordenadas.latitude,
              longitude: nova.coordenadas.longitude,
              tipo: nova.tipo,
              rating: nova.rating,
              votos: nova.votos,
              beachScore: nova.beachScore,
            ),
          );
      atuais.add(nova);
      juntas++;
    }
    return juntas;
  });

  Future<List<Favorita>> _ler() async => [
    for (final linha in await _bd.select(_bd.favoritas).get())
      linha.paraFavorita(),
  ];
}
