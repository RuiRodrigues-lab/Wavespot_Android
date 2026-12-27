# WaveSpot

App para escolher uma praia em Portugal continental, de mar ou fluvial, com tempo, ondas, marés e avisos do IPMA. Em português, inglês e espanhol. Funciona sem conta e abre sem internet, porque a lista de 1258 praias vem com a app.

Foi refeita em Flutter a partir da app OutSystems. As regras de negócio estão no `HANDOVER.md` do pacote original.

## Correr

Precisa do Flutter 3.50 ou superior, com Dart 3.14.

```
flutter pub get
flutter run
```

O código gerado (`*.g.dart` e `lib/l10n/gerado`) já vem no projeto. Se mudar as tabelas ou os textos:

```
dart run build_runner build
flutter gen-l10n
```

## Testar

```
flutter analyze
flutter test
```

- `test/dominio` e `test/dados` comparam os cálculos com os vetores do handover, copiados para `test/vetores`. **Se um falhar, corrige-se o código e nunca o esperado.**
- `test/ecras` abre a app inteira com respostas gravadas, sem rede nem GPS.
- `test/ecras/imagens_test.dart` compara os ecrãs com imagens feitas em Windows. Noutro sistema a letra pode diferir em alguns píxeis. Depois de uma mudança de aspeto intencional: `flutter test --update-goldens test/ecras/imagens_test.dart`.

## Arquitetura

Cada camada só conhece as que estão antes dela.

| Pasta | O que tem |
|---|---|
| `lib/dominio` | Regras em Dart puro: distância, pesquisa, sugestões, marés, avisos, links. Não importa ecrãs, base de dados nem rede |
| `lib/dados` | Base de dados (drift), preferências, Open-Meteo, IPMA e os repositórios |
| `lib/servicos` | O telefone: GPS, partilha e abrir outras apps |
| `lib/estado` | Providers do Riverpod. `dependencias.dart` junta tudo o que os testes trocam |
| `lib/textos` | Frases montadas a partir dos dados, nas três línguas |
| `lib/componentes`, `lib/ecras` | O que se vê. Os ecrãs não fazem contas nem pedidos |
| `lib/tema` | Cores, letra e medidas |

Decisões que vale a pena conhecer:

- **Pesquisa em memória.** São 1258 praias, por isso filtrar e ordenar em Dart é imediato.
- **Favoritas e visitas não guardam o Id da praia.** O Id muda quando a lista é atualizada, por isso são reconhecidas pelo nome e pelas coordenadas.
- **Os caminhos da app são os dos links partilhados.** Um link abre o ecrã certo sem tradução. O que vem nele serve só para procurar na lista e nunca é mostrado.
- **A troca da lista de praias é uma só transação.** Se falhar, fica tudo como estava.

### Privacidade

A posição da pessoa serve para contas dentro do telefone. `test/ecras/privacidade_test.dart` percorre a app e confirma que nenhum pedido a leva. No Android também fica fora da cópia de segurança na nuvem.

O mapa pede ao servidor de mosaicos a zona que está à vista, como qualquer mapa. Essa zona inclui o sítio onde a pessoa está quando procura "Perto de mim".

## Configuração

Dá-se ao compilar, com `--dart-define=NOME=valor`:

| Nome | Para que serve | Por omissão |
|---|---|---|
| `URL_PRAIAS` | Lista de praias atualizada, com o formato de `assets/praias.json` | Vazio: só a lista que vem com a app |
| `URL_CONFIG` | JSON que muda endereços sem versão nova: `{"praias": "https://…", "mosaicos": "https://…/{z}/{x}/{y}.png"}` | Vazio |
| `BASE_LINKS` | Início dos links partilhados | O domínio OutSystems atual |
| `URL_MOSAICOS` | Mosaicos do mapa | Servidor público do OpenStreetMap |

O domínio dos links que o Android abre na app muda-se em `android/gradle.properties`, com `wavespot.dominioDosLinks=exemplo.pt`. Tem de ser o mesmo de `BASE_LINKS`.

## Antes de publicar

Isto depende do dono da app. Enquanto não houver resposta, está a solução provisória.

- [ ] **Identificador.** `com.example.wavespot` é provisório e as lojas não o aceitam. Muda-se em `android/app/build.gradle.kts`, no projeto iOS e em `lib/configuracao.dart`.
- [ ] **Assinatura Android.** O APK está assinado com a chave de desenvolvimento.
- [ ] **Links.** Para abrirem a app sem perguntar, o domínio tem de ter o `assetlinks.json` (Android) e o `apple-app-site-association` (iOS). No iOS falta ainda juntar "Associated Domains" no Xcode, o que pede uma conta Apple Developer.
- [ ] **Lista de praias.** Escolher onde fica alojada e dar o endereço em `URL_PRAIAS`.
- [ ] **Avaliações do Google.** Confirmar se as condições do Google Maps deixam guardá-las e mostrá-las.
- [ ] **Fotografias.** A origem não está documentada: confirmar os direitos ou trocá-las.
- [ ] **Open-Meteo.** O acesso gratuito é só para uso não comercial.
- [ ] **Mosaicos.** O servidor público do OpenStreetMap não serve para uma app muito usada.

## Ícone e arranque

As imagens estão em `arranque/`. Depois de as mudar:

```
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

O segundo comando volta a criar as pastas `values-night*` e `drawable-night*` em `android/app/src/main/res`. Apague-as, porque a app é sempre clara.
