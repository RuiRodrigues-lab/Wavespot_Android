import 'dart:math' as math;

import 'package:meta/meta.dart';

/// Um ponto no mapa, em graus.
@immutable
class Coordenadas {
  const Coordenadas(this.latitude, this.longitude);

  final double latitude;
  final double longitude;

  /// Verdadeiro para um ponto que existe e que não é o (0, 0) dos dados em falta.
  bool get saoValidas =>
      latitude.isFinite &&
      longitude.isFinite &&
      latitude != 0 &&
      longitude != 0 &&
      latitude.abs() <= 90 &&
      longitude.abs() <= 180;

  /// Se os dois pontos estão a menos de [folga] graus em cada eixo.
  bool pertoDe(Coordenadas outras, double folga) =>
      (latitude - outras.latitude).abs() < folga &&
      (longitude - outras.longitude).abs() < folga;

  @override
  bool operator ==(Object other) =>
      other is Coordenadas &&
      other.latitude == latitude &&
      other.longitude == longitude;

  @override
  int get hashCode => Object.hash(latitude, longitude);

  @override
  String toString() => '$latitude,$longitude';
}

const _kmPorGrauDeLatitude = 111.32;
const _kmPorGrauDeLongitude = 87.0;

/// Distância em km ao quadrado. Chega para comparar e evita a raiz.
double distanciaAoQuadrado(Coordenadas a, Coordenadas b) {
  final norte = (a.latitude - b.latitude) * _kmPorGrauDeLatitude;
  final este = (a.longitude - b.longitude) * _kmPorGrauDeLongitude;
  return norte * norte + este * este;
}

/// Distância em km, com a aproximação plana do WaveSpot para Portugal.
///
/// Não é a de Haversine de propósito: os totais das pesquisas dependem desta.
double distanciaKm(Coordenadas a, Coordenadas b) =>
    math.sqrt(distanciaAoQuadrado(a, b));

/// Se o ponto fica em Portugal continental, com uma pequena margem.
bool emPortugalContinental(Coordenadas ponto) =>
    ponto.latitude >= 36.2 &&
    ponto.latitude <= 42.9 &&
    ponto.longitude >= -10.5 &&
    ponto.longitude <= -5.2;
