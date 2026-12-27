import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'cores.dart';
import 'letra.dart';

/// Cantos arredondados.
abstract final class Cantos {
  static const cartao = BorderRadius.all(Radius.circular(12));
  static const imagem = BorderRadius.all(Radius.circular(16));
  static const campo = BorderRadius.all(Radius.circular(10));
  static const pequeno = BorderRadius.all(Radius.circular(8));
}

/// Margem lateral dos ecrãs e dos cartões.
const double margem = 16;

/// Lado mínimo do que se toca.
const double ladoDoToque = 48;

/// O único tema da app: claro, com cartões brancos, borda fina e sem sombra.
ThemeData temaClaro() {
  const esquema = ColorScheme.light(
    primary: Cores.primaria,
    onPrimary: Cores.cartao,
    secondary: Cores.primaria,
    onSecondary: Cores.cartao,
    error: Cores.erro,
    onError: Cores.cartao,
    surface: Cores.cartao,
    onSurface: Cores.texto,
    onSurfaceVariant: Cores.textoSecundario,
    outline: Cores.textoSecundario,
    outlineVariant: Cores.borda,
    surfaceTint: Color(0x00000000),
  );
  const tamanhoDoBotao = Size(ladoDoToque, ladoDoToque);
  const margemDoBotao = EdgeInsets.symmetric(horizontal: 20, vertical: 10);
  // Estes estilos substituem os do Material em vez de se juntarem a eles, por
  // isso têm de trazer a letra do sistema.
  final base = ThemeData(brightness: Brightness.light).textTheme.bodyMedium!;
  final letraDoBotao = base.merge(
    const TextStyle(
      fontSize: 16,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    ),
  );

  OutlineInputBorder contorno(Color cor, [double largura = 1]) =>
      OutlineInputBorder(
        borderRadius: Cantos.campo,
        borderSide: BorderSide(color: cor, width: largura),
      );

  return ThemeData(
    brightness: Brightness.light,
    colorScheme: esquema,
    scaffoldBackgroundColor: Cores.fundo,
    splashFactory: InkRipple.splashFactory,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(
        fontSize: 16,
        height: 1.5,
        letterSpacing: 0,
        color: Cores.texto,
      ),
      bodyMedium: Letra.corpo,
      bodySmall: Letra.nota,
      titleMedium: Letra.titulo,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Cores.cartao,
      foregroundColor: Cores.primaria,
      surfaceTintColor: const Color(0x00000000),
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: base.merge(Letra.cabecalho),
      shape: const Border(bottom: BorderSide(color: Cores.borda)),
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: tamanhoDoBotao,
        padding: margemDoBotao,
        shape: const StadiumBorder(),
        textStyle: letraDoBotao,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: tamanhoDoBotao,
        padding: margemDoBotao,
        backgroundColor: Cores.cartao,
        shape: const StadiumBorder(),
        side: const BorderSide(color: Cores.primaria),
        textStyle: letraDoBotao,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: tamanhoDoBotao,
        textStyle: base.merge(Letra.corpoForte),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Cores.cartao,
      hintStyle: const TextStyle(fontSize: 16, color: Cores.textoSecundario),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      enabledBorder: contorno(const Color(0xffa1a1aa)),
      focusedBorder: contorno(Cores.primaria, 2),
      border: contorno(const Color(0xffa1a1aa)),
    ),
    sliderTheme: const SliderThemeData(
      trackHeight: 4,
      inactiveTrackColor: Color(0xffa1a1aa),
      thumbColor: Cores.cartao,
      showValueIndicator: ShowValueIndicator.never,
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (estados) => estados.contains(WidgetState.selected)
            ? Cores.primaria
            : Cores.cartao,
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: Cores.borda,
      thickness: 1,
      space: 1,
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: Cores.cartao,
      shape: RoundedRectangleBorder(borderRadius: Cantos.imagem),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: Cores.primaria,
    ),
  );
}
