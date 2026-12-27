# WaveSpot: handover para refazer a app em Flutter

Este documento descreve a app WaveSpot (o projeto BeachSpot) tal como está em OutSystems 11, e diz como a recriar em Flutter. Foi escrito a 27 de dezembro de 2026, a partir do módulo aberto no Service Studio e da app publicada a 25 de dezembro de 2026.

A app publicada está em <https://personal-z0a10byc.outsystemscloud.com/WaveSpot/> e serve para comparar comportamentos.

**Quando este documento e o código original não disserem o mesmo, vale o código original**, que está em [referencia/](referencia/).

## Índice

1. [O que está neste pacote](#1-o-que-está-neste-pacote)
2. [O que a app faz](#2-o-que-a-app-faz)
3. [Regras que não podem mudar](#3-regras-que-não-podem-mudar)
4. [Arquitetura atual](#4-arquitetura-atual)
5. [Modelo de dados](#5-modelo-de-dados)
6. [Lista de praias: origem, limpeza e atualização](#6-lista-de-praias-origem-limpeza-e-atualização)
7. [Regras de negócio](#7-regras-de-negócio)
8. [Serviços externos](#8-serviços-externos)
9. [Ecrãs](#9-ecrãs)
10. [Links partilhados](#10-links-partilhados)
11. [Aspeto](#11-aspeto)
12. [Línguas](#12-línguas)
13. [Arquitetura proposta em Flutter](#13-arquitetura-proposta-em-flutter)
14. [Armadilhas ao passar de JavaScript para Dart](#14-armadilhas-ao-passar-de-javascript-para-dart)
15. [O que não copiar](#15-o-que-não-copiar)
16. [Plano de trabalho](#16-plano-de-trabalho)
17. [Testes e critérios de aceitação](#17-testes-e-critérios-de-aceitação)
18. [Decisões em aberto](#18-decisões-em-aberto)

---

## 1. O que está neste pacote

| Pasta ou ficheiro | Conteúdo | Para que serve |
|---|---|---|
| `HANDOVER.md` | Este documento | Ponto de partida |
| `PROMPT_INICIAL.md` | Mensagem pronta a dar ao agente que vai fazer a app | Arrancar o trabalho |
| [capturas/](capturas/) | 23 imagens da app publicada, 390 px de largura a 2x | Referência visual |
| [dados/praias.json](dados/praias.json) e `praias.csv` | 1258 praias já limpas | Entram na app |
| [dados/praiasGoogle_semdupes.xlsx](dados/praiasGoogle_semdupes.xlsx) | Excel de origem, 1266 linhas, sem os metadados pessoais | Fonte dos dados |
| [ferramentas/excel_para_praias.py](ferramentas/excel_para_praias.py) | Converte o Excel em `praias.json` e `praias.csv` | Atualizar as praias |
| [imagens/](imagens/) | Logótipo, ícone 512 px, fotografias, desenho dos estados vazios | Entram na app |
| [i18n/](i18n/) | `app_pt.arb`, `app_en.arb`, `app_es.arb` com 236 mensagens cada, `l10n.yaml` e os textos originais | Traduções prontas para o Flutter |
| [tema/WaveSpot.css](tema/WaveSpot.css) | CSS completo do tema | Cores e medidas exatas |
| [testes/](testes/) | Entradas e resultados esperados em JSON | Testes automáticos (secção 17) |
| [referencia/](referencia/) | Contorno de cada ecrã, bloco e ação do módulo, e os 25 scripts JavaScript em `referencia/js/` | Fonte da verdade |

Como ler os contornos em `referencia/`:

- `screen_*.md` tem as variáveis, as consultas, as ações passo a passo e a árvore de componentes de cada ecrã.
- `client_*.md` são ações que correm no telefone e `server_*.md` ações que correm no servidor.
- Os símbolos na árvore: `⚡` é um evento, `@` um atributo HTML, `⇄` uma ação ao deslizar um cartão.
- `LayoutBlank`, `OfflineDataSync*`, `TriggerOfflineDataSync` e `ServerDataSync` vêm do modelo do OutSystems. Não têm regras da app e não é preciso recriá-los.

## 2. O que a app faz

O WaveSpot ajuda a escolher uma praia em Portugal continental, de mar ou fluvial. Não tem contas nem login.

- Procura praias à volta da posição do utilizador, à volta de uma localidade, ou pelo nome.
- Filtra por tipo, qualidade da água, distância e praias tranquilas, e ordena por distância, BeachScore ou avaliação.
- Mostra os resultados em lista ou num mapa com agrupamento de marcadores.
- Sugere as 3 melhores praias para hoje ou para um dos 6 dias seguintes, com o tempo previsto.
- No detalhe mostra o tempo, avisos do IPMA, marés, melhor hora para ir, ondas para surf e previsão a 7 dias.
- Guarda favoritas e visitas no telefone, com data e nota.
- Partilha uma praia ou a lista de favoritas por link.
- Funciona em português, inglês e espanhol, e sem internet para tudo o que não seja tempo, mapa de fundo e localidades.

## 3. Regras que não podem mudar

1. **A posição do utilizador nunca sai do telefone.** Aos serviços externos só vão as coordenadas das praias e o nome da localidade que a pessoa escreveu. A app diz isto ao utilizador no ecrã Informação.
2. **A app é sempre clara.** Não há modo escuro. Em Flutter, `themeMode: ThemeMode.light` e nenhum `darkTheme`.
3. **Três línguas desde o primeiro dia.** Todo o texto novo entra em PT, EN e ES. Português de Portugal é a língua por omissão.
4. **As praias com água "Não identificada" ficam sempre na lista e no mapa.** Só saem quando o utilizador filtra pela qualidade da água.
5. **O que vem num link é texto não confiável.** Validar antes de usar. Um link inválido nunca pode deixar o ecrã em branco nem mostrar texto escolhido por quem o enviou.
6. **Favoritas e visitas não dependem do Id da praia**, porque o Id muda quando a lista é atualizada. São reconhecidas pelo nome e pelas coordenadas (secção 7.6).
7. **Uma atualização falhada nunca apaga o que está guardado.** Sem rede, com erro ou com uma lista vazia, ficam os dados anteriores.
8. **O ecrã Favoritos nunca pede a permissão de GPS sozinho.** Só quando a pessoa toca em "Mostrar a distância a cada praia".
9. **Uma avaliação duvidosa não é mostrada como certa.** Ver "por confirmar" na secção 7.3.

## 4. Arquitetura atual

| Camada | O que é | Em Flutter |
|---|---|---|
| Telefone | App OutSystems Mobile, também usada no browser como PWA | App Flutter |
| Base de dados local | `ListaPraias`, `PraiasFavoritas`, `MinhasPraias` | SQLite com `drift` |
| Preferências | 24 variáveis de cliente | `shared_preferences` |
| Servidor | Tabela `ListaPraias_Server`, alimentada por um Excel dentro do módulo | A decidir (secção 18) |
| Serviços externos | Open-Meteo, IPMA, OpenStreetMap, Google Maps por URL | Os mesmos |

O servidor só faz três coisas: importar o Excel ao publicar, dizer que praias mudaram e procurar uma praia que veio num link. **Não expõe nenhuma API REST.** A app comunica com ele por um canal interno do OutSystems, que muda a cada publicação e não deve ser usado a partir do Flutter.

Também não há perfis de utilizador, integrações configuradas, definições de servidor nem exceções próprias. O módulo depende de `OutSystemsUI`, `OutSystemsMaps` e `LocationPlugin`, que em Flutter são substituídos por pacotes.

## 5. Modelo de dados

### 5.1 Praia (`ListaPraias`)

| Campo no JSON | Tipo | Notas |
|---|---|---|
| `id` | inteiro | Só serve dentro de uma versão da lista. Não o guardar nas favoritas nem nas visitas |
| `nome` | texto, máx. 100 | O maior tem 69 caracteres. Há nomes repetidos em sítios diferentes |
| `latitude`, `longitude` | decimal | 36,96 a 42,13 e -9,50 a -6,35 |
| `fluvial`, `oceano` | 0 ou 1 | Nunca os dois a 1: 730 de mar e 528 fluviais |
| `classeDeQualidade` | texto | Valores em baixo |
| `rating` | decimal | Avaliação do Google, 2,8 a 5,0 |
| `userRatingsTotal` | inteiro | Votos no Google, 1 a 19 911 |
| `placeId` | texto | Código do Google. Sempre preenchido, mas nem sempre único |
| `beachScore` | decimal | 0,45 a 10. Já vem calculado no Excel |
| `porConfirmar` | booleano | Já calculado neste pacote (secção 7.3) |

Valores de `classeDeQualidade`: Não identificada (741), Excelente (425), Boa (63), Aceitável (12), Má (11) e "Identificada apenas nesta Época balnear" (6). Guardar sempre o texto em português e traduzir só ao mostrar.

### 5.2 Favorita (`PraiasFavoritas`)

`id`, `nome`, `latitude`, `longitude`, `rating`, `votos`, `fluvial`, `beachScore`. No original as coordenadas são texto; em Flutter usar `double`. A coluna `Image` existe mas nunca é usada.

### 5.3 Visita (`MinhasPraias`)

`id`, `nome`, `placeId`, `latitude`, `longitude`, `fluvial`, `dataVisita` (só data), `nota` (máx. 500).

### 5.4 Preferências

| Preferência | Omissão | Uso |
|---|---|---|
| `lingua` | `pt-PT` | Língua escolhida |
| `maxKm` | 40 | Raio da pesquisa, 1 a 80 |
| `praiaOceano`, `praiaFluvial` | falso | Exclusivas entre si |
| `aguaExcelente` (`BlueFlag`), `aguaBoa` | falso | Filtros da água. `BlueFlag` não tem nada a ver com a Bandeira Azul |
| `tranquilas` (`QuietBeach`) | falso | Só praias tranquilas |
| `ordenarPor` | 0 | 0 distância, 1 BeachScore, 2 avaliação |
| `ultimaLatitude/Longitude` | 0 | Última posição do GPS |
| `pesquisa*`, `ultimaVistaMapa`, `ultimoZoomMapa`, `ultimoCentroMapa`, `praiaAbertaEm`, `diaSugestoes` | vazio | Repor a pesquisa ao voltar (secção 7.9) |
| `praiasVistasEm`, `versaoPraias`, `alreadySync` | vazio | Atualização das praias |

## 6. Lista de praias: origem, limpeza e atualização

### 6.1 Do Excel para a app

O Excel tem uma folha `praias` com todas as células em texto. As regras de limpeza, que o script `excel_para_praias.py` já aplica:

1. Uma linha só é válida com nome e com latitude e longitude diferentes de zero.
2. Uma longitude positiva é um sinal trocado e passa a negativa.
3. O BeachScore nunca passa de 10.
4. Letras estragadas nos nomes (Á, Í, à, Ô) são repostas.
5. Praias com o mesmo `placeId` e o mesmo nome, a menos de 0,0045° de latitude e 0,006° de longitude, são a mesma. Fica a que tem a água classificada; se ambas tiverem, a de pior classificação; em caso de empate, a primeira.

O resultado é 1258 praias a partir de 1266 linhas.

```
python ferramentas/excel_para_praias.py dados/praiasGoogle_semdupes.xlsx dados
```

### 6.2 Como o original atualiza

O telefone pergunta ao servidor o que mudou, no máximo uma vez por hora, ou logo que a pessoa toque em "Atualizar praias". A versão é o texto `total-maiorId`. O servidor nunca altera uma praia: apaga-a e cria outra com um Id novo, e é isso que permite detetar as mudanças. O protocolo completo está em `referencia/server_LerPraiasNovas.md` e `referencia/client_VerEGuardarPraias.md`.

### 6.3 Proposta para o Flutter

**Levar `praias.json` dentro da app e procurar uma versão mais recente num ficheiro estático alojado por HTTPS.** São 385 KB, por isso a sincronização incremental deixa de ser precisa, e a app passa a funcionar sem internet logo na primeira abertura.

1. Na primeira abertura, carregar o ficheiro incluído para a base de dados.
2. No máximo uma vez por hora, ou a pedido, pedir o ficheiro com `If-None-Match`. Com resposta 304 não há nada a fazer.
3. Validar tudo antes de gravar: resposta 200, lista não vazia, nome e coordenadas válidos em todas as praias.
4. Trocar a lista inteira numa só transação. Se algo falhar, fica a anterior.
5. Depois da troca, atualizar nas favoritas a avaliação, os votos, o tipo e o BeachScore. Nunca apagar favoritas nem visitas.
6. Só pode correr uma atualização de cada vez.

Se houver um servidor com atualização incremental, manter a regra do original: nunca alterar uma praia, apagar e criar.

## 7. Regras de negócio

### 7.1 Distância

```
km = sqrt( ((lat1 - lat2) * 111.32)² + ((lon1 - lon2) * 87)² )
```

Usar esta fórmula e não a de Haversine, para os resultados baterem certo com os testes. Arredondar a 3 casas para guardar e a 1 para mostrar.

### 7.2 Pesquisa

1. Aplicar os filtros:
   - Mar: `oceano = 1`. Fluvial: `fluvial = 1`.
   - Água excelente: só `Excelente`.
   - Água boa: `Boa` **ou** `Excelente`. Se estiverem os dois ligados, vale este.
   - Tranquilas: secção 7.4.
2. Ficar com as praias a uma distância menor ou igual a `maxKm`.
3. Ordenar por:

| Ordem | Chave principal, crescente |
|---|---|
| Distância | distância |
| BeachScore | `-beachScore`, mais 1000 se estiver por confirmar |
| Avaliação | `-rating`, mais 100 se tiver menos de 20 votos, mais 1000 se estiver por confirmar |

O desempate é pela distância crescente e depois pelo BeachScore decrescente.

Se o centro da pesquisa estiver fora de Portugal continental (latitude abaixo de 36,2 ou acima de 42,9, longitude abaixo de -10,5 ou acima de -5,2) e não houver resultados, a mensagem é "A app só tem praias de Portugal continental. Procure noutra localidade."

### 7.3 Avaliação por confirmar

Há 11 códigos do Google partilhados por praias a mais de 2 km umas das outras. São 24 praias em que não se sabe a qual pertencem a avaliação e o BeachScore. Nessas:

- mostra-se "–" nos três indicadores do detalhe e "por confirmar" nas listas;
- vão para o fim ao ordenar por BeachScore ou avaliação;
- nunca contam como tranquilas nem são sugeridas.

Este pacote já traz o campo `porConfirmar`.

### 7.4 Praia tranquila

Todas as condições:

- não está por confirmar;
- água Excelente ou Boa;
- avaliação igual ou superior a 4,4;
- entre 20 e 500 votos;
- nenhuma praia com mais de 2000 votos a 500 m ou menos.

São 115 praias. A lista de Ids está em `testes/pesquisa_esperado.json`.

### 7.5 Melhores para hoje

Aparece quando a pesquisa tem mais de 3 resultados.

1. Excluir as por confirmar, as de água Má e as de BeachScore 0.
2. Escolher 12 candidatas pela nota `40 * score/10 + 20 * (1 - distância/raio)`.
3. Pedir o tempo das 12 num só pedido. Hoje usa o tempo de agora; noutro dia usa a máxima, o vento máximo e o código do dia.
4. Somar `20 * (1 - limitar((vento - 10) / 30)) + 20 * notaDoTempo`.
5. Mostrar as 3 melhores.

`limitar` prende o valor entre 0 e 1.

| Tempo | Nota |
|---|---|
| Limpo ou pouco nublado | 1 |
| Parcialmente nublado | 0,85 |
| Encoberto | 0,5 |
| Nevoeiro | 0,3 |
| Chuvisco | 0,1 |
| Chuva, neve ou aguaceiros | -0,5 |
| Trovoada | -1 |
| Desconhecido | 0,5 |

O resultado fica em memória 15 minutos por pesquisa, dia e língua. Se a pesquisa mudar enquanto se espera, a resposta antiga é ignorada. Código: `referencia/js/screen_Pesquisar__SugerirPraias__PedirSugestoes.js`.

### 7.6 Reconhecer a mesma praia

| Para | Critério |
|---|---|
| Favorita | Mesmo nome e coordenadas a menos de 0,0005° em cada eixo |
| Visita | Mesmo nome e `placeId`, e coordenadas a menos de 0,05° em cada eixo |
| Abrir uma visita | Mesmo nome e `placeId`; se houver várias, a mais próxima |

Há 4 pares de praias com o mesmo nome e o mesmo `placeId`, por isso as coordenadas são mesmo precisas.

Uma favorita que já não está na lista continua a aparecer, com a avaliação por confirmar. Ao tocar nela, a mensagem é "Esta praia já não está na lista. Atualize as praias em Informação."

### 7.7 Tempo no detalhe

Tudo em `referencia/js/screen_DetalhePraia__LerTempo__PedirTempo.js`.

**Estado do céu**, pelos códigos WMO: 0 limpo; 1 pouco nublado; 2 parcialmente nublado; 3 encoberto; 45 e 48 nevoeiro; 51 a 57 chuvisco; 61 a 67 chuva; 71 a 77, 85 e 86 neve; 80 a 82 aguaceiros; 95 ou mais trovoada.

**Índice UV**, depois de arredondado: até 2 baixo, até 5 moderado, até 7 elevado, até 10 muito elevado, acima disso extremo.

**Melhor hora para ir.** Considera as horas com sol entre as 8h e as 20h e escolhe as 3 seguidas com maior soma:

```
calor = t <= 28 ? limitar((t - 12) / 12) : limitar((40 - t) / 12)
calma = 1 - limitar((vento - 10) / 30)
seco  = 1 - limitar(chuva / 100)          // máximo 0,3 com códigos 51 a 86
uv    = 1 - limitar((indiceUV - 5) / 6)
nota  = 35*calor + 25*calma + 25*seco + 15*uv   // 0 com trovoada
```

Em caso de empate fica o período mais cedo. Avisos do período: trovoada; chuva a 50 % ou mais (só sem trovoada); vento a 30 km/h ou mais; média abaixo de 18 °C ou acima de 34 °C; e proteção solar com UV a 7,5 ou mais. Quando hoje já não tem horas de sol, o cartão passa sozinho a amanhã.

**Ondas para surf**, só em praias de mar e com luz do dia. Vento fraco abaixo de 15 km/h, moderado até 35, forte acima. Rumo: `round(graus / 45) % 8`. O resumo tem a altura mínima e máxima, o rumo mais frequente e o maior período seguido de vento fraco.

**Marés.** São os máximos e mínimos locais da altura do mar hora a hora. A hora exata vem da parábola que passa nos três pontos à volta. Depois somam-se 35 minutos, porque o modelo dá as marés mais cedo do que as tabelas, e arredonda-se a 10 minutos. Com menos de 24 valores ou amplitude inferior a 0,2 m não se mostram marés. O aviso "Não servem para navegação" é obrigatório.

### 7.8 Avisos do IPMA

Tudo em `referencia/js/screen_DetalhePraia__LerAvisos__PedirAvisos.js`.

- O ficheiro do IPMA é igual para todo o país, por isso não se envia nenhuma posição.
- O distrito da praia é o do ponto de referência mais próximo, entre os cerca de 120 que estão no script.
- Só contam os níveis amarelo, laranja e vermelho, do mais grave para o menos grave e depois pela hora de início.
- As horas vêm em UTC e mostram-se na hora do telefone. Um aviso que já acabou não aparece.
- As praias fluviais ignoram "Agitação Marítima".
- O ficheiro fica em memória 20 minutos. Sem rede usam-se os avisos já lidos que ainda estejam em vigor; se não houver nenhum, o resumo diz "Não foi possível ver".
- **Os avisos e o tempo são pedidos ao mesmo tempo e um não espera pelo outro.**

### 7.9 Voltar atrás e voltar à app

- **Do detalhe para a pesquisa, em menos de 30 minutos:** repõe a pesquisa, a vista de lista ou mapa, o zoom, o centro e o dia escolhido, sem pedir o GPS. Em Flutter o estado do ecrã resolve isto quase sempre; guardar também em preferências para quando o sistema fecha a app.
- **Ao regressar à app:** se passaram 30 minutos ou mudou o dia, volta a pedir o tempo, os avisos e as sugestões. Se mudou o dia, o tempo antigo desaparece logo e o dia escolhido nas sugestões continua a ser o mesmo dia do calendário. Usar `AppLifecycleListener` e um temporizador de 60 segundos.

### 7.10 Procurar pelo nome

A partir de 2 letras, sem distinguir acentos nem maiúsculas. Todas as palavras escritas têm de aparecer no nome, por qualquer ordem. Não usa GPS nem internet. Se houver última posição conhecida, mostra a distância e avisa que é "desde a sua última localização".

## 8. Serviços externos

Nenhum precisa de chave. Todos os pedidos de dados têm limite de 8 segundos e nunca mostram um erro técnico.

| Serviço | Endereço | Uso |
|---|---|---|
| Tempo | `https://api.open-meteo.com/v1/forecast` | Detalhe, sugestões, favoritas |
| Mar | `https://marine-api.open-meteo.com/v1/marine` | Ondas, temperatura da água, marés |
| Localidades | `https://geocoding-api.open-meteo.com/v1/search` | Pesquisa noutra localidade |
| Avisos | `https://api.ipma.pt/open-data/forecast/warnings/warnings_www.json` | Avisos do detalhe |
| Mapa | `https://tile.openstreetmap.org/{z}/{x}/{y}.png` | Fundo dos mapas |
| Navegação | `https://www.google.com/maps?q=<lat>,<lon>` | Abre fora da app |

Pedidos completos:

```
# Detalhe, tempo
forecast?latitude=&longitude=
  &current=temperature_2m,wind_speed_10m,weather_code
  &daily=weather_code,temperature_2m_max,temperature_2m_min,wind_speed_10m_max,uv_index_max,sunrise,sunset
  &hourly=temperature_2m,precipitation_probability,weather_code,wind_speed_10m,uv_index,is_day
  &forecast_hours=48&timezone=auto&forecast_days=7

# Detalhe, mar (só praias de mar; se falhar mostra-se só o tempo)
marine?latitude=&longitude=
  &current=wave_height,sea_surface_temperature
  &hourly=sea_level_height_msl,wave_height,wave_period,wave_direction
  &timezone=auto&timeformat=unixtime&forecast_days=3

# Sugestões (coordenadas separadas por vírgulas, 4 casas decimais)
forecast?latitude=a,b,c&longitude=a,b,c&current=temperature_2m,wind_speed_10m,weather_code&timezone=auto
forecast?latitude=a,b,c&longitude=a,b,c&daily=temperature_2m_max,wind_speed_10m_max,weather_code
  &start_date=AAAA-MM-DD&end_date=AAAA-MM-DD&timezone=auto

# Localidades
search?name=&count=20&language=pt&countryCode=PT&format=json
```

- **Uma só praia no pedido** devolve um objeto, e várias devolvem uma lista. Tratar os dois casos.
- **Localidades:** ficam só as que têm `feature_code` começado por `PPL`, `ISL` ou `ADM`. Se alguma tiver exatamente o nome escrito, ficam só essas. A região é `admin2, admin1`. No máximo 6, sem repetidas. Com uma só, pesquisa logo; com várias, pergunta "Qual destas localidades?".
- **Tempo das favoritas:** um só pedido para todas, guardado 15 minutos por praia e língua. Sem internet, a linha do tempo não aparece.
- **GPS:** precisão alta, espera máxima de 15 segundos, aceita uma posição com até 60 segundos.

## 9. Ecrãs

A barra de baixo tem três separadores: Pesquisar, Favoritos e Informação. Também aparece no detalhe, sem nenhum separador ativo. As mensagens curtas aparecem no topo do ecrã.

### 9.1 Splash

Captura: [01](capturas/01_splash.png). Fotografia `Capturar.jpg` a cobrir o ecrã, logótipo de 96 px e barra de progresso de 200 px. No original dura pelo menos 1,5 segundos.

### 9.2 Pesquisar, formulário

Capturas: [02](capturas/02_pesquisar.png), [03](capturas/03_pesquisar_por_nome.png), [04](capturas/04_pesquisar_noutra_localidade.png). Contorno: [screen_Pesquisar.md](referencia/screen_Pesquisar.md).

De cima para baixo:

1. Campo "Procurar pelo nome da praia". Com 2 letras ou mais, os resultados substituem o resto do formulário.
2. Escolha "Perto de mim" ou "Noutra localidade". A segunda mostra o campo da localidade.
3. Distância em km, de 1 a 80.
4. Filtros: Praia Oceano, Praia Fluvial, Água Excelente, Água Boa, Mais tranquilas. Os dois primeiros desligam-se um ao outro.
5. Botão "Localizar Praias".

Sem GPS, ou sem permissão, a mensagem convida a procurar noutra localidade.

### 9.3 Pesquisar, resultados

Capturas: [05](capturas/05_resultados_lista.png), [06](capturas/06_resultados_lista_inteira.png), [07](capturas/07_resultados_filtros.png), [08](capturas/08_resultados_mapa.png).

- Botão "Nova pesquisa", que volta ao formulário e mantém o raio.
- Escolha entre Lista e Mapa.
- Cartão com o total, o resumo dos filtros e o botão "Filtrar". Ao abrir: tipo, qualidade da água, distância (5, 10, 20, 40, 80) e "Só praias tranquilas". Cada mudança pesquisa logo.
- Se um filtro esvaziar a lista, a pessoa continua nos resultados e tem um botão "Tirar os filtros". Se a primeira pesquisa não encontrar nada, fica no formulário com uma mensagem.
- Lista: cartão "Melhores para hoje", escolha da ordem, e um cartão por praia com fotografia ilustrativa, coração, BeachScore, água, distância e avaliação.
- **Deslizar um cartão para a direita** muda a favorita. **Para a esquerda** abre a navegação.
- Mapa com 55 % da altura do ecrã. Tocar num marcador abre um cartão com "Navegar" e "Ver detalhes".

Marcadores do mapa:

| Elemento | Aspeto |
|---|---|
| Praia | Pino de 26 x 36 `#0b7285` com ponto branco |
| Praia tranquila | Pino `#2b8a3e` com visto branco |
| Centro da pesquisa | Pino `#c92a2a`, sempre por cima, não recebe toques e nunca é agrupado |
| Grupo | Círculo de 40 px `#0b7285` com borda branca de 3 px e o número de praias |

Juntam-se marcadores a menos de 44 px, exceto com zoom 17 ou superior. Tocar num grupo aproxima o mapa até mostrar as suas praias. O desenho do pino está em `referencia/client_ConfigMarcador.md` e o agrupamento em `referencia/js/screen_Pesquisar__AgruparPraiasNoMapa__LigarGrupos.js`.

### 9.4 Detalhe da praia

Capturas: [09](capturas/09_detalhe_topo.png), [10](capturas/10_detalhe_inteiro.png), [15](capturas/15_detalhe_formulario_visita.png), [16](capturas/16_detalhe_visita_e_praias_perto.png), [18](capturas/18_detalhe_praia_fluvial.png), [19](capturas/19_detalhe_praia_fluvial_inteiro.png), [23](capturas/23_detalhe_avaliacao_por_confirmar.png). Contorno: [screen_DetalhePraia.md](referencia/screen_DetalhePraia.md).

| Bloco | Quando aparece |
|---|---|
| Fotografia ilustrativa, nome e etiquetas (tipo, tranquila, já visitada) | Sempre |
| Avisos do IPMA | Se houver avisos |
| BeachScore, avaliação e votos | Sempre; "–" se por confirmar |
| "Navegar até à praia" e "Partilhar" | Sempre |
| Qualidade da água, distância e coordenadas | A distância só se for conhecida |
| Tempo e mar hoje, ou "Tempo hoje" nas fluviais | Sempre; cada linha só com valor |
| Melhor hora para ir | Se houver horas de sol hoje ou amanhã |
| Ondas para surf | Praias de mar com dados |
| Próximos 7 dias | Com tempo lido |
| Mapa de 220 px, zoom 14 | Sempre |
| Visita | Botão, formulário ou cartão com data e nota |
| Praias perto desta | Até 5, num raio de 50 km |

- O mapa só se move com dois dedos, para a página poder deslizar.
- A data da visita não pode ser no futuro. A nota é opcional.
- Se o tempo falhar, aparece "Não foi possível ler o tempo. Precisa de internet." com "Tentar de novo". Se já houver tempo de hoje no ecrã, esse mantém-se.

### 9.5 Favoritos ("As minhas praias")

Capturas: [11](capturas/11_favoritos_lista_recebida.png), [12](capturas/12_favoritos.png), [13](capturas/13_visitadas_vazio.png), [17](capturas/17_visitadas.png). Contorno: [screen_Favoritos.md](referencia/screen_Favoritos.md).

- Escolha entre Favoritas, por ordem alfabética, e Visitadas, da mais recente para a mais antiga.
- Favoritas: "Partilhar as favoritas", tempo de agora em cada uma, e distância se a posição já for conhecida.
- **Deslizar para a direita** remove a favorita e mostra uma barra com "Anular". **Para a esquerda** abre a navegação.
- Remover uma visita pede confirmação.
- Uma lista recebida por link aparece num cartão no topo (secção 10.2).

### 9.6 Informação

Captura: [14](capturas/14_informacao.png). Contorno: [screen_Informacao.md](referencia/screen_Informacao.md).

- Escolha da língua.
- Contadores: praias guardadas, última verificação, favoritas, visitadas e avaliações por confirmar.
- "Atualizar praias" compara com o servidor, mesmo que o tenha feito há pouco.
- "Reset" apaga a lista de praias e a última posição. Mantém favoritas e visitas. Pede confirmação e só funciona com internet.
- Fontes dos dados e nota de privacidade.
- Créditos do projeto académico (título, ano letivo, docente e discente).

Com a lista incluída na app, o Reset pode repor a lista de origem e deixa de precisar de internet. O texto de confirmação tem de mudar nas três línguas.

## 10. Links partilhados

### 10.1 Uma praia

```
<base>/DetalhePraia?Nome=<nome>&Codigo=<placeId>&Lat=<lat>&Lon=<lon>
```

A praia é a que tem o mesmo nome e código, a menos de 0,05° das coordenadas. As coordenadas só contam se forem números válidos; sem elas, bastam o nome e o código. Os links antigos podem trazer nomes com letras estragadas: aplicar antes a mesma correção do Excel (`referencia/client_CorrigirNome.md`).

O texto que acompanha o link é "Vê esta praia: <nome>", traduzido.

### 10.2 A lista de favoritas

```
<base>/Favoritos?Lista=1<nn>[<llll><oooo><cc>]...
```

| Parte | Significado |
|---|---|
| `1` | Versão do formato |
| `nn` | Número de praias, base 36, 2 caracteres. Máximo 200 |
| `llll` | `round(latitude * 10000)`, base 36, 4 caracteres |
| `oooo` | `round(-longitude * 10000)`, base 36, 4 caracteres |
| `cc` | Conferência do nome, base 36, 2 caracteres |

```
conferência: soma = 0; por cada unidade UTF-16 do nome (NFC, sem espaços nas pontas):
             soma = (soma * 31 + unidade) % 1296
```

A validação é `^1[0-9a-z]{2}([0-9a-z]{10})+$`, e o comprimento tem de bater certo com `nn`. Uma praia é reconhecida a menos de 0,0006° com a mesma conferência, ou se for a única nessa zona.

A pessoa vê a lista e decide se a junta às favoritas. As que já são favoritas aparecem assinaladas, e as que já não existem são contadas à parte. Exemplo com 3 praias: `1037y4y1qyfgp7y6p1swzj6885d1vxfm1`.

### 10.3 Em Flutter

- Aceitar os links antigos (caminho `/WaveSpot/...`) e os novos.
- Para o link abrir a app são precisos os ficheiros `assetlinks.json` (Android) e `apple-app-site-association` (iOS) no domínio usado (secção 18).
- **Este link também serve para migrar.** Quem usa a app atual pode partilhar as favoritas consigo e abrir o link na app nova. As visitas não têm exportação e não passam.

## 11. Aspeto

Aspeto minimalista, claro, com cartões brancos, borda fina e sem sombra. Valores exatos em [WaveSpot.css](tema/WaveSpot.css).

| Uso | Cor |
|---|---|
| Primária | `#0b7285` |
| Fundo e cartões | `#fafafa` e `#ffffff` |
| Bordas | `#e4e4e7` |
| Texto e texto secundário | `#18181b` e `#52525b` |
| Bom, fundo e texto | `#e6f4ea` e `#1e6b34` |
| Aviso, fundo e texto | `#fff4e0` e `#7a4100` |
| Visita, fundo e texto | `#e7f5ff` e `#1864ab` |
| Barra de anular e ação | `#212529` e `#74c0fc` |
| Vento forte | `#a61e1e` |
| IPMA amarelo (fundo, barra, texto) | `#fff3bf`, `#f2c200`, `#5c4400` |
| IPMA laranja | `#ffe3c7`, `#e8590c`, `#6b2c00` |
| IPMA vermelho | `#ffe0e0`, `#c92a2a`, `#7a1313` |

- **Cantos:** cartões 12, imagens 16, campos 10, botões completamente redondos.
- **Margens:** 16 px nas laterais e 12 a 16 px dentro dos cartões.
- **Texto:** 22 nos indicadores, 16 nos títulos dos cartões, 14 no corpo, 13 nas legendas, 12 nas notas.
- **Letra:** o tema pede Inter, mas o ficheiro não vem incluído e na prática aparece a letra do sistema. Incluir a Inter ou usar a do sistema.
- **Ícones:** Font Awesome 4 no original. Os equivalentes do Material servem.
- **Fotografias:** há só duas, uma por tipo de praia, com a descrição "Imagem ilustrativa".

**Acessibilidade a manter:** zonas de toque de 48 px no coração e nos botões do cabeçalho, descrição em cada hora e em cada marcador, anúncio do total quando os filtros mudam, e texto grande do sistema sem cortes.

## 12. Línguas

`pt-PT` por omissão, `en-GB` e `es-ES`. A pessoa escolhe a língua em Informação e a mudança é imediata.

- Os ficheiros em [i18n/](i18n/) têm frases completas com plurais. As frases que no original eram montadas aos pedaços já foram reescritas. `textos_originais.json` mostra como estavam.
- **Os textos do tempo, das ondas, dos avisos e das partilhas não estão nos ARB.** Estão nas três línguas dentro dos scripts, nos objetos `TEXTOS` e `CEU`: `PedirTempo`, `PedirAvisos`, `PedirSugestoes`, `PedirTempoFavoritas`, `PartilharLink`, `PartilharLista` e `LigarGrupos`. É preciso passá-los para os ARB.
- Decimais com vírgula em PT e ES, com ponto em EN. As coordenadas usam sempre ponto.
- Percentagem com espaço em PT e ES ("50 %"), sem espaço em EN ("50%").
- As localidades vêm em português do serviço. No original só se traduzem "Distrito de/do/da" e "Açores".

## 13. Arquitetura proposta em Flutter

Versões mais recentes no pub.dev a 27 de dezembro de 2026. Este conjunto pede Flutter 3.44 ou superior.

| Necessidade | Pacote | Versão |
|---|---|---|
| Estado | `flutter_riverpod` | 3.5.0 |
| Navegação e links | `go_router` | 18.2.1 |
| Base de dados | `drift`, `drift_flutter` | 2.36.0, 0.3.1 |
| Preferências | `shared_preferences` | 2.5.6 |
| Pedidos | `http` | 1.7.0 |
| Mapa | `flutter_map`, `latlong2` | 8.4.0, 0.10.1 |
| Agrupamento | `flutter_map_marker_cluster` | 8.4.4 |
| Posição | `geolocator` | 14.2.0 |
| Partilha | `share_plus` | 13.3.1 |
| Abrir endereços | `url_launcher` | 6.3.3 |
| Estado da rede | `connectivity_plus` | 7.3.2 |
| Datas e números | `intl`, `flutter_localizations` | 0.20.3, do SDK |
| Ícone e arranque | `flutter_launcher_icons`, `flutter_native_splash` | 0.14.4, 2.4.8 |

As versões não foram compiladas em conjunto. Se houver conflito, deixar o `flutter pub add` escolher.

```
lib/
  main.dart, app.dart, router.dart
  tema/                 cores, tipografia, ThemeData claro
  l10n/                 app_pt.arb, app_en.arb, app_es.arb
  dominio/              Dart puro, sem Flutter nem rede
    praia.dart, geo.dart, pesquisa.dart, tranquila.dart
    sugestoes.dart, melhor_hora.dart, ondas.dart, mares.dart
    avisos_ipma.dart, link_praia.dart, link_favoritas.dart
  dados/
    base_dados.dart     drift: praias, favoritas, visitas
    praias_repositorio.dart, favoritas_repositorio.dart, visitas_repositorio.dart
    open_meteo_api.dart, ipma_api.dart, preferencias.dart
  ecras/
    pesquisar/, detalhe/, favoritos/, informacao/
  componentes/          cartão, etiqueta, mapa, marcador, escolha segmentada
assets/                 praias.json, imagens
test/                   lê os JSON da pasta testes/
```

- **`dominio/` sem dependências.** É onde estão as regras das secções 7 e 10. As funções recebem a hora atual como parâmetro e devolvem valores, não frases. As frases ficam para a camada do ecrã.
- **Pesquisa em memória.** Com 1258 praias, filtrar e ordenar em Dart é imediato e mais fácil de testar do que em SQL.
- **Barra de baixo** com `StatefulShellRoute`, para cada separador manter o seu estado.

| OutSystems | Flutter |
|---|---|
| Client Variables | `shared_preferences` |
| Entidades locais | Tabelas `drift` |
| Agregados do ecrã | Providers do Riverpod |
| Bloco `VigiarRegresso` | `AppLifecycleListener` e `Timer` |
| `ButtonGroup` | `SegmentedButton` |
| `RangeSlider` | `Slider` |
| `ListItem` com ações laterais | `Dismissible`, com `confirmDismiss` para as ações que não removem o cartão |
| `LeafletMap` e `Marker` | `FlutterMap` e `MarkerLayer` |
| Mensagens | `SnackBar` ou faixa no topo |

**Configuração das plataformas:** no Android, `INTERNET`, `ACCESS_COARSE_LOCATION` e `ACCESS_FINE_LOCATION`; no iOS, `NSLocationWhenInUseUsageDescription` nas três línguas. Nunca pedir a localização em segundo plano.

**Mapa:** a política do OpenStreetMap exige atribuição visível, identificação própria da app (`userAgentPackageName`) e respeito pela cache. Proíbe descarregar mosaicos em massa. O endereço dos mosaicos deve poder mudar sem uma versão nova da app.

## 14. Armadilhas ao passar de JavaScript para Dart

1. **Ordenação.** O `sort` do JavaScript mantém a ordem dos empates e o `List.sort` do Dart não o garante. Usar `mergeSort` de `package:collection`.
2. **Arredondar negativos.** `Math.round(-2.5)` dá -2 e `(-2.5).round()` dá -3. Para o mesmo resultado, usar `(x + 0.5).floor()`. Conta para temperaturas negativas.
3. **Zero negativo.** `(-0.4).toStringAsFixed(0)` dá "-0". Os scripts somam 0 para o evitar.
4. **Acentos.** O Dart não tem `normalize`. Para a procura por nome chega uma tabela de letras acentuadas. Os nomes da lista já estão em NFC, por isso a conferência dos links não precisa de mais nada.
5. **Conferência do nome.** Usar `codeUnits` e não `runes`.
6. **Dias.** Contar dias por data de calendário e não por 24 horas, por causa da mudança da hora.
7. **Horas do sítio.** Com `timezone=auto` as horas vêm sem fuso, já na hora local da praia. Não as converter. As do mar vêm em segundos UTC, com `utc_offset_seconds` à parte.
8. **Dia da semana.** Em JavaScript domingo é 0; em Dart é 7. As mensagens `diaDaSemana` e `diaDaSemanaCurto` esperam 0 para domingo: passar `(data.weekday % 7).toString()`.

## 15. O que não copiar

- **Páginas de 10 e 20 praias nos resultados.** O original vai buscando mais à medida que a lista cresce, e o total depende disso. Em Flutter contar tudo e usar `ListView.builder`.
- **Remover uma favorita só a deslizar.** Quem usa leitor de ecrã não descobre o gesto. Manter o gesto e acrescentar um coração visível no cartão.
- **Fotografias deformadas em oval** nos cartões da lista. Usar uma miniatura com `BoxFit.cover` e cantos arredondados.
- **Coordenadas guardadas em texto** e colunas `Image` sem uso.
- **Sincronização incremental**, se for usada a proposta da secção 6.3.
- **O nome `BlueFlag`.** O filtro é água Excelente.

## 16. Plano de trabalho

Cada fase acaba com os testes a passar e a app a correr.

| Fase | Trabalho | Está feita quando |
|---|---|---|
| 0. Base | Projeto, tema claro, línguas, navegação com 3 separadores, ícone | A app abre nas três línguas |
| 1. Domínio | Tudo o que está em `dominio/`, com os testes da secção 17 | Todos os vetores passam |
| 2. Dados | Base de dados, praias incluídas, atualização, preferências | Aparecem 1258 praias sem internet |
| 3. Pesquisa | Nome, GPS, localidade, filtros, ordem, lista | 77 praias a 40 km de Peniche |
| 4. Mapa | Marcadores, grupos, cartão, repor o estado | Igual à captura 08 |
| 5. Detalhe | Tempo, avisos, melhor hora, ondas, marés, praias perto | Igual às capturas 10 e 19 |
| 6. Pessoais | Favoritas, visitas, anular, tempo e distância nas favoritas | Os dados sobrevivem a uma atualização das praias |
| 7. Sugestões e partilha | Melhores para hoje, links de praia e de lista | O link de exemplo abre 3 praias |
| 8. Fecho | Acessibilidade, permissões negadas, sem rede, lojas | Critérios da secção 17 cumpridos |

## 17. Testes e critérios de aceitação

### 17.1 Vetores de teste

| Ficheiro em `testes/` | O que tem | Origem do resultado esperado |
|---|---|---|
| `tempo_respostas_api.json` | Respostas do Open-Meteo gravadas | Reais |
| `tempo_esperado.json` | 9 casos: mar, fluvial e mar em baixo, em 3 línguas | Script original |
| `avisos_resposta_api_inventada.json` | Avisos inventados com os três níveis | Inventado para o teste |
| `avisos_esperado.json` | 12 casos, incluindo sem internet e fora do continente | Script original |
| `avisos_exemplo_real_ipma.json` | Primeiras entradas do ficheiro do IPMA | Real, só para ver o formato |
| `avisos_distrito_por_praia.json` | Distrito atribuído a cada uma das 1258 praias | Script original |
| `sugestoes_esperado.json` | Hoje e amanhã, em 3 línguas, com a resposta usada | Script original |
| `procura_por_nome_esperado.json` | 8 procuras e os Ids encontrados | Script original |
| `link_favoritas_esperado.json` | 8 links, incluindo inválidos | Script original |
| `pesquisa_esperado.json` | 9 pesquisas, 3 ordens e as praias tranquilas | Calculado a partir das regras da secção 7 |

- **Hora e fuso.** `agora` está em UTC e os casos foram gerados com o fuso Europe/Lisbon. Fixar os dois nos testes.
- **Resposta das sugestões.** Só está no caso em português. Os casos em inglês e espanhol do mesmo dia usam a mesma.
- **Nomes dos campos.** São os do OutSystems. O que conta são os valores.
- **`pesquisa_esperado.json` não saiu da app.** Foi conferido com ela num caso, o de Peniche a 40 km. Os outros só provam que as regras deste documento foram seguidas.

### 17.2 Números de controlo

| Pesquisa | Total | Mar | Fluviais | Água excelente | Água boa ou excelente | Tranquilas |
|---|---|---|---|---|---|---|
| Peniche, 40 km | 77 | 77 | 0 | 35 | 36 | 8 |
| Albufeira, 40 km | 149 | 139 | 10 | 58 | 62 | 10 |
| Coimbra, 80 km | 222 | 62 | 160 | 82 | 113 | 34 |

Peniche está em 39.3558, -9.3811; Albufeira em 37.0891, -8.2479; Coimbra em 40.2033, -8.4103.

### 17.3 Lista final

- [ ] A primeira abertura em modo de avião mostra 1258 praias e a procura por nome funciona.
- [ ] Recusar o GPS não bloqueia a app e a pesquisa por localidade continua disponível.
- [ ] A posição do utilizador não aparece em nenhum pedido de rede. Verificar com um proxy.
- [ ] Uma atualização das praias falhada não altera nada.
- [ ] As favoritas e as visitas mantêm-se depois de atualizar as praias e depois do Reset.
- [ ] As praias "Não identificada" aparecem na lista e no mapa.
- [ ] As 24 praias por confirmar não mostram avaliação.
- [ ] Um link inválido mostra uma mensagem e nunca um ecrã em branco.
- [ ] Todos os ecrãs foram vistos em PT, EN e ES, também com letra grande.
- [ ] Com o telefone em modo escuro, a app continua clara.
- [ ] A atribuição do OpenStreetMap, do Open-Meteo e do IPMA está visível.

## 18. Decisões em aberto

São do dono da app. A coluna da direita diz o que fazer enquanto não houver resposta.

| Decisão | Porquê | Entretanto |
|---|---|---|
| Onde fica a lista de praias | O servidor atual não tem API | Ficheiro incluído na app e endereço configurável |
| Domínio dos links partilhados | O domínio atual é de um ambiente OutSystems pessoal, onde pode não ser possível pôr os ficheiros que ligam o link à app | Ler os dois formatos e deixar o domínio configurável |
| Plataformas e identificador da app | Não estão no módulo | Android e iOS, identificador provisório |
| Avaliações e votos do Google | As condições do Google Maps limitam guardar e mostrar estes dados fora dos seus serviços. É preciso confirmar antes de ir para as lojas | Manter, com a fonte indicada |
| Direitos das fotografias | O nome de `PraiaFluvial.jpg` no módulo aponta para o município de Arganil. As outras não têm origem indicada | Usar só em desenvolvimento |
| Open-Meteo | O acesso gratuito é só para uso não comercial, até 10 000 pedidos por dia | Serve se a app não tiver fins comerciais |
| Mosaicos do OpenStreetMap | O servidor público não garante serviço para apps muito usadas | Endereço configurável |
| Fórmula do BeachScore | O valor vem calculado no Excel e a fórmula não está na app | Tratar como um dado |
| Créditos académicos | O ecrã Informação tem o nome do docente e do discente | Manter |
| Barra de progresso no arranque | Os 1,5 segundos do original são artificiais | Ecrã de arranque nativo, sem espera |
