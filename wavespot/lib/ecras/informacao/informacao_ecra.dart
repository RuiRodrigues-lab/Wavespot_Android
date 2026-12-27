import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/cabecalho.dart';
import '../../componentes/cartao.dart';
import '../../componentes/confirmar.dart';
import '../../componentes/ir_para_a_pesquisa.dart';
import '../../componentes/linhas.dart';
import '../../componentes/segmentado.dart';
import '../../dados/praias_repositorio.dart';
import '../../estado/catalogo.dart';
import '../../estado/dependencias.dart';
import '../../estado/guardadas.dart';
import '../../estado/lingua.dart';
import '../../estado/mensagens.dart';
import '../../estado/pesquisa.dart';
import '../../estado/posicao.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../l10n/lingua.dart';
import '../../tema/cores.dart';
import '../../tema/tema.dart';
import '../../textos/comuns.dart';
import '../../textos/tempo.dart';
import 'fontes_e_projeto.dart';

/// A língua, o que está guardado no telefone, as fontes e o projeto.
class InformacaoEcra extends StatelessWidget {
  const InformacaoEcra({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: Cabecalho(
      AppLocalizations.of(context).informacao,
      aDireita: const IrParaAPesquisa(),
    ),
    body: ListView(
      padding: const EdgeInsets.all(margem),
      children: const [
        _EscolhaDaLingua(),
        SizedBox(height: 16),
        _NesteTelefone(),
        SizedBox(height: 24),
        _Manutencao(),
        SizedBox(height: 24),
        FontesDosDados(),
        SizedBox(height: 16),
        SobreOProjeto(),
      ],
    ),
  );
}

class _EscolhaDaLingua extends ConsumerWidget {
  const _EscolhaDaLingua();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    return Cartao(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TituloDeCartao(textos.lingua),
          const SizedBox(height: 12),
          Segmentado(
            descricao: textos.lingua,
            opcoes: [for (final lingua in Lingua.values) (lingua, lingua.nome)],
            escolhida: ref.watch(linguaProvider),
            aoEscolher: ref.read(linguaProvider.notifier).escolher,
          ),
        ],
      ),
    );
  }
}

class _NesteTelefone extends ConsumerWidget {
  const _NesteTelefone();

  static const _aLer = '…';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final catalogo = ref.watch(catalogoProvider).value;
    final favoritas = ref.watch(favoritasProvider).value;
    final visitas = ref.watch(visitasProvider).value;
    final verificada = switch (ref.watch(ultimaVerificacaoProvider)) {
      AsyncData(value: final quando?) =>
        '${dataCompleta(quando.toLocal())} '
            '${textos.horaEMinutos(quando.toLocal())}',
      AsyncData() => textos.aindaNao,
      _ => _aLer,
    };
    return CartaoDeLinhas(
      titulo: textos.nesteTelefone,
      linhas: [
        LinhaDeDados(
          textos.praiasGuardadas,
          '${catalogo?.praias.length ?? _aLer}',
        ),
        LinhaDeDados(textos.ultimaVerificacao, verificada),
        LinhaDeDados(textos.favoritas, '${favoritas?.length ?? _aLer}'),
        LinhaDeDados(textos.praiasVisitadas, '${visitas?.length ?? _aLer}'),
        if (catalogo != null && catalogo.porConfirmar > 0)
          LinhaDeDados(
            textos.avaliacoesPorConfirmar,
            textos.totalPraias(catalogo.porConfirmar),
          ),
      ],
    );
  }
}

/// Atualizar a lista de praias e o Reset.
class _Manutencao extends ConsumerStatefulWidget {
  const _Manutencao();

  @override
  ConsumerState<_Manutencao> createState() => _ManutencaoState();
}

class _ManutencaoState extends ConsumerState<_Manutencao> {
  bool _ocupado = false;

  /// Faz uma coisa de cada vez. [trabalho] devolve a mensagem final.
  Future<void> _fazer(
    Future<(String, TipoDeMensagem)> Function() trabalho,
  ) async {
    final textos = AppLocalizations.of(context);
    final mensagens = ref.read(mensagemProvider.notifier);
    setState(() => _ocupado = true);
    try {
      final (texto, tipo) = await trabalho();
      mensagens.mostrar(texto, tipo);
    } on Exception {
      mensagens.mostrar(
        textos.naoFoiPossivelAtualizarAsPraiasOsDados,
        TipoDeMensagem.erro,
      );
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  Future<void> _atualizar() {
    final textos = AppLocalizations.of(context);
    final semRede = ref.read(semRedeProvider).value ?? false;
    return _fazer(() async {
      final resultado = await ref
          .read(catalogoProvider.notifier)
          .atualizar(forcar: true);
      return switch (resultado) {
        ResultadoDaAtualizacao.atualizadas => (
          textos.praiasAtualizadas,
          TipoDeMensagem.sucesso,
        ),
        ResultadoDaAtualizacao.emDia || ResultadoDaAtualizacao.dispensada => (
          textos.asPraiasJaEstavamEmDia,
          TipoDeMensagem.sucesso,
        ),
        ResultadoDaAtualizacao.falhou => (
          semRede
              ? textos.semLigacaoAInternetLigueSeARede
              : textos.naoFoiPossivelAtualizarAsPraiasOsDados,
          TipoDeMensagem.erro,
        ),
      };
    });
  }

  Future<void> _repor() async {
    final textos = AppLocalizations.of(context);
    final sim = await confirmar(
      context,
      pergunta: textos.confirmarReset,
      acao: textos.reset,
    );
    if (!sim || !mounted) return;
    await _fazer(() async {
      final posicao = ref.read(posicaoProvider.notifier);
      ref.read(pesquisaProvider.notifier).nova();
      await ref.read(catalogoProvider.notifier).repor();
      await posicao.esquecer();
      return (textos.resetFeito, TipoDeMensagem.sucesso);
    });
  }

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    if (_ocupado) {
      return SizedBox(
        height: 108,
        child: Center(
          child: CircularProgressIndicator(semanticsLabel: textos.aCarregar),
        ),
      );
    }
    return Column(
      children: [
        FilledButton(
          onPressed: _atualizar,
          child: Text(textos.atualizarPraias),
        ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: _repor,
          style: FilledButton.styleFrom(backgroundColor: Cores.erro),
          child: Text(textos.reset),
        ),
      ],
    );
  }
}
