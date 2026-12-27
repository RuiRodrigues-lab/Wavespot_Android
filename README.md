<p align="center">
  <img src="docs/imagens/capa.png" alt="WaveSpot: a praia certa para hoje, em Portugal continental. Três ecrãs da app: resultados da pesquisa, detalhe da Praia da Falésia e melhor hora para ir." width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.50-0b7285?logo=flutter&logoColor=white" alt="Flutter 3.50">
  <img src="https://img.shields.io/badge/Dart-3.14-0b7285?logo=dart&logoColor=white" alt="Dart 3.14">
  <img src="https://img.shields.io/badge/Android-7%2B-0b7285?logo=android&logoColor=white" alt="Android 7 ou superior">
  <img src="https://img.shields.io/badge/l%C3%ADnguas-PT%20%C2%B7%20EN%20%C2%B7%20ES-0b7285" alt="Português, inglês e espanhol">
</p>

<p align="center">
  <a href="#o-que-faz">O que faz</a> ·
  <a href="#experimentar">Experimentar</a> ·
  <a href="#arquitetura">Arquitetura</a> ·
  <a href="#testes">Testes</a> ·
  <a href="#privacidade">Privacidade</a> ·
  <a href="#estado-do-projeto">Estado</a>
</p>

O **WaveSpot** ajuda a escolher uma praia em Portugal continental, de mar ou fluvial. Junta a qualidade da água e as avaliações de 1258 praias ao tempo, às ondas, às marés e aos avisos do IPMA, e sugere as três melhores para o dia que se escolher.

Não tem contas nem login. A lista de praias vem com a app, por isso a pesquisa funciona sem internet logo na primeira abertura.

<details>
<summary><strong>In English</strong></summary>

<br>

**WaveSpot** helps you pick a beach in mainland Portugal, on the coast or on a river. It combines water quality and ratings for 1,258 beaches with weather, waves, tides and official IPMA warnings, and suggests the best three for the day you choose.

There are no accounts, and beach search works offline. The user's position is never sent to the weather, warnings or place-search services. The app is written in Flutter, with the business rules in pure Dart, and is available in Portuguese, English and Spanish. The code and the documentation are in Portuguese.

</details>

## O que faz

| Para | A app oferece |
|---|---|
| **Pesquisar** | À volta da posição, à volta de uma localidade ou pelo nome da praia |
| **Filtrar e ordenar** | Mar ou fluvial, qualidade da água, distância e praias tranquilas; por distância, BeachScore ou avaliação |
| **Sugerir** | As 3 melhores praias para hoje ou para um dos 6 dias seguintes, a contar com o vento e o tempo previstos |
| **Planear o dia** | Melhor hora para ir, marés, ondas para surf, avisos do IPMA e previsão a 7 dias |
| **Ver no mapa** | Todos os resultados, com os marcadores agrupados |
| **Guardar** | Favoritas e visitas, com data e nota, sem criar conta |
| **Partilhar** | Uma praia ou a lista inteira de favoritas, por link |

<table>
  <tr>
    <td width="25%"><img src="docs/imagens/pesquisar.png" alt="Formulário de pesquisa"></td>
    <td width="25%"><img src="docs/imagens/resultados.png" alt="Resultados com as melhores praias para hoje"></td>
    <td width="25%"><img src="docs/imagens/detalhe.png" alt="Detalhe da Praia da Falésia"></td>
    <td width="25%"><img src="docs/imagens/favoritos.png" alt="Lista de praias favoritas"></td>
  </tr>
  <tr>
    <td align="center">Pesquisar</td>
    <td align="center">Melhores para hoje</td>
    <td align="center">Detalhe</td>
    <td align="center">Favoritas</td>
  </tr>
</table>

<sub>Imagens geradas pelos testes, com respostas de tempo gravadas. As fotografias das praias são ilustrativas.</sub>

### Como escolhe as três melhores

De todos os resultados ficam 12 candidatas, e cada uma recebe uma nota até 100:

| Critério | Peso | De onde vem |
|---|:-:|---|
| BeachScore, a nota de 0 a 10 de cada praia | 40 | Lista de praias |
| Proximidade | 20 | Contas no telefone |
| Vento | 20 | Open-Meteo |
| Estado do tempo | 20 | Open-Meteo |

Praias com água má, sem BeachScore ou com a avaliação por confirmar nunca são sugeridas. Chuva e trovoada tiram pontos.

## Experimentar

Precisa do [Flutter](https://docs.flutter.dev/get-started/install) 3.50 ou superior e de um telefone ou emulador Android. Não são precisas chaves de API.

```bash
git clone https://github.com/RuiRodrigues-lab/Wavespot_Android.git
cd Wavespot_Android/wavespot
flutter pub get
flutter run
```

Para gerar um APK:

```bash
flutter build apk --release
```

Os endereços da lista de praias, dos links e do mapa mudam-se ao compilar. Estão explicados no [README da app](wavespot/README.md#configuração).

## Arquitetura

Cada camada só conhece as que estão abaixo dela. As regras de negócio são Dart puro: não sabem que existem ecrãs, base de dados ou rede, e por isso testam-se sozinhas.

```mermaid
flowchart TD
    E["<b>ecras · componentes</b><br/>O que se vê"]
    T["<b>textos</b><br/>Frases em três línguas"]
    S["<b>estado</b><br/>Riverpod"]
    V["<b>servicos</b><br/>GPS, partilha, outras apps"]
    D["<b>dados</b><br/>drift, preferências, HTTP"]
    R["<b>dominio</b><br/>Regras em Dart puro"]

    E --> S
    E --> T
    S --> V
    S --> D
    V --> R
    D --> R
    T --> R
    D -.-> O[("Open-Meteo<br/>IPMA")]
    D -.-> B[("Base de dados<br/>no telefone")]
```

| Para | Usa |
|---|---|
| Estado e dependências | [Riverpod](https://riverpod.dev) |
| Navegação e links | [go_router](https://pub.dev/packages/go_router) |
| Base de dados | [drift](https://drift.simonbinder.eu) (SQLite) |
| Mapa | [flutter_map](https://docs.fleaflet.dev) com OpenStreetMap |
| Localização | [geolocator](https://pub.dev/packages/geolocator) |
| Línguas | `gen-l10n`, com ficheiros ARB |

Algumas decisões:

- **Pesquisa em memória.** Com 1258 praias, filtrar e ordenar em Dart dispensa consultas à base de dados.
- **As favoritas sobrevivem às atualizações.** Reconhecem-se pelo nome e pelas coordenadas, porque o Id de uma praia muda quando a lista é atualizada.
- **A lista troca-se toda ou não se troca.** É uma só transação; se falhar, fica a anterior.
- **Um serviço em baixo não estraga o ecrã.** Sem tempo ou sem ondas, o resto da praia continua lá.

### O que está em cada pasta

| Pasta | Conteúdo |
|---|---|
| [`wavespot/`](wavespot) | A app Flutter, com o [seu próprio README](wavespot/README.md) |
| [`HANDOVER.md`](HANDOVER.md) | Especificação: regras, ecrãs, serviços e textos |
| [`dados/`](dados) | As praias em JSON, CSV e no Excel de origem |
| [`ferramentas/`](ferramentas) | Script que limpa o Excel e gera a lista |
| [`testes/`](testes) | Entradas e resultados esperados, usados pelos testes da app |
| [`referencia/`](referencia), [`capturas/`](capturas) | A app original em OutSystems, que serviu de referência |
| [`i18n/`](i18n), [`tema/`](tema), [`imagens/`](imagens) | Traduções, estilos e imagens originais |

## Testes

```bash
cd wavespot
flutter analyze
flutter test
```

São 181 testes, que correm sem rede nem GPS:

- **Regras e dados.** Os cálculos são comparados com os resultados da app original. Se um falhar, corrige-se o código e nunca o valor esperado.
- **Ecrãs.** A app abre inteira e é usada como uma pessoa a usaria: sem internet, com o GPS recusado e com links antigos ou inválidos.
- **Acessibilidade.** Letra ao dobro num ecrã de 320 px nas três línguas, tamanho das zonas de toque, nomes dos botões e contraste.
- **Aspeto.** Os ecrãs são comparados com imagens de referência, feitas em Windows. Noutro sistema, a letra pode diferir em alguns píxeis.

## Privacidade

- A posição da pessoa serve para contas **dentro do telefone**. Um teste percorre a app e confirma que nenhum pedido de tempo, avisos ou localidades a leva.
- Favoritas, visitas e notas ficam no telefone e, se estiver ligada, na cópia de segurança do próprio sistema. A última posição conhecida fica fora dessa cópia no Android.
- O mapa pede ao OpenStreetMap a zona que está à vista, como qualquer mapa. Em "Perto de mim", essa zona inclui o sítio onde a pessoa está.

## Estado do projeto

A app está completa e compila para Android, mas ainda não está pronta para as lojas.

- [x] Todos os ecrãs, em três línguas
- [x] APK de release para Android 7 ou superior
- [ ] Testar num telefone: GPS, mapa, partilha e leitor de ecrã
- [ ] Compilar e testar no iPhone, que já está configurado
- [ ] Identificador e chave de assinatura definitivos
- [ ] Domínio próprio para os links e alojamento para a lista de praias
- [ ] Confirmar os direitos das fotografias e o uso das avaliações do Google

A lista completa está em [Antes de publicar](wavespot/README.md#antes-de-publicar).

## Dados e créditos

| Fonte | Uso |
|---|---|
| [Open-Meteo](https://open-meteo.com/) | Tempo, ondas, marés e localidades. O acesso gratuito é só para uso não comercial |
| [IPMA](https://www.ipma.pt/) | Avisos meteorológicos |
| [OpenStreetMap](https://www.openstreetmap.org/copyright) | Mapa, © colaboradores do OpenStreetMap |
| Google | Avaliações e número de votos das praias |

As marés e as ondas são calculadas por modelos e podem ser diferentes junto à praia. **Não servem para navegação nem para decisões de segurança.** Siga sempre as bandeiras e os nadadores-salvadores.

## Licença

Este repositório ainda não tem licença. O código está à vista, mas para o reutilizar é preciso autorização de quem o fez.
