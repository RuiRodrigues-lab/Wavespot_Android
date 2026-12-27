import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../estado/mensagens.dart';
import '../l10n/gerado/app_localizations.dart';
import '../tema/cores.dart';
import '../tema/letra.dart';
import '../tema/tema.dart';

/// Mostra as mensagens curtas no topo do ecrã, por cima de tudo.
class FaixaDeMensagens extends ConsumerStatefulWidget {
  const FaixaDeMensagens({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<FaixaDeMensagens> createState() => _FaixaDeMensagensState();
}

class _FaixaDeMensagensState extends ConsumerState<FaixaDeMensagens> {
  Timer? _fim;

  @override
  void dispose() {
    _fim?.cancel();
    super.dispose();
  }

  /// O tempo para a ler, conforme o tamanho.
  static Duration _duracao(Mensagem mensagem) =>
      Duration(milliseconds: 3000 + mensagem.texto.length * 45);

  @override
  Widget build(BuildContext context) {
    ref.listen(mensagemProvider, (_, mensagem) {
      _fim?.cancel();
      if (mensagem != null) {
        _fim = Timer(_duracao(mensagem), () {
          ref.read(mensagemProvider.notifier).fechar();
        });
      }
    });
    final mensagem = ref.watch(mensagemProvider);
    return Stack(
      children: [
        widget.child,
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            bottom: false,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: mensagem == null
                  ? const SizedBox(width: double.infinity)
                  : _Faixa(mensagem, key: ObjectKey(mensagem)),
            ),
          ),
        ),
      ],
    );
  }
}

class _Faixa extends ConsumerWidget {
  const _Faixa(this.mensagem, {super.key});

  final Mensagem mensagem;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (fundo, cor, icone) = switch (mensagem.tipo) {
      TipoDeMensagem.sucesso => (
        Cores.sucesso,
        Cores.cartao,
        Icons.check_circle_outline,
      ),
      TipoDeMensagem.erro => (Cores.erro, Cores.cartao, Icons.error_outline),
      TipoDeMensagem.aviso => (
        Cores.avisoFundo,
        Cores.avisoTexto,
        Icons.warning_amber,
      ),
      TipoDeMensagem.informacao => (
        Cores.visitaFundo,
        Cores.visitaTexto,
        Icons.info_outline,
      ),
    };
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Semantics(
        container: true,
        liveRegion: true,
        child: Material(
          color: fundo,
          elevation: 4,
          borderRadius: Cantos.cartao,
          child: Row(
            children: [
              const SizedBox(width: 14),
              Icon(icone, color: cor),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    mensagem.texto,
                    style: Letra.corpoForte.copyWith(color: cor),
                  ),
                ),
              ),
              IconButton(
                onPressed: ref.read(mensagemProvider.notifier).fechar,
                color: cor,
                icon: Icon(
                  Icons.close,
                  semanticLabel: AppLocalizations.of(context).fechar,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
