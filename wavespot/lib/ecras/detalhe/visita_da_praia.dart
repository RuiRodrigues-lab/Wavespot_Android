import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/cartao.dart';
import '../../componentes/confirmar.dart';
import '../../componentes/linhas.dart';
import '../../dominio/dias.dart';
import '../../dominio/guardadas.dart';
import '../../dominio/praia.dart';
import '../../estado/dependencias.dart';
import '../../estado/guardadas.dart';
import '../../estado/hoje.dart';
import '../../estado/mensagens.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../tema/cores.dart';
import '../../tema/letra.dart';
import '../../tema/tema.dart';
import '../../textos/comuns.dart';

/// A visita da pessoa: um botão, o formulário ou o que ficou guardado.
class VisitaDaPraia extends ConsumerStatefulWidget {
  const VisitaDaPraia(this.praia, {super.key});

  final Praia praia;

  @override
  ConsumerState<VisitaDaPraia> createState() => _VisitaDaPraiaState();
}

class _VisitaDaPraiaState extends ConsumerState<VisitaDaPraia> {
  bool _aEditar = false;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final visita = ref.watch(visitaProvider(widget.praia));
    if (_aEditar) {
      return _Formulario(
        praia: widget.praia,
        visita: visita,
        aoFechar: () => setState(() => _aEditar = false),
      );
    }
    void editar() => setState(() => _aEditar = true);
    if (visita == null) {
      return OutlinedButton(
        onPressed: editar,
        child: Text(textos.jaVisiteiEstaPraia),
      );
    }
    return Cartao(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: TituloDeCartao(
                  textos.visitadaEm(dataCompleta(visita.data)),
                ),
              ),
              TextButton(onPressed: editar, child: Text(textos.editar)),
            ],
          ),
          if (visita.nota.isNotEmpty) Text(visita.nota, style: Letra.corpo),
        ],
      ),
    );
  }
}

class _Formulario extends ConsumerStatefulWidget {
  const _Formulario({
    required this.praia,
    required this.visita,
    required this.aoFechar,
  });

  final Praia praia;
  final Visita? visita;
  final VoidCallback aoFechar;

  @override
  ConsumerState<_Formulario> createState() => _FormularioState();
}

class _FormularioState extends ConsumerState<_Formulario> {
  late DateTime _data;
  late final TextEditingController _nota;
  bool _aGuardar = false;

  @override
  void initState() {
    super.initState();
    _data = widget.visita?.data ?? ref.read(hojeProvider);
    _nota = TextEditingController(text: widget.visita?.nota);
  }

  @override
  void dispose() {
    _nota.dispose();
    super.dispose();
  }

  Future<void> _escolherData() async {
    // O calendário só deixa escolher até hoje.
    final hoje = ref.read(hojeProvider);
    final escolhida = await showDatePicker(
      context: context,
      initialDate: _data.isAfter(hoje) ? hoje : _data,
      firstDate: DateTime.utc(1950),
      lastDate: hoje,
      locale: Localizations.localeOf(context),
    );
    if (escolhida != null && mounted) {
      setState(() => _data = diaDe(escolhida));
    }
  }

  /// Faz uma alteração de cada vez e diz como correu.
  Future<void> _alterar(Future<void> alteracao, String sucesso) async {
    final textos = AppLocalizations.of(context);
    final mensagens = ref.read(mensagemProvider.notifier);
    setState(() => _aGuardar = true);
    try {
      await alteracao;
      mensagens.mostrar(sucesso, TipoDeMensagem.sucesso);
      if (mounted) widget.aoFechar();
    } on Exception {
      mensagens.mostrar(
        textos.naoFoiPossivelGuardarAAlteracaoTenteDe,
        TipoDeMensagem.erro,
      );
      if (mounted) setState(() => _aGuardar = false);
    }
  }

  void _guardar() {
    final textos = AppLocalizations.of(context);
    if (_data.isAfter(ref.read(hojeProvider))) {
      ref
          .read(mensagemProvider.notifier)
          .mostrar(textos.escolhaADataDaVisitaNaoPodeSer, TipoDeMensagem.aviso);
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    _alterar(
      ref
          .read(visitasRepositorioProvider)
          .guardar(
            Visita.aPraia(
              widget.praia,
              data: _data,
              nota: _nota.text.trim(),
              id: widget.visita?.id,
            ),
          ),
      textos.visitaGuardada,
    );
  }

  Future<void> _remover(Visita visita) async {
    final textos = AppLocalizations.of(context);
    final sim = await confirmar(
      context,
      pergunta: textos.removerEstaVisitaEANota,
      acao: textos.remover,
    );
    if (!sim || !mounted) return;
    await _alterar(
      ref.read(visitasRepositorioProvider).remover(visita),
      textos.visitaRemovida,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final visita = widget.visita;
    return Cartao(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TituloDeCartao(textos.aMinhaVisita),
          const SizedBox(height: 12),
          ExcludeSemantics(child: Text(textos.data, style: Letra.legenda)),
          const SizedBox(height: 4),
          Semantics(
            button: true,
            label: textos.data,
            child: InkWell(
              onTap: _escolherData,
              borderRadius: Cantos.campo,
              child: InputDecorator(
                decoration: const InputDecoration(
                  suffixIcon: Icon(Icons.calendar_today, size: 20),
                ),
                child: Text(
                  dataCompleta(_data),
                  style: const TextStyle(fontSize: 16, letterSpacing: 0),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          ExcludeSemantics(
            child: Text(textos.notaOpcional, style: Letra.legenda),
          ),
          const SizedBox(height: 4),
          Semantics(
            label: textos.notaOpcional,
            child: TextField(
              controller: _nota,
              maxLength: tamanhoMaximoDaNota,
              minLines: 3,
              maxLines: 6,
              textCapitalization: TextCapitalization.sentences,
              style: const TextStyle(fontSize: 16, letterSpacing: 0),
              decoration: InputDecoration(
                hintText: textos.estacionamentoBarAguaFria,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _aGuardar ? null : widget.aoFechar,
                  child: Text(textos.cancelar),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton(
                  onPressed: _aGuardar ? null : _guardar,
                  child: Text(textos.guardar),
                ),
              ),
            ],
          ),
          if (visita != null)
            TextButton(
              style: TextButton.styleFrom(foregroundColor: Cores.erro),
              onPressed: _aGuardar ? null : () => _remover(visita),
              child: Text(textos.removerVisita),
            ),
        ],
      ),
    );
  }
}
