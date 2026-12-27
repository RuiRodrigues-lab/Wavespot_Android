import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../dominio/geo.dart';

/// Endereço de um ponto no Google Maps, com o ponto decimal em todas as línguas.
Uri enderecoNoGoogleMaps(Coordenadas ponto) => Uri.parse(
  'https://www.google.com/maps?q=${ponto.latitude},${ponto.longitude}',
);

/// Abre endereços fora do WaveSpot.
abstract interface class OutrasApps {
  /// Devolve `false` se o telefone não tiver com que abrir.
  Future<bool> abrir(Uri endereco);
}

class OutrasAppsDoTelefone implements OutrasApps {
  const OutrasAppsDoTelefone();

  @override
  Future<bool> abrir(Uri endereco) async {
    try {
      return await launchUrl(endereco, mode: LaunchMode.externalApplication);
    } on PlatformException {
      return false;
    }
  }
}

final siteDoOpenMeteo = Uri.parse('https://open-meteo.com/');
