import 'package:meta/meta.dart';

import 'geo.dart';
import 'procura_nome.dart';

const _maximoDeLocalidades = 6;

/// Uma localidade à volta da qual se pode procurar.
@immutable
class Localidade {
  const Localidade({
    required this.nome,
    required this.regiao,
    required this.coordenadas,
  });

  final String nome;

  /// Concelho e distrito, em português.
  final String regiao;
  final Coordenadas coordenadas;

  @override
  bool operator ==(Object other) =>
      other is Localidade &&
      other.nome == nome &&
      other.regiao == regiao &&
      other.coordenadas == coordenadas;

  @override
  int get hashCode => Object.hash(nome, regiao, coordenadas);
}

/// Um resultado do serviço de localidades, antes de escolher os que servem.
@immutable
class LugarEncontrado {
  const LugarEncontrado({
    required this.nome,
    required this.codigo,
    required this.coordenadas,
    this.distrito,
    this.concelho,
  });

  final String nome;

  /// `feature_code` do GeoNames: PPL é povoação, ISL ilha e ADM concelho.
  final String codigo;
  final Coordenadas coordenadas;
  final String? distrito;
  final String? concelho;
}

final _servem = RegExp('^(PPL|ISL|ADM)');

/// Escolhe as localidades a mostrar: sem aeroportos, parques nem hotéis.
///
/// Se alguma tiver exatamente o nome escrito, ficam só essas: com "Porto" os
/// parecidos, como Portomar, só atrapalham.
List<Localidade> escolherLocalidades(
  List<LugarEncontrado> lugares,
  String procurado,
) {
  final servem = lugares.where((l) => _servem.hasMatch(l.codigo)).toList();
  final nome = simplificar(procurado.trim());
  final exatos = servem.where((l) => simplificar(l.nome.trim()) == nome);
  final vistas = <(String, String)>{};
  final localidades = <Localidade>[];
  for (final lugar in exatos.isNotEmpty ? exatos : servem) {
    final regiao = <String>{
      for (final parte in [lugar.concelho, lugar.distrito])
        if (parte != null && parte.isNotEmpty && parte != lugar.nome) parte,
    }.join(', ');
    if (!vistas.add((lugar.nome, regiao))) continue;
    localidades.add(
      Localidade(
        nome: lugar.nome,
        regiao: regiao,
        coordenadas: lugar.coordenadas,
      ),
    );
  }
  return localidades.take(_maximoDeLocalidades).toList();
}
