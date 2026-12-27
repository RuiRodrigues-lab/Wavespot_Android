import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/cabecalho.dart';
import '../../componentes/com_catalogo.dart';
import '../../estado/pesquisa.dart';
import '../../l10n/gerado/app_localizations.dart';
import 'formulario.dart';
import 'resultados.dart';

/// Procurar praias: primeiro o formulário, depois os resultados.
class PesquisarEcra extends ConsumerWidget {
  const PesquisarEcra({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emResultados = ref.watch(
      pesquisaProvider.select((e) => e.emResultados),
    );
    return PopScope(
      // Nos resultados, voltar atrás é voltar ao formulário.
      canPop: !emResultados,
      onPopInvokedWithResult: (saiu, _) {
        if (!saiu) ref.read(pesquisaProvider.notifier).nova();
      },
      child: Scaffold(
        appBar: Cabecalho(AppLocalizations.of(context).pesquisarPraias),
        body: ComCatalogo(
          construir: (context, catalogo) =>
              emResultados ? const Resultados() : Formulario(catalogo),
        ),
      ),
    );
  }
}
