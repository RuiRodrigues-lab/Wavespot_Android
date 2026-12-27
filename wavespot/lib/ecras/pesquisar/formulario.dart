import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/caixas.dart';
import '../../componentes/segmentado.dart';
import '../../dominio/catalogo.dart';
import '../../dominio/localidades.dart';
import '../../dominio/pesquisa.dart';
import '../../dominio/procura_nome.dart';
import '../../estado/mensagens.dart';
import '../../estado/pesquisa.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../tema/cores.dart';
import '../../tema/letra.dart';
import '../../tema/tema.dart';
import '../../textos/praias.dart';
import 'filtros_do_formulario.dart';
import 'procura_por_nome.dart';

/// Onde, a que distância e que praias procurar. Com duas letras no campo do
/// nome, os resultados tomam o lugar do resto.
class Formulario extends ConsumerStatefulWidget {
  const Formulario(this.catalogo, {super.key});

  final CatalogoPraias catalogo;

  @override
  ConsumerState<Formulario> createState() => _FormularioState();
}

class _FormularioState extends ConsumerState<Formulario> {
  final _nome = TextEditingController();
  final _deslize = ScrollController();
  late final TextEditingController _localidade;

  PesquisaNotifier get _pesquisa => ref.read(pesquisaProvider.notifier);

  @override
  void initState() {
    super.initState();
    _localidade = TextEditingController(
      text: ref.read(pesquisaProvider).localidade?.nome,
    );
  }

  @override
  void dispose() {
    _nome.dispose();
    _localidade.dispose();
    _deslize.dispose();
    super.dispose();
  }

  Future<void> _localizar() {
    FocusManager.instance.primaryFocus?.unfocus();
    return _concluir(
      ref.read(pesquisaProvider).noutraLocalidade
          ? _pesquisa.naLocalidade(_localidade.text)
          : _pesquisa.pertoDeMim(),
    );
  }

  Future<void> _escolher(Localidade localidade) {
    _localidade.text = localidade.nome;
    return _concluir(_pesquisa.escolherLocalidade(localidade));
  }

  Future<void> _concluir(Future<FimDaPesquisa> pesquisa) async {
    final textos = AppLocalizations.of(context);
    final mensagens = ref.read(mensagemProvider.notifier);
    final fim = await pesquisa;
    if (!mounted) return;
    final estado = ref.read(pesquisaProvider);
    final texto = switch (fim) {
      FimDaPesquisa.encontrou || FimDaPesquisa.aEsperaDaPessoa => null,
      FimDaPesquisa.semPraias => textos.semResultados(
        estado.criterios,
        local: estado.noutraLocalidade ? estado.localidade?.nome : null,
      ),
      FimDaPesquisa.foraDoContinente =>
        textos.aAppSoTemPraiasDePortugalContinental,
      FimDaPesquisa.semPosicao => textos.naoFoiPossivelSaberOndeEstaLigueA,
    };
    if (texto != null) mensagens.mostrar(texto, TipoDeMensagem.aviso);
    // O botão está em baixo e a resposta aparece em cima: sem isto podia ficar
    // fora do ecrã.
    if (fim == FimDaPesquisa.aEsperaDaPessoa && _deslize.hasClients) {
      await _deslize.animateTo(
        0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final campo = Padding(
      padding: const EdgeInsets.all(margem),
      child: _CampoDoNome(_nome),
    );
    return ValueListenableBuilder(
      valueListenable: _nome,
      builder: (context, nome, _) => daParaProcurar(nome.text)
          ? ProcuraPorNome(
              catalogo: widget.catalogo,
              nome: nome.text,
              campo: campo,
            )
          : _porSitio(context, campo),
    );
  }

  Widget _porSitio(BuildContext context, Widget campo) {
    final textos = AppLocalizations.of(context);
    final estado = ref.watch(pesquisaProvider);
    return ListView(
      controller: _deslize,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        campo,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: margem),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ExcludeSemantics(
                child: Text(
                  textos.procurarPraias,
                  textAlign: TextAlign.center,
                  style: Letra.legenda,
                ),
              ),
              const SizedBox(height: 4),
              Segmentado(
                descricao: textos.procurarPraias,
                opcoes: [
                  (false, textos.pertoDeMim),
                  (true, textos.noutraLocalidade),
                ],
                escolhida: estado.noutraLocalidade,
                aoEscolher: (noutra) =>
                    _pesquisa.procurarNoutraLocalidade(noutra: noutra),
              ),
              if (estado.noutraLocalidade) ...[
                const SizedBox(height: 12),
                _OndeProcurar(
                  controlador: _localidade,
                  estado: estado,
                  aoMudar: _pesquisa.esquecerLocalidade,
                  aoProcurar: _localizar,
                  aoEscolher: _escolher,
                ),
              ],
              const SizedBox(height: 16),
              _Distancia(
                raio: estado.criterios.raioKm,
                aoMudar: (raio) => _pesquisa.mudarCriterios(
                  estado.criterios.copyWith(raioKm: raio),
                ),
              ),
              const SizedBox(height: 8),
              FiltrosDoFormulario(
                criterios: estado.criterios,
                aoMudar: _pesquisa.mudarCriterios,
              ),
              const SizedBox(height: 24),
              Center(
                child: estado.ocupado
                    ? const _AProcurar()
                    : FilledButton(
                        onPressed: _localizar,
                        child: Text(textos.localizarPraias),
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CampoDoNome extends StatelessWidget {
  const _CampoDoNome(this.controlador);

  final TextEditingController controlador;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    return ValueListenableBuilder(
      valueListenable: controlador,
      builder: (context, valor, _) => TextField(
        controller: controlador,
        textInputAction: TextInputAction.search,
        autocorrect: false,
        style: const TextStyle(fontSize: 16, letterSpacing: 0),
        decoration: InputDecoration(
          hintText: textos.procurarPeloNomeDaPraia,
          prefixIcon: const Icon(Icons.search, color: Cores.textoSecundario),
          suffixIcon: valor.text.isEmpty
              ? null
              : IconButton(
                  onPressed: controlador.clear,
                  icon: Icon(Icons.close, semanticLabel: textos.limpar),
                ),
        ),
      ),
    );
  }
}

class _OndeProcurar extends StatelessWidget {
  const _OndeProcurar({
    required this.controlador,
    required this.estado,
    required this.aoMudar,
    required this.aoProcurar,
    required this.aoEscolher,
  });

  final TextEditingController controlador;
  final EstadoPesquisa estado;
  final VoidCallback aoMudar;
  final VoidCallback aoProcurar;
  final ValueChanged<Localidade> aoEscolher;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final aviso = switch (estado.avisoDeLocalidade) {
      null => null,
      AvisoDeLocalidade.semNome => textos.escrevaONomeDeUmaCidadeVilaOu,
      AvisoDeLocalidade.naoEncontrada => textos.localidadeNaoEncontrada(
        controlador.text.trim(),
      ),
      AvisoDeLocalidade.semResposta =>
        textos.naoFoiPossivelProcurarALocalidadeVerifiqueA,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          label: textos.localidadeOndeProcurarPraias,
          child: TextField(
            controller: controlador,
            onChanged: (_) => aoMudar(),
            onSubmitted: (_) => aoProcurar(),
            textInputAction: TextInputAction.search,
            textCapitalization: TextCapitalization.words,
            maxLength: 60,
            style: const TextStyle(fontSize: 16, letterSpacing: 0),
            decoration: InputDecoration(
              hintText: textos.cidadeVilaOuAldeia,
              counterText: '',
              prefixIcon: const Icon(
                Icons.location_on,
                color: Cores.textoSecundario,
              ),
            ),
          ),
        ),
        if (aviso != null) ...[
          const SizedBox(height: 8),
          Semantics(liveRegion: true, child: CaixaDeAviso(aviso)),
        ],
        if (estado.localidades.isNotEmpty) ...[
          const SizedBox(height: 12),
          Semantics(
            liveRegion: true,
            child: Text(textos.qualDestasLocalidades, style: Letra.corpoForte),
          ),
          for (final localidade in estado.localidades)
            _Localidade(localidade, aoTocar: () => aoEscolher(localidade)),
        ],
      ],
    );
  }
}

class _Localidade extends StatelessWidget {
  const _Localidade(this.localidade, {required this.aoTocar});

  final Localidade localidade;
  final VoidCallback aoTocar;

  @override
  Widget build(BuildContext context) {
    final regiao = AppLocalizations.of(context)
        .regiaoTraduzida(localidade.regiao);
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Cores.borda)),
      ),
      child: Semantics(
        button: true,
        child: InkWell(
          onTap: aoTocar,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(localidade.nome, style: Letra.corpoForte),
                        if (regiao.isNotEmpty)
                          Text(regiao, style: Letra.legenda),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// O raio da pesquisa. Só fica guardado quando se larga o cursor.
class _Distancia extends StatefulWidget {
  const _Distancia({required this.raio, required this.aoMudar});

  final int raio;
  final ValueChanged<int> aoMudar;

  @override
  State<_Distancia> createState() => _DistanciaState();
}

class _DistanciaState extends State<_Distancia> {
  double? _aArrastar;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final valor = _aArrastar ?? widget.raio.toDouble();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(
          child: Text(textos.distanciaEmKm, style: Letra.nomeDaPraia),
        ),
        ExcludeSemantics(
          child: Align(
            alignment: Alignment(
              2 * (valor - raioMinimoKm) / (raioMaximoKm - raioMinimoKm) - 1,
              0,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text('${valor.round()}', style: Letra.corpo),
            ),
          ),
        ),
        Semantics(
          label: textos.distanciaMaximaEmKm,
          child: Slider(
            value: valor,
            min: raioMinimoKm.toDouble(),
            max: raioMaximoKm.toDouble(),
            divisions: raioMaximoKm - raioMinimoKm,
            padding: const EdgeInsets.symmetric(vertical: 8),
            semanticFormatterCallback: (valor) => '${valor.round()} km',
            onChanged: (valor) => setState(() => _aArrastar = valor),
            onChangeEnd: (valor) {
              widget.aoMudar(valor.round());
              setState(() => _aArrastar = null);
            },
          ),
        ),
      ],
    );
  }
}

class _AProcurar extends StatelessWidget {
  const _AProcurar();

  @override
  Widget build(BuildContext context) => SizedBox(
    height: ladoDoToque,
    child: Center(
      child: Semantics(
        liveRegion: true,
        child: CircularProgressIndicator(
          semanticsLabel: AppLocalizations.of(context).aCarregar,
        ),
      ),
    ),
  );
}
