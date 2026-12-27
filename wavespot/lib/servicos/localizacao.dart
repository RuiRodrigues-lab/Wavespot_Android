import 'dart:async';

import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';

import '../dominio/geo.dart';

/// Diz onde está a pessoa.
abstract interface class Localizacao {
  /// Pede a posição e, se for preciso, a permissão. Só se chama quando a
  /// pessoa toca num botão que precisa dela.
  ///
  /// Devolve `null` se o GPS estiver desligado, a permissão for recusada ou a
  /// posição demorar demais.
  Future<Coordenadas?> pedir();

  /// O mesmo, mas sem nunca pedir a permissão.
  Future<Coordenadas?> lerSePermitido();
}

class LocalizacaoDoTelefone implements Localizacao {
  const LocalizacaoDoTelefone();

  static const _espera = Duration(seconds: 15);
  static const _validade = Duration(seconds: 60);

  @override
  Future<Coordenadas?> pedir() => _ler(podePedir: true);

  @override
  Future<Coordenadas?> lerSePermitido() => _ler(podePedir: false);

  Future<Coordenadas?> _ler({required bool podePedir}) async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) return null;
      var permissao = await Geolocator.checkPermission();
      if (podePedir && permissao == LocationPermission.denied) {
        permissao = await Geolocator.requestPermission();
      }
      if (permissao != LocationPermission.whileInUse &&
          permissao != LocationPermission.always) {
        return null;
      }
      final posicao =
          await _recente() ??
          await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(timeLimit: _espera),
          );
      final ponto = Coordenadas(posicao.latitude, posicao.longitude);
      return ponto.saoValidas ? ponto : null;
    } on TimeoutException {
      return null;
    } on LocationServiceDisabledException {
      return null;
    } on PermissionDeniedException {
      return null;
    } on PermissionRequestInProgressException {
      return null;
    } on PositionUpdateException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  static Future<Position?> _recente() async {
    final ultima = await Geolocator.getLastKnownPosition();
    if (ultima == null) return null;
    final idade = DateTime.now().difference(ultima.timestamp);
    return !idade.isNegative && idade <= _validade ? ultima : null;
  }
}
