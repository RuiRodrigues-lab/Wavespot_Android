import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/dias.dart';
import 'dependencias.dart';

/// O dia de hoje. Muda quando a app dá conta de que passou a meia-noite, e o
/// que depende dele volta a ser pedido.
final hojeProvider = NotifierProvider<HojeNotifier, DateTime>(HojeNotifier.new);

class HojeNotifier extends Notifier<DateTime> {
  @override
  DateTime build() => _hoje();

  void acertar() => state = _hoje();

  DateTime _hoje() => diaDe(ref.read(relogioProvider)());
}
